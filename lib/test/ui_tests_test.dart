import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/main.dart';

void main() {
  const String titleText = 'CS-32: Denys\'s last Flutter App';

  testWidgets('App shows correct title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text(titleText), findsOneWidget);
  });

  testWidgets('FloatingActionButton has pets icon',
          (WidgetTester tester) async {
        await tester.pumpWidget(const MyApp());

        expect(find.byIcon(Icons.pets), findsOneWidget);
      });

  testWidgets('Counter increments by 6', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    expect(find.text('6'), findsOneWidget);
  });
}
