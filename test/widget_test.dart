// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:weatherapp/main.dart';

void main() {
  testWidgets('navigates between example pages', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Pick a user profile'), findsOneWidget);

    await tester.tap(find.text('Card'));
    await tester.pumpAndSettle();

    expect(find.text('Hello, student!'), findsOneWidget);

    await tester.tap(find.text('Counter'));
    await tester.pumpAndSettle();

    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.text('Plus'));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Playground'));
    await tester.pumpAndSettle();

    expect(find.text('Playground'), findsWidgets);
    expect(
      find.text('Code entry area'),
      findsOneWidget,
    );
    expect(
      find.text('Students edit lib/pages/playground_page.dart directly in the codebase. The panel below marks the place to write and test Flutter code.'),
      findsOneWidget,
    );
    expect(
      find.byType(SelectableText),
      findsOneWidget,
    );
  });
}
