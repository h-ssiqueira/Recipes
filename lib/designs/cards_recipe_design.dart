import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/recipe.dart';

/// A teal hero header, ingredient chips, and one card per step.
class CardsRecipeDesign extends StatelessWidget {
  const CardsRecipeDesign({
    super.key,
    required this.recipe,
    required this.text,
  });

  final Recipe recipe;
  final RecipeText text;

  static const _teal = Color(0xFF0E7C7B);
  static const _mist = Color(0xFFE6F3F2);
  static const _heading = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: _teal,
  );

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      backgroundColor: _mist,
      appBar: AppBar(
        backgroundColor: _teal,
        foregroundColor: Colors.white,
        title: Text(strings.categoryLabel(recipe.category)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: _teal,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Text(
              text.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(strings.ingredients, style: _heading),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final item in text.ingredients)
                        Chip(
                          label: Text(item),
                          backgroundColor: _mist,
                          side: BorderSide.none,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(strings.steps, style: _heading),
          const SizedBox(height: 12),
          if (text.steps.isEmpty) Text(strings.noSteps),
          for (var i = 0; i < text.steps.length; i++)
            Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: _teal,
                  foregroundColor: Colors.white,
                  child: Text('${i + 1}'),
                ),
                title: Text(text.steps[i]),
              ),
            ),
        ],
      ),
    );
  }
}
