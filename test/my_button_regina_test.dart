import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_button_regina/my_button_regina.dart';

void main() {
  testWidgets('CustomButton renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(
            label: 'Test Button',
            onPressed: () {},
            borderRadiusTanger: BorderRadius.circular(8),
          ),
        ),
      ),
    );
    expect(find.text('Test Button'), findsOneWidget);
  });

  testWidgets('CustomText renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomText(
            text: 'Hello Regina',
            fontSize: 16,
            color: Colors.blue,
          ),
        ),
      ),
    );
    expect(find.text('Hello Regina'), findsOneWidget);
  });
}