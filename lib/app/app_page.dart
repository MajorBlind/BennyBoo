import 'package:flutter/material.dart';

/// The main pages, in sidebar order.
enum AppPage {
  home('Home', Icons.home_outlined),
  benny('Benny', Icons.pets),
  tank('Tank', Icons.water_outlined),
  calculator('Calculator', Icons.calculate_outlined),
  waterChanges('Water changes', Icons.water_drop_outlined),
  settings('Settings', Icons.settings_outlined);

  const AppPage(this.label, this.icon);

  final String label;
  final IconData icon;
}
