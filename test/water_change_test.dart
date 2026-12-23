import 'package:benny_boo/features/calculator/water_change.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('calculates the gallons to replace', () {
    expect(
      calculateGallonsToReplace(tankGallons: 3, percent: 25),
      closeTo(0.75, 0.0001),
    );
  });

  test('allows 0 and 100 percent', () {
    expect(calculateGallonsToReplace(tankGallons: 3, percent: 0), 0);
    expect(calculateGallonsToReplace(tankGallons: 3, percent: 100), 3);
  });

  test('returns null for a tank that is not above 0', () {
    expect(calculateGallonsToReplace(tankGallons: 0, percent: 25), isNull);
    expect(calculateGallonsToReplace(tankGallons: -3, percent: 25), isNull);
  });

  test('returns null for a percent outside 0 to 100', () {
    expect(calculateGallonsToReplace(tankGallons: 3, percent: -1), isNull);
    expect(calculateGallonsToReplace(tankGallons: 3, percent: 101), isNull);
  });

  test('converts gallons to liters', () {
    expect(gallonsToLiters(0.75), closeTo(2.8391, 0.0001));
  });
}
