import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/router.dart';
import 'app/startup.dart';
import 'app/theme/app_theme.dart';

void main() => runApp(const ProviderScope(child: RpgTrackerApp()));

class RpgTrackerApp extends StatelessWidget {
  const RpgTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'RPG Character Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: appRouter,
      // Gate the whole shell behind the settings-cache warm-up + first-run seed (C6).
      builder: (context, child) => StartupGate(child: child ?? const SizedBox.shrink()),
    );
  }
}
