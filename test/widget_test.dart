import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recipes/l10n/app_strings.dart';
import 'package:recipes/main.dart';

void main() {
  testWidgets('starts in English in the test environment', (tester) async {
    await tester.pumpWidget(const RecipesApp());

    expect(find.text(AppStrings.en.setupComplete), findsOneWidget);
  });

  testWidgets('can switch to Portuguese', (tester) async {
    await tester.pumpWidget(const RecipesApp());

    await tester.tap(find.byIcon(Icons.language));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.en.languagePortuguese));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.pt.appTitle), findsOneWidget);
    expect(find.text(AppStrings.pt.setupComplete), findsOneWidget);
  });
}
