import 'package:benny_boo/core/volume_unit.dart';
import 'package:benny_boo/features/calculator/dose.dart';
import 'package:flutter_test/flutter_test.dart';

// The label doses here are made up. They are not dosing advice.
void main() {
  test('converts both volumes before scaling the dose', () {
    final drops = calculateExactDrops(
      labelDrops: 2,
      labelVolume: 1,
      labelUnit: VolumeUnit.gallon,
      newVolume: 1,
      newUnit: VolumeUnit.liter,
    );

    expect(drops, closeTo(0.5283, 0.0001));
  });

  test('rounding up ignores a tiny storage error', () {
    // 1. Expect 4.0000000001 to round up to ...?
    expect(roundDrops(4.0000000001, DoseRounding.up), 4);
    // 2. Expect 4.01 to round up to ...?
    expect(roundDrops(4.01, DoseRounding.up), 5);
  });
}
