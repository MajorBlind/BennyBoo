import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Holds the chosen theme mode: light, dark, or system.
class ThemeModeNotifier extends Notifier<ThemeMode> {
  /// Returns the starting value.
  @override
  ThemeMode build() => ThemeMode.system;

  void setMode(ThemeMode mode) {
    // Assigning to `state` notifies everything watching the provider.
    state = mode;
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);
