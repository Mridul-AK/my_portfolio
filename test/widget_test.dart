import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:portfolio/main.dart';

void main() {
  testWidgets('renders without overflow on desktop', (tester) async {
    tester.view.physicalSize = const Size(1280, 2000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump();

    expect(find.text("Hi, I'm Mridul."), findsOneWidget);
    expect(find.text('Featured projects'), findsOneWidget);
    expect(find.text('Telious Technologies'), findsOneWidget);
    expect(find.text('Feb 2025 — Nov 2026'), findsOneWidget);
    expect(find.text('Jan 2024 — Jan 2025'), findsOneWidget);
    expect(find.text('Food Delivery & Order Tracking'), findsOneWidget);
    expect(find.text('BookEase — On-Demand Booking'), findsOneWidget);
    expect(find.text('3 Years'), findsNWidgets(2));
    expect(find.text('6+'), findsNWidgets(2));
    expect(find.text('CCAvenue'), findsOneWidget);
    expect(find.text('Live Web Demo'), findsOneWidget);
    expect(find.text('Enterprise Project · Telious Technologies'), findsNWidgets(2));
    expect(find.text('MVVM'), findsNWidgets(2));
  });

  testWidgets('renders without overflow on mobile', (tester) async {
    tester.view.physicalSize = const Size(390, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump();

    expect(find.text("Hi, I'm Mridul."), findsOneWidget);
    expect(find.text('Food Delivery & Order Tracking'), findsOneWidget);
  });
}
