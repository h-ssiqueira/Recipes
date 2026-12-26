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

/// A recipe with its texts in each language.
class Recipe {
  const Recipe({
    required this.id,
    required this.category,
    required this.design,
    required this.translations,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    final translations = json['translations'] as Map<String, dynamic>;
    return Recipe(
      id: json['id'] as String,
      category: RecipeCategory.values.byName(json['category'] as String),
      design: RecipeDesign.values.byName(json['design'] as String),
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
  final Map<String, RecipeText> translations;

  /// The text for [languageCode], falling back to English.
  RecipeText localized(String languageCode) {
    return translations[languageCode] ?? translations['en']!;
  }
}
