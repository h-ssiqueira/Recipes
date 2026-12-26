import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/recipe.dart';

/// White space, hairline dividers, and a light sans-serif title.
class MinimalRecipeDesign extends StatelessWidget {
  const MinimalRecipeDesign({
    super.key,
    required this.recipe,
    required this.text,
  });

  final Recipe recipe;
  final RecipeText text;

  static const _ink = Color(0xFF111111);
  static const _grey = Color(0xFF8A8A8A);
  static const _hairline = Color(0xFFE4E4E4);

  static const _title = TextStyle(
    color: _ink,
    fontSize: 36,
    fontWeight: FontWeight.w300,
    letterSpacing: -0.5,
  );
  static const _caps = TextStyle(
    color: _grey,
    fontSize: 12,
    letterSpacing: 2.5,
    fontWeight: FontWeight.w600,
  );
  static const _body = TextStyle(color: _ink, fontSize: 16, height: 1.6);

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: _ink,
        elevation: 0,
        title: Text(strings.appTitle),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
            children: [
              Text(
                strings.categoryLabel(recipe.category).toUpperCase(),
                style: _caps,
              ),
              const SizedBox(height: 8),
              Text(text.name, style: _title),
              const SizedBox(height: 48),
              Text(strings.ingredients.toUpperCase(), style: _caps),
              const SizedBox(height: 16),
              for (final item in text.ingredients) ...[
                Text(item, style: _body),
                const Divider(height: 24, color: _hairline),
              ],
              const SizedBox(height: 32),
              Text(strings.steps.toUpperCase(), style: _caps),
              const SizedBox(height: 16),
              if (text.steps.isEmpty) Text(strings.noSteps, style: _body),
              for (var i = 0; i < text.steps.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${i + 1}   ',
                          style: const TextStyle(color: _grey),
                        ),
                        TextSpan(text: text.steps[i]),
                      ],
                    ),
                    style: _body,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
