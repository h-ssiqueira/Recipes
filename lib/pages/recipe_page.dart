import 'package:material_ui/material_ui.dart';

import '../designs/bento_recipe_design.dart';
import '../designs/cards_recipe_design.dart';
import '../designs/chalkboard_recipe_design.dart';
import '../designs/editorial_recipe_design.dart';
import '../designs/magazine_recipe_design.dart';
import '../designs/minimal_recipe_design.dart';
import '../designs/neo_recipe_design.dart';
import '../designs/night_recipe_design.dart';
import '../designs/receipt_recipe_design.dart';
import '../l10n/app_strings.dart';
import '../models/recipe.dart';

/// Shows one recipe, drawn in the design named in its JSON file.
class RecipePage extends StatelessWidget {
  const RecipePage({
    super.key,
    required this.id,
    required this.recipes,
  });

  final String id;
  final Future<List<Recipe>> recipes;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return FutureBuilder<List<Recipe>>(
      future: recipes,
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
        final matches = all.where((recipe) => recipe.id == id).toList();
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
