import 'package:flutter_test/flutter_test.dart';
import 'package:recipes/l10n/app_strings.dart';
import 'package:recipes/models/recipe.dart';

void main() {
  test('labels each recipe category in English and Portuguese', () {
    expect(AppStrings.en.categoryLabel(RecipeCategory.savory), 'Savory');
    expect(AppStrings.en.categoryLabel(RecipeCategory.sweet), 'Sweet');
    expect(AppStrings.pt.categoryLabel(RecipeCategory.savory), 'Salgadas');
    expect(AppStrings.pt.categoryLabel(RecipeCategory.sweet), 'Doces');
  });

  test('labels each difficulty level in English and Portuguese', () {
    expect(AppStrings.en.difficultyLabel(RecipeDifficulty.easy), 'Easy');
    expect(AppStrings.en.difficultyLabel(RecipeDifficulty.medium), 'Medium');
    expect(AppStrings.en.difficultyLabel(RecipeDifficulty.hard), 'Hard');
    expect(AppStrings.pt.difficultyLabel(RecipeDifficulty.easy), 'Fácil');
    expect(AppStrings.pt.difficultyLabel(RecipeDifficulty.medium), 'Médio');
    expect(AppStrings.pt.difficultyLabel(RecipeDifficulty.hard), 'Difícil');
  });

  test('uses Portuguese for "pt" and English for any other code', () {
    expect(AppStrings.forLanguageCode('pt').appTitle, 'Receitas');
    expect(AppStrings.forLanguageCode('en').appTitle, 'Recipes');
    expect(AppStrings.forLanguageCode('fr').appTitle, 'Recipes');
  });
}
