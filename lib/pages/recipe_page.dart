import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../designs/bento_recipe_design.dart';
import '../designs/cards_recipe_design.dart';
import '../designs/chalkboard_recipe_design.dart';
import '../designs/cookbook_recipe_design.dart';
import '../designs/editorial_recipe_design.dart';
import '../designs/magazine_recipe_design.dart';
import '../designs/minimal_recipe_design.dart';
import '../designs/neo_recipe_design.dart';
import '../designs/night_recipe_design.dart';
import '../designs/receipt_recipe_design.dart';
import '../designs/spread_recipe_design.dart';
import '../l10n/app_strings.dart';
import '../models/recipe.dart';

/// Shows one recipe.
///
/// With [randomLayouts] (the default), each visit draws the recipe in the
/// cookbook or the spread layout, chosen at random when the page opens. Set
/// it to false to draw the recipe in the design named in its JSON file.
class RecipePage extends StatefulWidget {
  const RecipePage({
    super.key,
    required this.id,
    required this.recipes,
    required this.onThemeSelected,
    this.randomLayouts = true,
    this.random,
  });

  final String id;
  final Future<List<Recipe>> recipes;
  final ValueChanged<ThemeMode> onThemeSelected;
  final bool randomLayouts;

  /// Source of the random choice. Tests pass a seeded one.
  final Random? random;

  @override
  State<RecipePage> createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
  // Chosen once per visit, so changing the theme or language keeps it.
  late final bool _showSpread;

  @override
  void initState() {
    super.initState();
    _showSpread = (widget.random ?? Random()).nextBool();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return FutureBuilder<List<Recipe>>(
      future: widget.recipes,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _message(strings.loadError);
        }
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final all = snapshot.data ?? const <Recipe>[];
        final matches = all.where((recipe) => recipe.id == widget.id).toList();
        if (matches.isEmpty) {
          return _message(strings.recipeNotFound);
        }
        final recipe = matches.first;
        final languageCode = Localizations.localeOf(context).languageCode;
        return _designFor(recipe, recipe.localized(languageCode));
      },
    );
  }

  Widget _message(String message) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: Text(message)),
    );
  }

  Widget _designFor(Recipe recipe, RecipeText text) {
    final onThemeSelected = widget.onThemeSelected;
    if (widget.randomLayouts) {
      if (_showSpread) {
        return SpreadRecipeDesign(
          recipe: recipe,
          text: text,
          onThemeSelected: onThemeSelected,
        );
      }
      return CookbookRecipeDesign(
        recipe: recipe,
        text: text,
        onThemeSelected: onThemeSelected,
      );
    }
    switch (recipe.design) {
      case RecipeDesign.editorial:
        return EditorialRecipeDesign(recipe: recipe, text: text);
      case RecipeDesign.cards:
        return CardsRecipeDesign(recipe: recipe, text: text);
      case RecipeDesign.night:
        return NightRecipeDesign(recipe: recipe, text: text);
      case RecipeDesign.receipt:
        return ReceiptRecipeDesign(recipe: recipe, text: text);
      case RecipeDesign.magazine:
        return MagazineRecipeDesign(recipe: recipe, text: text);
      case RecipeDesign.minimal:
        return MinimalRecipeDesign(recipe: recipe, text: text);
      case RecipeDesign.chalkboard:
        return ChalkboardRecipeDesign(recipe: recipe, text: text);
      case RecipeDesign.bento:
        return BentoRecipeDesign(recipe: recipe, text: text);
      case RecipeDesign.neo:
        return NeoRecipeDesign(recipe: recipe, text: text);
    }
  }
}
