import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'theme_mode_provider.dart';

class BennyBooApp extends ConsumerWidget {
  const BennyBooApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Benny Boo',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ref.watch(themeModeProvider),
      home: const Scaffold(body: Center(child: _TemporaryThemeToggle())),
    );
  }
}

/// Placeholder until the sidebar has the real toggle.
class _TemporaryThemeToggle extends ConsumerWidget {
  const _TemporaryThemeToggle();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return FilledButton(
      onPressed: () {
        ref
            .read(themeModeProvider.notifier)
            .setMode(isDark ? ThemeMode.light : ThemeMode.dark);
      },
      child: Text(isDark ? 'Switch to light' : 'Switch to dark'),
    );
  }
}
