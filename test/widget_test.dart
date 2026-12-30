import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipes/data/recipe_repository.dart';
import 'package:recipes/designs/cookbook_recipe_design.dart';
import 'package:recipes/designs/spread_recipe_design.dart';
import 'package:recipes/l10n/app_strings.dart';
import 'package:recipes/main.dart';
import 'package:recipes/models/design_mode.dart';
import 'package:recipes/pages/recipe_page.dart';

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

  testWidgets('filters the recipes as you type', (tester) async {
    await tester.pumpWidget(const RecipesApp(loadAsset: _readProjectFile));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'brownie');
    await tester.pumpAndSettle();

    expect(find.text('Apple Brownie'), findsOneWidget);
    expect(find.text('Baked Eggs'), findsNothing);
  });

  testWidgets('finds ingredients in both languages, without accents', (
    tester,
  ) async {
    await tester.pumpWidget(const RecipesApp(loadAsset: _readProjectFile));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'mucarela');
    await tester.pumpAndSettle();

    expect(find.text('Baked Eggs'), findsOneWidget);
    expect(find.text('Spoon Cake (Bolo de Colher)'), findsNothing);
  });

  testWidgets('shows a message when no recipe matches', (tester) async {
    await tester.pumpWidget(const RecipesApp(loadAsset: _readProjectFile));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'zzzz');
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.en.noResults), findsOneWidget);
  });

  testWidgets('switches between the list and the cards view', (tester) async {
    await tester.pumpWidget(const RecipesApp(loadAsset: _readProjectFile));
    await tester.pumpAndSettle();
    expect(find.byType(SliverList), findsWidgets);
    expect(find.byType(SliverGrid), findsNothing);

    await tester.tap(find.text(AppStrings.en.viewCards));
    await tester.pumpAndSettle();
    expect(find.byType(SliverGrid), findsWidgets);
    expect(find.byType(SliverList), findsNothing);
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

  testWidgets('opens a recipe with its servings and difficulty', (
    tester,
  ) async {
    await tester.pumpWidget(const RecipesApp(loadAsset: _readProjectFile));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Baked Eggs'));
    await tester.pumpAndSettle();

    expect(find.text('3 tablespoons tomato sauce'), findsOneWidget);
    expect(find.text(AppStrings.en.noSteps), findsOneWidget);
    expect(find.text('2 servings'), findsOneWidget);
    expect(find.text(AppStrings.en.difficultyEasy), findsOneWidget);
  });

  testWidgets('draws a recipe in dark mode without errors', (tester) async {
    await tester.pumpWidget(
      const RecipesApp(
        loadAsset: _readProjectFile,
        initialThemeMode: ThemeMode.dark,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Baked Eggs'));
    await tester.pumpAndSettle();

    expect(find.text('3 tablespoons tomato sauce'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('changes the language from the top bar of a recipe page', (
    tester,
  ) async {
    await tester.pumpWidget(const RecipesApp(loadAsset: _readProjectFile));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Baked Eggs'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.language).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.en.languagePortuguese));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.pt.ingredients.toUpperCase()), findsOneWidget);
  });

  testWidgets('changes the design from the top bar of a recipe page', (
    tester,
  ) async {
    const repository = RecipeRepository(loadString: _readProjectFile);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: RecipePage(
          id: 'ovos-assados',
          recipes: repository.loadAll(),
          design: DesignMode.cookbook,
          onLanguageSelected: (_) {},
          onThemeSelected: (_) {},
          onDesignSelected: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(CookbookRecipeDesign), findsOneWidget);

    await tester.tap(find.byIcon(Icons.design_services_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.en.designSpread));
    await tester.pumpAndSettle();

    expect(find.byType(SpreadRecipeDesign), findsOneWidget);
    expect(find.byType(CookbookRecipeDesign), findsNothing);
  });

  testWidgets('chooses the cookbook or the spread layout at random', (
    tester,
  ) async {
    const repository = RecipeRepository(loadString: _readProjectFile);
    final layouts = <Type>{};
    for (var seed = 0; seed < 20; seed++) {
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey(seed),
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: RecipePage(
            id: 'ovos-assados',
            recipes: repository.loadAll(),
            design: DesignMode.random,
            onLanguageSelected: (_) {},
            onThemeSelected: (_) {},
            onDesignSelected: (_) {},
            random: Random(seed),
          ),
        ),
      );
      await tester.pumpAndSettle();
      layouts.add(
        find.byType(CookbookRecipeDesign).evaluate().isNotEmpty
            ? CookbookRecipeDesign
            : SpreadRecipeDesign,
      );
    }
    expect(layouts, {CookbookRecipeDesign, SpreadRecipeDesign});
  });

  testWidgets('uses the selected cookbook or spread layout', (tester) async {
    const repository = RecipeRepository(loadString: _readProjectFile);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: RecipePage(
          id: 'ovos-assados',
          recipes: repository.loadAll(),
          design: DesignMode.cookbook,
          onLanguageSelected: (_) {},
          onThemeSelected: (_) {},
          onDesignSelected: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(CookbookRecipeDesign), findsOneWidget);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: RecipePage(
          key: const ValueKey(DesignMode.spread),
          id: 'ovos-assados',
          recipes: repository.loadAll(),
          design: DesignMode.spread,
          onLanguageSelected: (_) {},
          onThemeSelected: (_) {},
          onDesignSelected: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(SpreadRecipeDesign), findsOneWidget);
  });
}
