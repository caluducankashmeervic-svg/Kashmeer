// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:xylophone_app/main.dart';

void main() {
  testWidgets('SoundBoard app displays 12 color buttons', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: SoundBoardPage())));

    // Verify that 12 colored sound keys are present.
    expect(find.text('SOUND BORED'), findsOneWidget);
    expect(find.byType(GestureDetector), findsNWidgets(12));

    // Tap the first play button and trigger a frame.
    await tester.tap(find.byType(ElevatedButton).first);
    await tester.pump();

    // Verify that the button can be tapped without errors.
    expect(find.text('Play1'), findsOneWidget);
  });
}
