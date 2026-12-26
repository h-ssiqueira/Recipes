import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:recipes/models/recipe.dart';

List<String> _readIndex() {
  final text = File('assets/recipes/index.json').readAsStringSync();
  return List<String>.from(jsonDecode(text) as List<dynamic>);
}

Recipe _readRecipe(String id) {
  final text = File('assets/recipes/$id.json').readAsStringSync();
  return Recipe.fromJson(jsonDecode(text) as Map<String, dynamic>);
}

void main() {
  test('every id in the index has a recipe file', () {
    for (final id in _readIndex()) {
      expect(File('assets/recipes/$id.json').existsSync(), isTrue, reason: id);
    }
  });

  test('every recipe has English and Portuguese texts', () {
    for (final id in _readIndex()) {
      final recipe = _readRecipe(id);
      expect(recipe.id, id);
      expect(recipe.translations.keys, containsAll(['en', 'pt']), reason: id);
    }
  });

  test('English and Portuguese have the same number of lines', () {
    for (final id in _readIndex()) {
      final recipe = _readRecipe(id);
      final en = recipe.localized('en');
      final pt = recipe.localized('pt');
      expect(pt.ingredients.length, en.ingredients.length, reason: id);
      expect(pt.steps.length, en.steps.length, reason: id);
    }
  });

  test('each recipe is drawn in a different design', () {
    final designs = _readIndex().map((id) => _readRecipe(id).design).toList();
    expect(designs.toSet().length, designs.length);
  });
}
