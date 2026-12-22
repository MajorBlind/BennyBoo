import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'selected_page_provider.dart';
import 'sidebar.dart';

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
      child: Text(
        page.label,
        style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w800),
      ),
    );
  }
}
