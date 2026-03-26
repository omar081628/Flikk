// test/widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flikk/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FlikkApp());

    // Verify the app starts (basic smoke test)
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
