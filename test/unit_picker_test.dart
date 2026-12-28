import 'package:benny_boo/app/unit_picker.dart';
import 'package:benny_boo/core/volume_unit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  /// Shows a picker set to gallons. Its value never changes, because nothing
  /// here calls setState.
  Future<void> showPicker(
    WidgetTester tester, {
    required ValueChanged<VolumeUnit> onChanged,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: UnitPicker(
            label: 'Unit',
            value: VolumeUnit.gallon,
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }

  testWidgets('lists every unit when opened', (tester) async {
    await showPicker(tester, onChanged: (_) {});
    expect(find.text('L'), findsNothing);

    await tester.tap(find.text('gal'));
    await tester.pumpAndSettle();

    // Once on the closed picker, and once in the open menu.
    expect(find.text('gal'), findsNWidgets(2));
    expect(find.text('L'), findsOneWidget);
    expect(find.text('mL'), findsOneWidget);
    expect(find.text('fl oz'), findsOneWidget);
  });

  testWidgets('reports the unit the user picks', (tester) async {
    VolumeUnit? picked;
    await showPicker(tester, onChanged: (unit) => picked = unit);

    await tester.tap(find.text('gal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('mL'));
    await tester.pumpAndSettle();

    expect(picked, VolumeUnit.milliliter);
  });

  testWidgets('keeps showing the value its parent gave it', (tester) async {
    await showPicker(tester, onChanged: (_) {});

    await tester.tap(find.text('gal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('mL'));
    await tester.pumpAndSettle();

    expect(find.text('gal'), findsOneWidget);
    expect(find.text('mL'), findsNothing);
  });

  testWidgets('leaving with Escape picks nothing', (tester) async {
    VolumeUnit? picked;
    await showPicker(tester, onChanged: (unit) => picked = unit);

    await tester.tap(find.text('gal'));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();

    expect(picked, isNull);
    expect(find.text('gal'), findsOneWidget);
    expect(find.text('L'), findsNothing);
  });
}
