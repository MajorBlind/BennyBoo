/// Volume units the app understands (US gallons and fluid ounces).
enum VolumeUnit {
  gallon('gal', 3785.41),
  liter('L', 1000),
  milliliter('mL', 1),
  fluidOunce('fl oz', 29.5735);

  const VolumeUnit(this.label, this.mlPerUnit);

  final String label;
  final double mlPerUnit;

  double toMl(double amount) => amount * mlPerUnit;
}
