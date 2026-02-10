import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:creative/main.dart';
import 'package:creative/theme/app_theme.dart';

void main() {
  testWidgets('App should load and show LifeGrid dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(CreativeApp(
      theme: AppTheme.getTheme(useGoogleFonts: false),
    ));

    expect(find.text('LifeGrid'), findsOneWidget);
    expect(find.text('Exercise'), findsOneWidget);
  });

  testWidgets('Should navigate to Life Calendar', (WidgetTester tester) async {
    await tester.pumpWidget(CreativeApp(
      theme: AppTheme.getTheme(useGoogleFonts: false),
    ));

    await tester.tap(find.byIcon(Icons.calendar_month));
    await tester.pumpAndSettle();

    expect(find.text('Your Life in Weeks'), findsOneWidget);
  });
}
