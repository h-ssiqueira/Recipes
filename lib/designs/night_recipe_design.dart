import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/recipe.dart';

/// Near-black with gold accents. Two columns on wide screens.
class NightRecipeDesign extends StatelessWidget {
  const NightRecipeDesign({
    super.key,
    required this.recipe,
    required this.text,
  });

  final Recipe recipe;
  final RecipeText text;

  static const _night = Color(0xFF14110F);
  static const _cream = Color(0xFFF3EBDD);
  static const _gold = Color(0xFFE0B152);

  static const _title = TextStyle(
    color: _cream,
    fontSize: 40,
    fontWeight: FontWeight.w800,
  );
  static const _heading = TextStyle(
    color: _gold,
    fontSize: 13,
    letterSpacing: 3,
    fontWeight: FontWeight.w600,
  );
  static const _body = TextStyle(color: _cream, fontSize: 16, height: 1.5);
  static const _number = TextStyle(
    color: _gold,
    fontSize: 16,
    fontWeight: FontWeight.w700,
  );

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      backgroundColor: _night,
      appBar: AppBar(
        backgroundColor: _night,
        foregroundColor: _cream,
        title: Text(strings.appTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 720;
                final ingredients = _ingredients(strings);
                final steps = _steps(strings);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(text.name, style: _title),
                    const SizedBox(height: 32),
                    if (wide)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 2, child: ingredients),
                          const SizedBox(width: 40),
                          Expanded(flex: 3, child: steps),
                        ],
                      )
                    else
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ingredients,
                          const SizedBox(height: 32),
                          steps,
                        ],
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _ingredients(AppStrings strings) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(strings.ingredients.toUpperCase(), style: _heading),
        const SizedBox(height: 16),
        for (final item in text.ingredients)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Icon(Icons.circle, size: 6, color: _gold),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(item, style: _body)),
              ],
            ),
          ),
      ],
    );
  }

  Widget _steps(AppStrings strings) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(strings.steps.toUpperCase(), style: _heading),
        const SizedBox(height: 16),
        if (text.steps.isEmpty) Text(strings.noSteps, style: _body),
        for (var i = 0; i < text.steps.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 40,
                  child: Text('${i + 1}'.padLeft(2, '0'), style: _number),
                ),
                Expanded(child: Text(text.steps[i], style: _body)),
              ],
            ),
          ),
      ],
    );
  }
}
