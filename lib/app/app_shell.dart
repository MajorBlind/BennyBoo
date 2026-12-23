import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/calculator/calculator_page.dart';
import 'app_page.dart';
import 'selected_page_provider.dart';
import 'sidebar.dart';

/// The frame around every page: sidebar on the left, page on the right.
class AppShell extends ConsumerWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final page = ref.watch(selectedPageProvider);

    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Two groups, so Tab doesn't jump between the sidebar and the page.
          FocusTraversalGroup(child: const Sidebar()),
          Expanded(
            child: FocusTraversalGroup(
              child: switch (page) {
                AppPage.calculator => const CalculatorPage(),
                _ => _PlaceholderPage(page),
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Stands in for every page until its real screen is built.
class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage(this.page);

  final AppPage page;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 40),
      child: Text(
        page.label,
        style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w800),
      ),
    );
  }
}
