import 'package:flutter/widgets.dart';

import '../models/recipe.dart';

/// Every user-facing text in the app, in each supported language.
///
/// Add a field here and give it a value in both [en] and [pt]. The compiler
/// rejects a language that is missing a value, so the two stay in sync.
class AppStrings {
  const AppStrings({
    required this.appTitle,
    required this.languageMenu,
    required this.languageEnglish,
    required this.languagePortuguese,
    required this.themeTooltip,
    required this.designTooltip,
    required this.designCookbook,
    required this.designRandom,
    required this.designSpread,
    required this.searchHint,
    required this.noResults,
    required this.viewList,
    required this.viewCards,
    required this.savory,
    required this.sweet,
    required this.ingredients,
    required this.steps,
    required this.noSteps,
    required this.noRecipes,
    required this.loadError,
    required this.recipeNotFound,
    required this.servingsUnit,
    required this.minutesUnit,
    required this.difficultyEasy,
    required this.difficultyMedium,
    required this.difficultyHard,
  });

  final String appTitle;
  final String languageMenu;
  final String languageEnglish;
  final String languagePortuguese;
  final String themeTooltip;
  final String designTooltip;
  final String designCookbook;
  final String designRandom;
  final String designSpread;
  final String searchHint;
  final String noResults;
  final String viewList;
  final String viewCards;
  final String savory;
  final String sweet;
  final String ingredients;
  final String steps;
  final String noSteps;
  final String noRecipes;
  final String loadError;
  final String recipeNotFound;
  final String servingsUnit;
  final String minutesUnit;
  final String difficultyEasy;
  final String difficultyMedium;
  final String difficultyHard;

  static const en = AppStrings(
    appTitle: 'Recipes',
    languageMenu: 'Language',
    languageEnglish: 'English',
    languagePortuguese: 'Portuguese',
    themeTooltip: 'Light or dark mode',
    designTooltip: 'Choose your design',
    designCookbook: 'cookbook',
    designRandom: 'random',
    designSpread: 'spread',
    searchHint: 'Search by name or ingredient',
    noResults: 'No recipes match your search',
    viewList: 'List',
    viewCards: 'Cards',
    savory: 'Savory',
    sweet: 'Sweet',
    ingredients: 'Ingredients',
    steps: 'Steps',
    noSteps: 'Steps not written yet',
    noRecipes: 'No recipes yet',
    loadError: 'Could not load the recipes',
    recipeNotFound: 'Recipe not found',
    servingsUnit: 'servings',
    minutesUnit: 'min',
    difficultyEasy: 'Easy',
    difficultyMedium: 'Medium',
    difficultyHard: 'Hard',
  );

  static const pt = AppStrings(
    appTitle: 'Receitas',
    languageMenu: 'Idioma',
    languageEnglish: 'Inglês',
    languagePortuguese: 'Português',
    themeTooltip: 'Modo claro ou escuro',
    designTooltip: 'Escolha o layout',
    designCookbook: 'Livro de receitas',
    designRandom: 'Aleatório',
    designSpread: 'Página dupla',
    searchHint: 'Buscar por nome ou ingrediente',
    noResults: 'Nenhuma receita encontrada',
    viewList: 'Lista',
    viewCards: 'Cartões',
    savory: 'Salgadas',
    sweet: 'Doces',
    ingredients: 'Ingredientes',
    steps: 'Modo de preparo',
    noSteps: 'Modo de preparo ainda não escrito',
    noRecipes: 'Nenhuma receita ainda',
    loadError: 'Não foi possível carregar as receitas',
    recipeNotFound: 'Receita não encontrada',
    servingsUnit: 'porções',
    minutesUnit: 'min',
    difficultyEasy: 'Fácil',
    difficultyMedium: 'Médio',
    difficultyHard: 'Difícil',
  );

  /// The strings for the language of [context], falling back to English.
  static AppStrings of(BuildContext context) {
    return forLanguageCode(Localizations.localeOf(context).languageCode);
  }

  /// The strings for a language code. Unknown codes use English.
  static AppStrings forLanguageCode(String code) => code == 'pt' ? pt : en;

  /// The label for a recipe category, such as "Savory" or "Salgadas".
  String categoryLabel(RecipeCategory category) {
    return category == RecipeCategory.sweet ? sweet : savory;
  }

  /// The label for a difficulty level, such as "Easy" or "Fácil".
  String difficultyLabel(RecipeDifficulty difficulty) {
    return switch (difficulty) {
      RecipeDifficulty.easy => difficultyEasy,
      RecipeDifficulty.medium => difficultyMedium,
      RecipeDifficulty.hard => difficultyHard,
    };
  }
}
