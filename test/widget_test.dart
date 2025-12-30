import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:offline_weather_app/main.dart';

void main() {
  testWidgets('Weather app launches', (WidgetTester tester) async {
    await tester.pumpWidget(const WeatherApp());

    expect(find.byType(Placeholder), findsOneWidget);
  });
}
