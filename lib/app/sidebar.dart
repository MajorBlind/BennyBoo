import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_colors.dart';
import 'app_page.dart';
import 'selected_page_provider.dart';
import 'sync_pill.dart';
import 'theme_toggle.dart';

class Sidebar extends ConsumerWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final selectedPage = ref.watch(selectedPageProvider);

    Widget navItem(AppPage page) {
      return _NavItem(
        page: page,
        isSelected: page == selectedPage,
        onTap: () => ref.read(selectedPageProvider.notifier).select(page),
      );
    }

    return Container(
      width: 232,
      decoration: BoxDecoration(
        color: theme.extension<AppColors>()!.side,
        border: Border(
          right: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Column(
        children: [
          // Takes the spare height and scrolls when the window is short.
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final page in AppPage.values)
                  if (page != AppPage.settings) navItem(page),
                const SizedBox(height: 20),
                const _GroupLabel('Coming in v2'),
                const _ComingSoonItem(
                  'Health log',
                  Icons.monitor_heart_outlined,
                ),
                const _ComingSoonItem('Feeding', Icons.restaurant_outlined),
                const _ComingSoonItem(
                  'Reminders',
                  Icons.notifications_outlined,
                ),
              ],
            ),
          ),
          // Always visible.
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                navItem(AppPage.settings),
                const SizedBox(height: 8),
                const SyncPill(),
                const SizedBox(height: 12),
                const ThemeToggle(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.page,
    required this.isSelected,
    required this.onTap,
  });

  final AppPage page;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = BorderRadius.circular(10);

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      // Tells screen readers which item is the open page.
      child: Semantics(
        button: true,
        selected: isSelected,
        child: Material(
          color: isSelected
              ? theme.extension<AppColors>()!.accentSoft
              : Colors.transparent,
          borderRadius: radius,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Container(
              constraints: const BoxConstraints(minHeight: 44),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Icon(page.icon, size: 20, color: theme.colorScheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      page.label,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected
                            ? FontWeight.w800
                            : FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GroupLabel extends StatelessWidget {
  const _GroupLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, bottom: 4),
      child: Text(
        text.toUpperCase(),
        semanticsLabel: text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.72, // 0.06 em at 12 px
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// A greyed-out v2 feature. It has no onTap, so it can't be opened.
class _ComingSoonItem extends StatelessWidget {
  const _ComingSoonItem(this.label, this.icon);

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;

    return Container(
      constraints: const BoxConstraints(minHeight: 44),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: muted),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: muted,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: ShapeDecoration(
              color: theme.extension<AppColors>()!.surface2,
              shape: const StadiumBorder(),
            ),
            child: Text(
              'v2',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: muted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
