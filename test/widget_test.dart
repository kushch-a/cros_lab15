import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/main.dart';

void main() {
  testWidgets('App UI elements and counter interaction check', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text("IPZ-31: Arsen's last Flutter App"), findsOneWidget);


    final fabFinder = find.byType(FloatingActionButton);
    expect(fabFinder, findsOneWidget);

    final iconFinder = find.widgetWithIcon(FloatingActionButton, Icons.camera_alt_outlined);
    expect(iconFinder, findsOneWidget);


    expect(find.text('x = 0'), findsOneWidget);
    expect(find.text('y = 0.0'), findsOneWidget); // 8*0 - 9*0 = 0


    await tester.tap(fabFinder);
    await tester.pump(); // Чекаємо оновлення екрану


    expect(find.text('x = 6'), findsOneWidget);

    expect(find.text('y = 234.0'), findsOneWidget);


    await tester.tap(fabFinder);
    await tester.pump();


    expect(find.text('x = 12'), findsOneWidget);
  });
}