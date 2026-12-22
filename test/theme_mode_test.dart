import 'package:benny_boo/app/theme_mode_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('setMode changes the theme mode', () {
    // Stores provider state, like ProviderScope, but without widgets.
    final container = ProviderContainer.test();

    expect(container.read(themeModeProvider), ThemeMode.system);
    // 1. Set the mode to dark.
    container.read(themeModeProvider.notifier).setMode(ThemeMode.dark);
    // 2. Expect the provider to now hold ThemeMode.dark.
    expect(container.read(themeModeProvider), ThemeMode.dark);
  });
}