import 'package:flutter/material.dart';

import 'app_colors.dart';

/// "Clean aquatic" from docs/DESIGN_TOKENS.md.
final lightTheme = _buildTheme(
  background: const Color(0xFFF1F8F9), // bg
  appColors: AppColors.light,
  colorScheme: const ColorScheme.light(
    primary: Color(0xFF0B7A85), // accent
    onPrimary: Color(0xFFFFFFFF), // onAccent
    secondary: Color(0xFF0B7A85), // accent
    onSecondary: Color(0xFFFFFFFF), // onAccent
    surface: Color(0xFFFFFFFF), // surface
    onSurface: Color(0xFF0F2A33), // text
    onSurfaceVariant: Color(0xFF466671), // muted
    outline: Color(0xFFC3DCE2), // border
    outlineVariant: Color(0xFFC3DCE2), // border
  ),
);

/// "Deep navy" from docs/DESIGN_TOKENS.md.
final darkTheme = _buildTheme(
  background: const Color(0xFF0A1822), // bg
  appColors: AppColors.dark,
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF4FD1C5), // accent
    onPrimary: Color(0xFF062229), // onAccent
    secondary: Color(0xFF4FD1C5), // accent
    onSecondary: Color(0xFF062229), // onAccent
    surface: Color(0xFF10263A), // surface
    onSurface: Color(0xFFE7F3F6), // text
    onSurfaceVariant: Color(0xFFA3BAC4), // muted
    outline: Color(0xFF2A4D6B), // border
    outlineVariant: Color(0xFF2A4D6B), // border
  ),
);

ThemeData _buildTheme({
  required Color background,
  required AppColors appColors,
  required ColorScheme colorScheme,
}) {
  return ThemeData(
    fontFamily: 'Manrope',
    colorScheme: colorScheme,
    scaffoldBackgroundColor: background,
    extensions: [appColors],
  );
}
