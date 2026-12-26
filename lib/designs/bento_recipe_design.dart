import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/recipe.dart';

/// Pastel tiles in a bento grid for ingredients, and cards for the steps.
class BentoRecipeDesign extends StatelessWidget {
  const BentoRecipeDesign({
    super.key,
    required this.recipe,
    required this.text,
  });

  final Recipe recipe;
  final RecipeText text;

  static const _canvas = Color(0xFFF2F0F7);
  static const _ink = Color(0xFF26223A);
  static const _palette = [
    Color(0xFFFFD6A5),
    Color(0xFFCAFFBF),
    Color(0xFF9BF6FF),
    Color(0xFFFDFFB6),
    Color(0xFFFFC6FF),
  ];

  static const _title = TextStyle(
    color: _ink,
    fontSize: 34,
    fontWeight: FontWeight.w800,
    height: 1.1,
  );
  static const _heading = TextStyle(
    color: _ink,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.5,
  );
  static const _number = TextStyle(
    color: _ink,
    fontSize: 24,
    fontWeight: FontWeight.w800,
  );
  static const _tileText = TextStyle(color: _ink, fontSize: 16, height: 1.4);

  Color _colorFor(int index) => _palette[index % _palette.length];

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      backgroundColor: _canvas,
      appBar: AppBar(
        backgroundColor: _canvas,
        foregroundColor: _ink,
        elevation: 0,
        title: Text(strings.categoryLabel(recipe.category)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(text.name, style: _title),
          const SizedBox(height: 20),
          Text(strings.ingredients.toUpperCase(), style: _heading),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (var i = 0; i < text.ingredients.length; i++)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: _colorFor(i),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(text.ingredients[i], style: _tileText),
                ),
            ],
          ),
          const SizedBox(height: 28),
          Text(strings.steps.toUpperCase(), style: _heading),
          const SizedBox(height: 10),
          if (text.steps.isEmpty) Text(strings.noSteps, style: _tileText),
          for (var i = 0; i < text.steps.length; i++)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _colorFor(i + 2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${i + 1}', style: _number),
                  const SizedBox(width: 12),
                  Expanded(child: Text(text.steps[i], style: _tileText)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
