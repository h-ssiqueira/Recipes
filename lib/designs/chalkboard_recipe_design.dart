import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/recipe.dart';

/// A green chalkboard in a wooden frame, with italic chalk type.
class ChalkboardRecipeDesign extends StatelessWidget {
  const ChalkboardRecipeDesign({
    super.key,
    required this.recipe,
    required this.text,
  });

  final Recipe recipe;
  final RecipeText text;

  static const _deep = Color(0xFF0F1E16);
  static const _board = Color(0xFF1F3B2D);
  static const _frame = Color(0xFF8B5E3C);
  static const _chalk = Color(0xFFF2F2EA);
  static const _dust = Color(0xFFA9C4B4);

  static const _title = TextStyle(
    color: _chalk,
    fontSize: 38,
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w600,
    letterSpacing: 1,
  );
  static const _heading = TextStyle(
    color: _dust,
    fontSize: 15,
    fontStyle: FontStyle.italic,
    letterSpacing: 1.5,
  );
  static const _chalkText = TextStyle(
    color: _chalk,
    fontSize: 17,
    fontStyle: FontStyle.italic,
    height: 1.5,
  );

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      backgroundColor: _deep,
      appBar: AppBar(
        backgroundColor: _deep,
        foregroundColor: _chalk,
        title: Text(strings.categoryLabel(recipe.category)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: _board,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _frame, width: 12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(text.name, style: _title),
                  const SizedBox(height: 24),
                  Text(strings.ingredients, style: _heading),
                  const SizedBox(height: 8),
                  for (final item in text.ingredients)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text('• $item', style: _chalkText),
                    ),
                  const SizedBox(height: 24),
                  Text(strings.steps, style: _heading),
                  const SizedBox(height: 8),
                  if (text.steps.isEmpty)
                    Text(strings.noSteps, style: _chalkText),
                  for (var i = 0; i < text.steps.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text(
                        '${i + 1}) ${text.steps[i]}',
                        style: _chalkText,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
