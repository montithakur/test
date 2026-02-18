import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:graphic_agency/main.dart';

void main() {
  testWidgets('App renders with bottom navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const GraphicAgencyApp());

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);
    expect(find.text('Portfolio'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Contact'), findsOneWidget);
  });

  testWidgets('Hero section displays agency name', (WidgetTester tester) async {
    await tester.pumpWidget(const GraphicAgencyApp());

    expect(find.textContaining('PixelCraft'), findsWidgets);
  });

  testWidgets('Navigation switches screens', (WidgetTester tester) async {
    await tester.pumpWidget(const GraphicAgencyApp());

    await tester.tap(find.byIcon(Icons.design_services_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Our Services'), findsOneWidget);
  });
}
