import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:year_in_review_2026/main.dart';

void main() {
  testWidgets('Story auto-advances, tap navigates, hold pauses', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const YearInReviewApp());
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('Diamond Anyanwu\nLagos'), findsOneWidget);

    // Auto-advance after 5 seconds -> personality card.
    await tester.pump(const Duration(seconds: 5));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('The Builder'), findsOneWidget);

    // Tap right side -> journey.
    await tester.tapAt(const Offset(380, 450));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Your year,\nin chapters'), findsOneWidget);

    // Tap left side -> back to personality.
    await tester.tapAt(const Offset(30, 450));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('The Builder'), findsOneWidget);

    // Press and hold pauses: no auto-advance while held.
    final gesture = await tester.startGesture(const Offset(206, 450));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Paused'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
    expect(find.text('The Builder'), findsOneWidget);
    await gesture.up();
    await tester.pump(const Duration(milliseconds: 300));
  });

  testWidgets('Badge wall shows real badges and tap enlarges', (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const YearInReviewApp());
    await tester.pump(const Duration(milliseconds: 500));
    // Tap through to badge wall (slide index 4).
    for (var i = 0; i < 4; i++) {
      await tester.tapAt(const Offset(380, 450));
      await tester.pump(const Duration(milliseconds: 600));
    }
    expect(find.text('Your badges,\nup close'), findsOneWidget);
    expect(find.byType(Image), findsWidgets);
    await tester.pump(const Duration(milliseconds: 1500));

    await tester.tap(find.byKey(const ValueKey('badge-AI Foundations')));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('AI Foundations'), findsWidgets);
    await tester.tap(find.text('Close'));
    await tester.pump(const Duration(milliseconds: 400));
  });
}
