import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:asisteapp/main.dart';

void main() {
  testWidgets('AsisteApp starts and shows HomePage', (WidgetTester tester) async {
    await tester.pumpWidget(AsisteApp());
    await tester.pumpAndSettle();
    expect(find.text('AsisteApp — Home'), findsOneWidget);
  });

  testWidgets('Check-in GPS button exists', (WidgetTester tester) async {
    await tester.pumpWidget(AsisteApp());
    await tester.pumpAndSettle();
    expect(find.text('Check-in GPS'), findsOneWidget);
  });

  testWidgets('Check-out GPS button exists', (WidgetTester tester) async {
    await tester.pumpWidget(AsisteApp());
    await tester.pumpAndSettle();
    expect(find.text('Check-out GPS'), findsOneWidget);
  });
}
