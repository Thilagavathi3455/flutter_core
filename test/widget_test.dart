import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_core/main.dart';

void main() {
  testWidgets('App shows Home Screen title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Home Screen'), findsOneWidget);

    // Dispose the widget tree so the stream is cancelled
    await tester.pumpWidget(const SizedBox());

    // Let the pending 1-second timer fire
    await tester.pump(const Duration(seconds: 2));
  });
}
