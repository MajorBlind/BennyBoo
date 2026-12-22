import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_colors.dart';
import 'app_theme.dart';
import 'theme_mode_provider.dart';

class BennyBooApp extends ConsumerWidget {
  const BennyBooApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Benny Boo',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ref.watch(themeModeProvider),
      home: const Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _TemporaryWarnBox(),
              SizedBox(height: 24),
              _TemporaryThemeToggle(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Placeholder that shows a ThemeExtension color switching.
class _TemporaryWarnBox extends StatelessWidget {
  const _TemporaryWarnBox();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;

    return Container(
      padding: const EdgeInsets.all(20),
      color: colors.warnSoft,
      child: Text('warnSoft box', style: TextStyle(color: colors.warn)),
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
