// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:perudo/main.dart';

void main() {
  testWidgets('Perudo screen lays out without errors', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    expect(find.text('Total dice count:'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('empty parameter is reset when focus moves with the keyboard', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    final field = find.byType(TextFormField);
    await tester.tap(field);
    await tester.enterText(field, '');
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();

    expect(find.text('0'), findsOneWidget);
  });
}
