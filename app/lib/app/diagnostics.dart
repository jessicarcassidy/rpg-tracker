import 'package:flutter/material.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'logging.dart';

/// Where "Send logs" / "Send report" emails go.
const String kDeveloperEmail = 'jessicaaitechnerd@gmail.com';

/// App-level messenger so error handlers — which run OUTSIDE any widget's
/// BuildContext — can still surface the "Send report?" prompt. Set on MaterialApp.
final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

bool _sending = false;

/// Compose an email to the developer with the diagnostic log attached, pre-addressed so
/// a non-technical tester only has to tap Send. Needs no BuildContext (works from an
/// error handler or a snackbar action). Single-flight (a rapid double-tap is ignored).
/// Falls back gracefully:
/// 1. Copy the log into a share-visible temp dir — the app documents dir is NOT exposed
///    by flutter_email_sender's FileProvider, so attaching it directly throws on Android.
/// 2. Pre-addressed email (zero friction for the tester).
/// 3. System share sheet — for an iPhone with only the Gmail app and no Apple Mail set up,
///    the email step fails; the share sheet still lets her pick Gmail.
/// 4. A snackbar, if even sharing isn't available.
Future<void> sendDiagnosticLog() async {
  if (_sending) return; // single-flight: a double-tap must not stage two copies / two intents
  _sending = true;
  try {
    final messenger = scaffoldMessengerKey.currentState;
    final file = AppLog.file;
    if (file == null || !file.existsSync() || file.lengthSync() == 0) {
      messenger?.showSnackBar(const SnackBar(content: Text('No diagnostic log yet.')));
      return;
    }
    String path = file.path;
    try {
      final tmpDir = await getTemporaryDirectory();
      path = (await file.copy('${tmpDir.path}/diagnostic_log.txt')).path;
    } catch (_) {
      // Couldn't stage a copy — fall through with the original path; share may still take it.
    }
    try {
      await FlutterEmailSender.send(Email(
        recipients: const [kDeveloperEmail],
        subject: 'RPG Tracker — diagnostic log',
        body: "The app's diagnostic log is attached.\n\nWhat were you doing when it went wrong?\n",
        attachmentPaths: [path],
      ));
      // We do NOT clear the crash flag on send. No email/share API reliably reports that the
      // report was actually SENT (a cancelled composer, or picking Gmail then discarding the
      // draft, looks identical to success). The reminder is cleared ONLY by an explicit
      // Dismiss — so an accidental cancel still gets reminded next launch, as intended.
    } catch (e) {
      AppLog.write('email export failed, trying share sheet: $e');
      try {
        await SharePlus.instance.share(ShareParams(
          files: [XFile(path)],
          subject: 'RPG Tracker — diagnostic log',
          text: 'The RPG Tracker diagnostic log is attached. Please send it to $kDeveloperEmail.',
        ));
        // Same rule: a share "success" on Android only means a target was picked, not sent —
        // so do not clear here either. Only Dismiss clears the reminder.
      } catch (e2) {
        AppLog.write('share fallback failed: $e2');
        messenger?.showSnackBar(const SnackBar(
          content: Text("Couldn't open an email or share app. The log is saved — you can try Send logs again."),
        ));
      }
    }
  } finally {
    _sending = false;
  }
}

DateTime? _lastPrompt;
bool _promptScheduled = false;

/// Surface a "Send report?" prompt when something goes wrong. DEFERRED to after the current
/// frame: error handlers call this mid-build/layout, where showSnackBar's setState is illegal
/// (throws in debug, dirties an ancestor mid-pass in release). The in-session prompt is a
/// transient snackbar, throttled + coalesced so an error burst can't spam it. [priorSession]
/// is the next-launch reminder: a persistent, dismissible banner that ALWAYS shows (it's the
/// only Dismiss affordance), bypassing the throttle so an early in-session snackbar can't hide it.
void promptSendReport({bool priorSession = false}) {
  if (!priorSession) {
    final now = DateTime.now();
    if (_lastPrompt != null && now.difference(_lastPrompt!) < const Duration(seconds: 15)) return;
    if (_promptScheduled) return; // coalesce a burst into one scheduled show
    _promptScheduled = true;
  }
  final binding = WidgetsBinding.instance;
  binding.addPostFrameCallback((_) {
    if (!priorSession) _promptScheduled = false;
    _showPrompt(priorSession);
  });
  binding.scheduleFrame(); // ensure the post-frame callback actually runs
}

void _showPrompt(bool priorSession) {
  final messenger = scaffoldMessengerKey.currentState;
  if (messenger == null) return; // UI not up yet — the prior-session path retries
  if (priorSession) {
    // The dismissible reminder always wins: replace any in-session snackbar so it isn't
    // hidden behind one, and don't throttle it (shown once per launch). "Send report" sends;
    // "Dismiss" is the ONLY thing that stops the reminder (clears the flag), whether or not
    // she actually sent — so a cancelled send keeps reminding next launch.
    messenger
      ..clearSnackBars()
      ..clearMaterialBanners()
      ..showMaterialBanner(MaterialBanner(
        content: const Text('The app hit a problem last time it ran. Send a report to help fix it?'),
        actions: [
          TextButton(
            onPressed: () {
              messenger.hideCurrentMaterialBanner();
              AppLog.clearError();
            },
            child: const Text('Dismiss'),
          ),
          TextButton(
            // Do NOT hide the banner here: sending never clears the flag, so leaving the banner
            // up keeps "Dismiss" reachable when she returns from the composer — she can stop the
            // reminder in the same session instead of waiting for next launch.
            onPressed: sendDiagnosticLog,
            child: const Text('Send report'),
          ),
        ],
      ));
  } else {
    final now = DateTime.now();
    if (_lastPrompt != null && now.difference(_lastPrompt!) < const Duration(seconds: 15)) return;
    _lastPrompt = now; // set only once actually shown, so a suppressed attempt can retry
    messenger
      ..clearSnackBars()
      ..showSnackBar(SnackBar(
        duration: const Duration(seconds: 10),
        content: const Text('Something went wrong.'),
        action: SnackBarAction(label: 'Send report', onPressed: sendDiagnosticLog),
      ));
  }
}

/// Reset the prompt throttle so tests aren't cross-contaminated by the 15s window.
@visibleForTesting
void resetSendReportThrottle() {
  _lastPrompt = null;
  _promptScheduled = false;
}
