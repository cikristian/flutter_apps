import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_dashboard_app/app.dart';

void main() {
  testWidgets('Dashboard app has a title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final titleFinder = find.text('Dashboard');
    expect(titleFinder, findsOneWidget);
  });

  testWidgets('Dashboard screen displays metrics', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final metricsFinder = find.byType(StatCard);
    expect(metricsFinder, findsWidgets);
  });

  testWidgets('Side navigation is present', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final sideNavFinder = find.byType(SideNav);
    expect(sideNavFinder, findsOneWidget);
  });

  testWidgets('Top bar is present', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final topBarFinder = find.byType(TopBar);
    expect(topBarFinder, findsOneWidget);
  });
}