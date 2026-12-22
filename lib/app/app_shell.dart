import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'selected_page_provider.dart';
import 'sidebar.dart';
import 'theme_mode_provider.dart';

/// The frame around every page: sidebar on the left, page on the right.
class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Sidebar(),
          Expanded(child: _PlaceholderPage()),
        ],
      ),
    );
  }
}

/// Stands in for every page until its real screen is built.
class _PlaceholderPage extends ConsumerWidget {
  const _PlaceholderPage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final page = ref.watch(selectedPageProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            page.label,
            style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 24),
          const _TemporaryThemeToggle(),
        ],
      ),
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
