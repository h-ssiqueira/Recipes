import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipes/l10n/app_strings.dart';
import 'package:recipes/main.dart';

/// Reads the bundled assets straight from the project folder.
Future<String> _readProjectFile(String key) async {
  return File(key).readAsStringSync();
}

void main() {
  testWidgets('lists the recipes in English by default', (tester) async {
    await tester.pumpWidget(const RecipesApp(loadAsset: _readProjectFile));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.en.savory), findsOneWidget);
    expect(find.text('Baked Eggs'), findsOneWidget);
    expect(find.text('Spoon Cake (Bolo de Colher)'), findsOneWidget);
  });

  testWidgets('switches the list to Portuguese', (tester) async {
    await tester.pumpWidget(const RecipesApp(loadAsset: _readProjectFile));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.language));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.en.languagePortuguese));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.pt.appTitle), findsOneWidget);
    expect(find.text(AppStrings.pt.savory), findsOneWidget);
    expect(find.text('Ovos Assados'), findsOneWidget);
  });

  testWidgets('opens a recipe in its own design', (tester) async {
    await tester.pumpWidget(const RecipesApp(loadAsset: _readProjectFile));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Baked Eggs'));
    await tester.pumpAndSettle();

    expect(find.text('3 tablespoons tomato sauce'), findsOneWidget);
    expect(find.text(AppStrings.en.noSteps), findsOneWidget);
  });
}
