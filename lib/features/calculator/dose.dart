import '../../core/volume_unit.dart';

enum DoseRounding { up, nearest }

/// Scales the dose printed on the bottle to the water being added.
///
/// Returns null when the inputs can't give a valid dose.
double? calculateExactDrops({
  required double labelDrops,
  required double labelVolume,
  required VolumeUnit labelUnit,
  required double newVolume,
  required VolumeUnit newUnit,
}) {
  final isValid = labelDrops >= 0 && labelVolume > 0 && newVolume >= 0;
  if (!isValid) return null;

  final labelMl = labelUnit.toMl(labelVolume);
  final newMl = newUnit.toMl(newVolume);
  return labelDrops / labelMl * newMl;
}

/// Rounds to whole drops.
int roundDrops(double exactDrops, DoseRounding rounding) {
  // Stops a tiny storage error, like 4.0000000001, from adding a drop.
  const tolerance = 1e-9;

  return switch (rounding) {
    DoseRounding.up => (exactDrops - tolerance).ceil(),
    DoseRounding.nearest => exactDrops.round(),
  };
}
