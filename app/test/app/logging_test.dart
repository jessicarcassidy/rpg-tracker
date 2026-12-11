import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/app/logging.dart';

/// Regression tests for the diagnostics logger hardening. These exercise the risky
/// byte/dedupe/flag logic directly via [AppLog.debugReset]/[AppLog.debugTrim] so no
/// path_provider platform is needed.
void main() {
  const cap = 512 * 1024;
  late Directory tmp;

  setUp(() {
    tmp = Directory.systemTemp.createTempSync('applog_test');
    AppLog.debugReset();
  });
  tearDown(() {
    try {
      tmp.deleteSync(recursive: true);
    } catch (_) {}
  });

  group('byte-safe trim of oversized multibyte logs', () {
    test('oversized MULTIBYTE log trims below cap without a RangeError and stays valid', () {
      final f = File('${tmp.path}/log.txt');
      // Many 3-byte chars (☃ = U+2603) make BYTES ≫ CODE UNITS: the old
      // content.substring(len - cap~/2) indexes code units and goes NEGATIVE → RangeError.
      final line = '${'☃' * 100}\n'; // 301 bytes, 101 code units
      final buf = StringBuffer();
      for (var i = 0; i < 2300; i++) {
        buf.write(line);
      }
      f.writeAsStringSync(buf.toString());
      expect(f.lengthSync(), greaterThan(cap), reason: 'file must exceed the cap in BYTES');
      expect(buf.length, lessThan(cap ~/ 2), reason: 'but be under cap/2 in CODE UNITS (the trap)');

      AppLog.debugTrim(f); // must not throw

      expect(f.lengthSync(), lessThanOrEqualTo(cap));
      // A real tail must survive: the old substring path throws RangeError here, whose
      // recovery would truncate to empty — so >0 proves the byte path actually ran.
      expect(f.lengthSync(), greaterThan(0));
      expect(() => f.readAsStringSync(), returnsNormally, reason: 'tail snapped to a line boundary');
    });

    test('an oversized log with invalid UTF-8 and no newline is bounded, not fatal', () {
      final f = File('${tmp.path}/log.txt');
      f.writeAsBytesSync(List<int>.filled(700 * 1024, 0xFF)); // invalid UTF-8, no '\n'
      AppLog.debugTrim(f); // must not throw
      expect(f.lengthSync(), lessThanOrEqualTo(cap));
    });

    test('a small log is left untouched', () {
      final f = File('${tmp.path}/log.txt')..writeAsStringSync('hello\nworld\n');
      AppLog.debugTrim(f);
      expect(f.readAsStringSync(), 'hello\nworld\n');
    });
  });

  group('dedupe + bounded write', () {
    test('identical messages in a tight loop collapse to one line + a repeat marker', () {
      final f = File('${tmp.path}/log.txt');
      AppLog.debugReset(file: f);
      for (var i = 0; i < 5; i++) {
        AppLog.write('boom');
      }
      AppLog.write('different'); // flushes the suppressed-repeat marker
      final text = f.readAsStringSync();
      expect('boom'.allMatches(text).length, 1, reason: 'the identical message is written once');
      expect(text, contains('repeated'));
      expect(text, contains('different'));
    });

    test('distinct messages are all written', () {
      final f = File('${tmp.path}/log.txt');
      AppLog.debugReset(file: f);
      AppLog.write('one');
      AppLog.write('two');
      final text = f.readAsStringSync();
      expect(text, contains('one'));
      expect(text, contains('two'));
    });
  });

  group('error-flag lifecycle', () {
    test('markError sets the flag; it is idempotent per session; clearError re-arms it', () {
      final flag = File('${tmp.path}/error_flag');
      AppLog.debugReset(errorFlag: flag);
      expect(flag.existsSync(), isFalse);

      AppLog.markError();
      expect(flag.existsSync(), isTrue);

      // Idempotent: already flagged this session → deleting underneath won't rewrite.
      flag.deleteSync();
      AppLog.markError();
      expect(flag.existsSync(), isFalse, reason: 'no per-frame re-fsync once flagged');

      // A sent report clears it, which re-arms flagging for a later error.
      AppLog.clearError();
      AppLog.markError();
      expect(flag.existsSync(), isTrue);
    });

    test('clearError removes an existing flag (no false next-launch nag after send)', () {
      final flag = File('${tmp.path}/error_flag')..writeAsStringSync('1');
      AppLog.debugReset(errorFlag: flag);
      AppLog.clearError();
      expect(flag.existsSync(), isFalse);
    });
  });
}
