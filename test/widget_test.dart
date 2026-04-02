import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cafflow/main.dart';

void main() {
  testWidgets('Login screen renders expected content', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CafflowApp());

    expect(find.text('Warung Joice'), findsOneWidget);
    expect(find.text('Email or Phone Number'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Valid login navigates to dashboard', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CafflowApp());

    await tester.enterText(
      find.byType(TextFormField).first,
      'merchant@business.com',
    );
    await tester.enterText(find.byType(TextFormField).last, 'mypassword123');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('The Fluid Merchant'), findsOneWidget);
    expect(find.text('Warung Kopi Senja'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
  });

  testWidgets('Dashboard sales tab opens sales page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CafflowApp());

    await tester.enterText(
      find.byType(TextFormField).first,
      'merchant@business.com',
    );
    await tester.enterText(find.byType(TextFormField).last, 'mypassword123');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sales').first);
    await tester.pumpAndSettle();

    expect(find.text('New Transaction'), findsOneWidget);
    expect(find.text('Current Cart'), findsOneWidget);
    expect(find.text('Checkout'), findsOneWidget);
  });

  testWidgets('Dashboard inventory tab opens inventory page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CafflowApp());

    await tester.enterText(
      find.byType(TextFormField).first,
      'merchant@business.com',
    );
    await tester.enterText(find.byType(TextFormField).last, 'mypassword123');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Inventory').first);
    await tester.pumpAndSettle();

    expect(find.text('Product List'), findsOneWidget);
    expect(find.text('Arabica Dark Roast'), findsOneWidget);
  });

  testWidgets('Dashboard settings tab opens settings page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CafflowApp());

    await tester.enterText(
      find.byType(TextFormField).first,
      'merchant@business.com',
    );
    await tester.enterText(find.byType(TextFormField).last, 'mypassword123');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Settings').first);
    await tester.pumpAndSettle();

    expect(find.text('Adi Santoso'), findsOneWidget);
    expect(find.text('APP PREFERENCES'), findsOneWidget);
    expect(find.text('Log Out'), findsOneWidget);
  });

  testWidgets('Dashboard reports tab opens reports page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CafflowApp());

    await tester.enterText(
      find.byType(TextFormField).first,
      'merchant@business.com',
    );
    await tester.enterText(find.byType(TextFormField).last, 'mypassword123');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.analytics).first);
    await tester.pumpAndSettle();

    expect(find.text('NET REVENUE'), findsOneWidget);
    expect(find.text('Category Performance'), findsOneWidget);
    expect(find.text('Top Products'), findsOneWidget);
  });
}
