import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/recipe.dart';

/// Neo-brutalist: a yellow page, heavy black borders, and hard shadows.
class NeoRecipeDesign extends StatelessWidget {
  const NeoRecipeDesign({
    super.key,
    required this.recipe,
    required this.text,
  });

  final Recipe recipe;
  final RecipeText text;

  static const _yellow = Color(0xFFFFE14D);
  static const _black = Color(0xFF111111);
  static const _white = Color(0xFFFFFFFF);

  static const _title = TextStyle(
    color: _black,
    fontSize: 42,
    fontWeight: FontWeight.w900,
    height: 1.0,
  );
  static const _heading = TextStyle(
    color: _black,
    fontSize: 18,
    fontWeight: FontWeight.w900,
  );
  static const _body = TextStyle(color: _black, fontSize: 16, height: 1.45);
  static const _badgeText = TextStyle(
    color: _yellow,
    fontSize: 16,
    fontWeight: FontWeight.w900,
  );

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      backgroundColor: _yellow,
      appBar: AppBar(
        backgroundColor: _black,
        foregroundColor: _yellow,
        title: Text(strings.appTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(text.name.toUpperCase(), style: _title),
          const SizedBox(height: 28),
          _block(strings.ingredients, [
            for (final item in text.ingredients)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('▪ $item', style: _body),
              ),
          ]),
          _block(strings.steps, [
            if (text.steps.isEmpty) Text(strings.noSteps, style: _body),
            for (var i = 0; i < text.steps.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _badge('${i + 1}'),
                    const SizedBox(width: 12),
                    Expanded(child: Text(text.steps[i], style: _body)),
                  ],
                ),
              ),
          ]),
        ],
      ),
    );
  }

  Widget _block(String title, List<Widget> children) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(right: 8, bottom: 28),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _white,
        border: Border.all(color: _black, width: 3),
        boxShadow: const [BoxShadow(color: _black, offset: Offset(8, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title.toUpperCase(), style: _heading),
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    );
  }

  Widget _badge(String label) {
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      color: _black,
      child: Text(label, style: _badgeText),
    );
  }
}
