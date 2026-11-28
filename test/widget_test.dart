import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:e_commerce/Screens/About.dart';

void main() {
  // Network is unavailable in widget tests, so verify a static app tab.
  testWidgets('about tab renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: About()));
    expect(find.text('Welcome to the About page!'), findsOneWidget);
  });
}
