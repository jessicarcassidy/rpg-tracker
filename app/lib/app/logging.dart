import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

/// A tiny file logger so a DISCONNECTED release build still keeps a diagnostic trail
/// the tester can email out — once the phone is unplugged there is no logcat/adb to
/// read, so anything worth diagnosing has to be written to a file the app can share.
///
/// Design notes:
/// - Writes are SYNCHRONOUS, so a line queued from a crash handler actually lands on
///   disk before the app can die (an async write might not finish in time).
/// - Everything is best-effort and swallow-guarded: logging must never itself break
///   or slow the app. If the file can't be opened, [write] is a no-op.
/// - The file is capped at startup AND during the session, and identical messages fired
///   in a tight loop are collapsed to a repeat count — so a per-frame error can neither
///   bloat the file without bound nor stall frames with unbounded synchronous I/O.
class AppLog {
  AppLog._();

  static File? _file;
  static File? _errorFlag;
  static const int _maxBytes = 512 * 1024; // ~0.5 MB
  static const int _trimCheckEvery = _maxBytes ~/ 4; // re-check size after this many new bytes
  static const int _dupFlushEvery = 50; // flush the "repeated N×" marker every N suppressions

  // Session state for dedupe + bounded growth (see [write]).
  static String? _lastMsg;
  static DateTime? _lastMsgAt;
  static int _dupSuppressed = 0;
  static int _bytesSinceTrimCheck = 0;
  static bool _flaggedThisSession = false;

  /// True when a PREVIOUS session logged an error that hasn't been dismissed yet. The flag
  /// is a single invariant: SET on any error ([markError]), DELETED only when the tester
  /// explicitly taps Dismiss ([clearError]). Nothing else clears it — not [init], not
  /// sending a report (neither email nor the Android share sheet can confirm delivery, so
  /// guessing "it was sent" is exactly what kept breaking). So the reminder persists across
  /// launches until Dismiss, which is the intended "remind again if cancelled" behaviour.
  static bool hadPriorErrorSession = false;

  /// Open (and trim) the log file, and READ (never delete) the prior-session error flag.
  /// Call once at startup, before runApp.
  static Future<void> init() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final f = File('${dir.path}/diagnostic_log.txt');
      _trimIfNeeded(f); // byte-safe + self-recovering; never nulls _file on its own
      _file = f;
      // Reading the flag is a SEPARATE best-effort step: a failure here must never null out
      // _file (which would disable all logging this session). We only READ it — deleting is
      // reserved for an explicit Dismiss, so an ignored/cancelled report keeps reminding.
      try {
        _errorFlag = File('${dir.path}/error_flag');
        hadPriorErrorSession = _errorFlag!.existsSync();
      } catch (_) {
        _errorFlag = null;
        hadPriorErrorSession = false;
      }
    } catch (_) {
      _file = null; // logging is optional — never fail startup over it
      _errorFlag = null;
      hadPriorErrorSession = false;
    }
  }

  /// Keep only the tail (half the cap) when the file is oversized. Trims at the BYTE
  /// level — a crash can leave malformed UTF-8, and `substring` indexes UTF-16 code
  /// units, not bytes — and snaps to the next line so we never start mid-character. If
  /// the file is unreadable, truncate it rather than latch logging off forever.
  static void _trimIfNeeded(File f) {
    try {
      if (!f.existsSync() || f.lengthSync() <= _maxBytes) return;
      final len = f.lengthSync();
      final keep = _maxBytes ~/ 2;
      final raf = f.openSync(mode: FileMode.read);
      try {
        raf.setPositionSync(len - keep);
        var tail = raf.readSync(keep);
        final nl = tail.indexOf(0x0A); // '\n' — drop a leading partial line
        if (nl >= 0 && nl + 1 < tail.length) tail = tail.sublist(nl + 1);
        f.writeAsBytesSync(tail, flush: true);
      } finally {
        raf.closeSync();
      }
    } catch (_) {
      // Corrupt/unreadable — reset instead of leaving it oversized (which would make
      // every future launch re-fail here and disable logging permanently).
      try {
        f.writeAsBytesSync(const <int>[], flush: true);
      } catch (_) {}
    }
  }

  /// Drop a marker that this session hit an error, so if it doesn't survive to send a
  /// report, [init] can prompt on the next launch. Sync + flushed to beat a crash;
  /// idempotent per session so a repeating error doesn't fsync the flag every frame.
  static void markError() {
    if (_flaggedThisSession) return;
    try {
      _errorFlag?.writeAsStringSync('1', flush: true);
      _flaggedThisSession = true;
    } catch (_) {}
  }

  /// Delete the pending-error marker. This is the ONLY thing that clears it, and it is
  /// called ONLY from the reminder banner's "Dismiss" — never from sending (no email/share
  /// API can confirm a send). After Dismiss, the tester stops being reminded.
  static void clearError() {
    _flaggedThisSession = false;
    try {
      _errorFlag?.deleteSync();
    } catch (_) {}
  }

  /// Append one timestamped line. Sync + flushed so a crash-handler line survives.
  /// Identical messages fired within a short window (e.g. the same error every frame) are
  /// collapsed to a repeat count — but that count is flushed every [_dupFlushEvery], so a
  /// crash-LOOP (same message forever) still leaves a visible trail, not just the first line.
  static void write(String message) {
    final now = DateTime.now();
    if (message == _lastMsg && _lastMsgAt != null && now.difference(_lastMsgAt!) < const Duration(seconds: 2)) {
      _dupSuppressed++;
      _lastMsgAt = now;
      if (_dupSuppressed >= _dupFlushEvery) _flushRepeat(); // keep a trail during a storm
      return;
    }
    _flushRepeat(); // emit any pending "repeated N×" before writing the new message
    _lastMsg = message;
    _lastMsgAt = now;
    _writeLine('${now.toIso8601String()}  $message');
  }

  /// Emit the "(previous line repeated N×)" marker for any suppressed duplicates.
  static void _flushRepeat() {
    if (_dupSuppressed <= 0) return;
    final n = _dupSuppressed;
    _dupSuppressed = 0;
    _writeLine('  (previous line repeated $n×)');
  }

  /// Actually append a line: debug echo, sync flushed write, and mid-session size check.
  static void _writeLine(String line) {
    if (kDebugMode) debugPrint(line);
    final f = _file;
    if (f == null) return;
    try {
      f.writeAsStringSync('$line\n', mode: FileMode.append, flush: true);
      _bytesSinceTrimCheck += utf8.encode(line).length + 1; // BYTES, not UTF-16 code units
      if (_bytesSinceTrimCheck >= _trimCheckEvery) {
        _bytesSinceTrimCheck = 0; // reset on every check, even if the file is still under cap
        _trimIfNeeded(f); // bound growth mid-session
      }
    } catch (_) {}
  }

  /// The log file to attach when emailing logs (null until [init] succeeds).
  static File? get file => _file;

  // ---- test-only hooks (never used in production) ----

  /// Point the logger at explicit files and clear all session state, so tests can
  /// exercise [write]/[markError]/[clearError] without a real path_provider platform.
  @visibleForTesting
  static void debugReset({File? file, File? errorFlag}) {
    _file = file;
    _errorFlag = errorFlag;
    _lastMsg = null;
    _lastMsgAt = null;
    _dupSuppressed = 0;
    _bytesSinceTrimCheck = 0;
    _flaggedThisSession = false;
    hadPriorErrorSession = false;
  }

  /// Run the byte-safe trim directly against [f] (exercises the rotation math).
  @visibleForTesting
  static void debugTrim(File f) => _trimIfNeeded(f);
}
