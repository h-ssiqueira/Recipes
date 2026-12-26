import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/recipe.dart';

/// A terracotta title band, short section bars, and large step numerals.
class MagazineRecipeDesign extends StatelessWidget {
  const MagazineRecipeDesign({
    super.key,
    required this.recipe,
    required this.text,
  });

  final Recipe recipe;
  final RecipeText text;

  static const _terracotta = Color(0xFFC8553D);
  static const _cream = Color(0xFFFFF8F2);
  static const _ink = Color(0xFF3A2A22);

  static const _kicker = TextStyle(
    color: Colors.white,
    fontSize: 13,
    letterSpacing: 3,
    fontWeight: FontWeight.w700,
  );
  static const _headline = TextStyle(
    color: Colors.white,
    fontSize: 48,
    height: 1.0,
    fontWeight: FontWeight.w900,
  );
  static const _section = TextStyle(
    color: _ink,
    fontSize: 22,
    fontWeight: FontWeight.w800,
  );
  static const _body = TextStyle(color: _ink, fontSize: 17, height: 1.5);
  static const _bigNumber = TextStyle(
    color: _terracotta,
    fontSize: 64,
    height: 0.9,
    fontWeight: FontWeight.w200,
  );

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      backgroundColor: _cream,
      appBar: AppBar(
        backgroundColor: _terracotta,
        foregroundColor: Colors.white,
        title: Text(strings.appTitle),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  color: _terracotta,
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        strings.categoryLabel(recipe.category).toUpperCase(),
                        style: _kicker,
                      ),
                      const SizedBox(height: 12),
                      Text(text.name, style: _headline),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _bar(),
                      Text(strings.ingredients, style: _section),
                      const SizedBox(height: 12),
                      for (final item in text.ingredients)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text('—  $item', style: _body),
                        ),
                      const SizedBox(height: 32),
                      _bar(),
                      Text(strings.steps, style: _section),
                      const SizedBox(height: 12),
                      if (text.steps.isEmpty)
                        Text(strings.noSteps, style: _body),
                      for (var i = 0; i < text.steps.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${i + 1}', style: _bigNumber),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(text.steps[i], style: _body),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _bar() {
    return Container(
      width: 48,
      height: 4,
      margin: const EdgeInsets.only(bottom: 12),
      color: _terracotta,
    );
  }
}
