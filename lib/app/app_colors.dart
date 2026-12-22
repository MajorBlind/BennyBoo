import 'package:flutter/material.dart';

/// Color tokens from docs/DESIGN_TOKENS.md that ColorScheme has no slot for.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.surface2,
    required this.side,
    required this.accentSoft,
    required this.warn,
    required this.warnSoft,
  });

  final Color surface2;
  final Color side;
  final Color accentSoft;
  final Color warn;
  final Color warnSoft;

  static const light = AppColors(
    surface2: Color(0xFFE3F1F4),
    side: Color(0xFFFFFFFF),
    accentSoft: Color(0xFFD4EEF1),
    warn: Color(0xFF8A4B00),
    warnSoft: Color(0xFFFCEBD3),
  );

  static const dark = AppColors(
    surface2: Color(0xFF173350),
    side: Color(0xFF0D2032),
    accentSoft: Color(0xFF15414A),
    warn: Color(0xFFFFC98A),
    warnSoft: Color(0xFF4A3315),
  );

  /// Returns a copy with only the given colors replaced.
  @override
  AppColors copyWith({
    Color? surface2,
    Color? side,
    Color? accentSoft,
    Color? warn,
    Color? warnSoft,
  }) {
    return AppColors(
      surface2: surface2 ?? this.surface2,
      side: side ?? this.side,
      accentSoft: accentSoft ?? this.accentSoft,
      warn: warn ?? this.warn,
      warnSoft: warnSoft ?? this.warnSoft,
    );
  }

  /// Blends toward [other]. [t] goes from 0 (this) to 1 (other).
  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    return AppColors(
      surface2: Color.lerp(surface2, other.surface2, t)!,
      side: Color.lerp(side, other.side, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      warn: Color.lerp(warn, other.warn, t)!,
      warnSoft: Color.lerp(warnSoft, other.warnSoft, t)!,
    );
  }
}
