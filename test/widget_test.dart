import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laba07/main.dart';

void main() {
  testWidgets('RGB Color Picker widget test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verify title is rendered
    expect(find.text('Підбір кольорів RGB'), findsOneWidget);

    // Verify default initial RGB state text: RGB(128, 128, 128)
    expect(find.text('RGB(128, 128, 128)'), findsOneWidget);

    // Verify sliders exist
    expect(find.byType(Slider), findsNWidgets(3));
  });
}
