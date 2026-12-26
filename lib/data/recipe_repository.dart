import 'dart:convert';

import '../models/recipe.dart';

/// Reads the recipe index and every recipe file through [loadString].
class RecipeRepository {
  const RecipeRepository({required this.loadString});

  /// Reads one bundled file as text, for example `assets/recipes/index.json`.
  final Future<String> Function(String key) loadString;

  static const _folder = 'assets/recipes';

  /// Loads the recipes in the order listed in the index file.
  Future<List<Recipe>> loadAll() async {
    final indexText = await loadString('$_folder/index.json');
    final ids = jsonDecode(indexText) as List<dynamic>;
    final recipes = <Recipe>[];
    for (final id in ids) {
      final text = await loadString('$_folder/$id.json');
      final json = jsonDecode(text) as Map<String, dynamic>;
      recipes.add(Recipe.fromJson(json));
    }
    return recipes;
  }
}
