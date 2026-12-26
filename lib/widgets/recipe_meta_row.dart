import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/recipe.dart';

/// Servings, estimated time, and difficulty, shown together on a recipe page.
class RecipeMetaRow extends StatelessWidget {
  const RecipeMetaRow({
    super.key,
    required this.recipe,
    required this.color,
  });

  final Recipe recipe;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final style = TextStyle(color: color, fontSize: 15);

    return Wrap(
      spacing: 20,
      runSpacing: 8,
      children: [
        _item(
          Icons.people_outline,
          '${recipe.servings} ${strings.servingsUnit}',
          style,
        ),
        _item(
          Icons.schedule,
          '${recipe.estimatedMinutes} ${strings.minutesUnit}',
          style,
        ),
        _item(
          Icons.signal_cellular_alt,
          strings.difficultyLabel(recipe.difficulty),
          style,
        ),
      ],
    );
  }

  Widget _item(IconData icon, String label, TextStyle style) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: style.color),
        const SizedBox(width: 6),
        Text(label, style: style),
      ],
    );
  }
}
