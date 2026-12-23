import 'package:benny_boo/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> openCalculator(WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: BennyBooApp()));
    await tester.tap(find.text('Calculator'));
    await tester.pumpAndSettle();
  }

  // The ring is the only DecoratedBox in the Stack that FocusRing builds.
  Finder ringAround(Finder field) => find.descendant(
    of: find.ancestor(of: field, matching: find.byType(Stack)).first,
    matching: find.byType(DecoratedBox),
  );

  testWidgets('resets the fields after leaving the page', (tester) async {
    await openCalculator(tester);
    await tester.enterText(find.byType(TextField).first, '3');
    expect(find.text('3'), findsOneWidget);

    await tester.tap(find.text('Tank'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Calculator'));
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.text('3'), findsNothing);
  });

  testWidgets('tab moves the focus ring to the next field', (tester) async {
    await openCalculator(tester);
    final tank = find.byType(TextField).first;
    final percent = find.byType(TextField).last;
    expect(ringAround(tank), findsNothing);

    await tester.tap(tank);
    await tester.pumpAndSettle();
    expect(ringAround(tank), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();
    expect(ringAround(tank), findsNothing);
    expect(ringAround(percent), findsOneWidget);
  });
}
