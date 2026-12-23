import '../../core/volume_unit.dart';

/// Gallons to replace when changing [percent] of the water in the tank.
///
/// Returns null unless the tank is above 0 and the percent is 0 to 100.
double? calculateGallonsToReplace({
  required double tankGallons,
  required double percent,
}) {
  // TODO(alan): check the inputs, then calculate the gallons.
  throw UnimplementedError();
}

double gallonsToLiters(double gallons) {
  return VolumeUnit.gallon.toMl(gallons) / VolumeUnit.liter.mlPerUnit;
}
