import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/recipe.dart';

/// Cream paper, a serif title, and large numbered steps.
class EditorialRecipeDesign extends StatelessWidget {
  const EditorialRecipeDesign({
    super.key,
    required this.recipe,
    required this.text,
  });

  final Recipe recipe;
  final RecipeText text;

  static const _paper = Color(0xFFFBF6EE);
  static const _ink = Color(0xFF2B2118);
  static const _accent = Color(0xFFB5542D);

  static const _title = TextStyle(
    fontFamily: 'serif',
    fontSize: 44,
    height: 1.1,
    fontWeight: FontWeight.w700,
    color: _ink,
  );
  static const _label = TextStyle(
    fontSize: 13,
    letterSpacing: 2,
    fontWeight: FontWeight.w700,
    color: _accent,
  );
  static const _body = TextStyle(fontSize: 17, height: 1.5, color: _ink);
  static const _numeral = TextStyle(
    fontFamily: 'serif',
    fontSize: 34,
    fontWeight: FontWeight.w700,
    color: _accent,
  );

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      backgroundColor: _paper,
      appBar: AppBar(
        backgroundColor: _paper,
        foregroundColor: _ink,
        elevation: 0,
        title: Text(strings.categoryLabel(recipe.category)),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(text.name, style: _title),
              const Divider(height: 48, thickness: 2, color: _accent),
              Text(strings.ingredients.toUpperCase(), style: _label),
              const SizedBox(height: 12),
              for (final item in text.ingredients)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text(item, style: _body),
                ),
              const Divider(height: 48, thickness: 2, color: _accent),
              Text(strings.steps.toUpperCase(), style: _label),
              const SizedBox(height: 12),
              if (text.steps.isEmpty)
                Text(
                  strings.noSteps,
                  style: _body.copyWith(fontStyle: FontStyle.italic),
                ),
              for (var i = 0; i < text.steps.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 48,
                        child: Text('${i + 1}', style: _numeral),
                      ),
                      Expanded(child: Text(text.steps[i], style: _body)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
