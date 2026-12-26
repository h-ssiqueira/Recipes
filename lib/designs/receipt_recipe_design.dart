import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/recipe.dart';

/// A till receipt: monospace type, rules, and one line per item.
class ReceiptRecipeDesign extends StatelessWidget {
  const ReceiptRecipeDesign({
    super.key,
    required this.recipe,
    required this.text,
  });

  final Recipe recipe;
  final RecipeText text;

  static const _paper = Color(0xFFF4F1EA);
  static const _ink = Color(0xFF222222);
  static const _mono = TextStyle(
    fontFamily: 'monospace',
    fontSize: 15,
    height: 1.5,
    color: _ink,
  );
  static const _rule = TextStyle(
    fontFamily: 'monospace',
    fontSize: 15,
    color: Color(0xFF9A9486),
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
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                '*** ${text.name.toUpperCase()} ***',
                textAlign: TextAlign.center,
                style: _mono.copyWith(fontWeight: FontWeight.w700),
              ),
              _ruleLine(),
              _section(strings.ingredients),
              for (final item in text.ingredients) _line('[ ] $item'),
              _ruleLine(),
              _section(strings.steps),
              if (text.steps.isEmpty) _line(strings.noSteps),
              for (var i = 0; i < text.steps.length; i++)
                _line('${i + 1}. ${text.steps[i]}'),
              _ruleLine(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _line(String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(value, style: _mono),
    );
  }

  Widget _section(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      child: Text(
        title.toUpperCase(),
        style: _mono.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _ruleLine() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 12),
      child: Text(
        '------------------------------------------',
        maxLines: 1,
        overflow: TextOverflow.clip,
        style: _rule,
      ),
    );
  }
}
