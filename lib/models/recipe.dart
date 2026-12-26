/// The visual design a recipe page is drawn with. See `lib/designs/`.
enum RecipeDesign {
  editorial,
  cards,
  night,
  receipt,
  magazine,
  minimal,
  chalkboard,
  bento,
  neo,
}

/// Where a recipe is listed on the home page.
enum RecipeCategory { savory, sweet }

/// How hard a recipe is to make.
enum RecipeDifficulty { easy, medium, hard }

/// One recipe in one language.
class RecipeText {
  const RecipeText({
    required this.name,
    required this.ingredients,
    required this.steps,
  });

  factory RecipeText.fromJson(Map<String, dynamic> json) {
    return RecipeText(
      name: json['name'] as String,
      ingredients: List<String>.from(json['ingredients'] as List<dynamic>),
      steps: List<String>.from(json['steps'] as List<dynamic>),
    );
  }

  final String name;
  final List<String> ingredients;

  /// Empty when the preparation has not been written yet.
  final List<String> steps;
}

/// A recipe with its texts in each language, and the facts shown on its page.
class Recipe {
  const Recipe({
    required this.id,
    required this.category,
    required this.design,
    required this.servings,
    required this.estimatedMinutes,
    required this.difficulty,
    required this.image,
    required this.translations,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    final translations = json['translations'] as Map<String, dynamic>;
    return Recipe(
      id: json['id'] as String,
      category: RecipeCategory.values.byName(json['category'] as String),
      design: RecipeDesign.values.byName(json['design'] as String),
      servings: json['servings'] as int,
      estimatedMinutes: json['estimatedMinutes'] as int,
      difficulty: RecipeDifficulty.values.byName(json['difficulty'] as String),
      image: json['image'] as String?,
      translations: translations.map(
        (language, value) => MapEntry(
          language,
          RecipeText.fromJson(value as Map<String, dynamic>),
        ),
      ),
    );
  }

  final String id;
  final RecipeCategory category;
  final RecipeDesign design;

  /// How many portions the recipe makes.
  final int servings;

  /// Estimated total time, in minutes, including waiting and baking.
  final int estimatedMinutes;

  final RecipeDifficulty difficulty;

  /// Asset path of the picture, such as `assets/recipes/brownie.jpg`.
  /// Null when there is no picture yet.
  final String? image;

  final Map<String, RecipeText> translations;

  /// The text for [languageCode], falling back to English.
  RecipeText localized(String languageCode) {
    return translations[languageCode] ?? translations['en']!;
  }
}
