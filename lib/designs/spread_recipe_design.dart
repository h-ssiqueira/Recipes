import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/design_mode.dart';
import '../models/recipe.dart';
import '../widgets/recipe_meta_row.dart';
import '../widgets/recipe_picture.dart';
import '../widgets/top_bar_actions.dart';

/// Two facing pages, like an open cookbook: the picture, title, and
/// ingredients on the left, the numbered steps on a dark page on the right.
/// Stacks when narrow.
class SpreadRecipeDesign extends StatelessWidget {
  const SpreadRecipeDesign({
    super.key,
    required this.recipe,
    required this.text,
    required this.onLanguageSelected,
    required this.onThemeSelected,
    required this.onDesignSelected,
  });

  final Recipe recipe;
  final RecipeText text;
  final ValueChanged<Locale> onLanguageSelected;
  final ValueChanged<ThemeMode> onThemeSelected;
  final ValueChanged<DesignMode> onDesignSelected;

  static const _gold = Color(0xFFE0B152);
  static const _rightInk = Color(0xFFF3EBDD);
  static const _rightMuted = Color(0xFFB8AC9C);

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final palette = _Palette.of(context);

    final left = _pageBox(
      color: palette.leftPage,
      child: _ingredientsPage(palette, strings),
    );
    final right = _pageBox(
      color: palette.rightPage,
      child: _stepsPage(strings),
    );

    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
        backgroundColor: palette.background,
        foregroundColor: palette.leftInk,
        elevation: 0,
        title: Text(strings.categoryLabel(recipe.category)),
        actions: [
          TopBarActions(
            onThemeSelected: onThemeSelected,
            onDesignSelected: onDesignSelected,
            onLanguageSelected: onLanguageSelected,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 720) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [left, const SizedBox(height: 16), right],
                  );
                }
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: left),
                      Expanded(child: right),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _pageBox({required Color color, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: color,
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _ingredientsPage(_Palette palette, AppStrings strings) {
    final ink = palette.leftInk;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RecipePicture(
          recipe: recipe,
          height: 180,
          placeholderColor: palette.picture,
          iconColor: ink,
        ),
        const SizedBox(height: 20),
        Text(
          text.name,
          style: TextStyle(
            fontFamily: 'serif',
            fontSize: 40,
            fontWeight: FontWeight.w700,
            height: 1.1,
            color: ink,
          ),
        ),
        const SizedBox(height: 12),
        RecipeMetaRow(recipe: recipe, color: ink),
        const SizedBox(height: 20),
        Text(
          strings.ingredients.toUpperCase(),
          style: TextStyle(
            letterSpacing: 2,
            fontWeight: FontWeight.w700,
            color: ink,
          ),
        ),
        const SizedBox(height: 12),
        for (final item in text.ingredients)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              item,
              style: TextStyle(fontSize: 16, height: 1.4, color: ink),
            ),
          ),
      ],
    );
  }

  Widget _stepsPage(AppStrings strings) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.steps.toUpperCase(),
          style: const TextStyle(
            letterSpacing: 2,
            fontWeight: FontWeight.w700,
            color: _gold,
          ),
        ),
        const SizedBox(height: 16),
        if (text.steps.isEmpty)
          Text(
            strings.noSteps,
            style: const TextStyle(
              fontStyle: FontStyle.italic,
              color: _rightMuted,
            ),
          ),
        for (var i = 0; i < text.steps.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 32,
                  child: Text(
                    '${i + 1}',
                    style: const TextStyle(
                      color: _gold,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    text.steps[i],
                    style: const TextStyle(height: 1.5, color: _rightInk),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Colors for the spread layout: the page colors change with the theme.
class _Palette {
  const _Palette({
    required this.background,
    required this.leftPage,
    required this.leftInk,
    required this.rightPage,
    required this.picture,
  });

  final Color background;
  final Color leftPage;
  final Color leftInk;
  final Color rightPage;
  final Color picture;

  static const light = _Palette(
    background: Color(0xFFE9E6E1),
    leftPage: Color(0xFFFBF8F2),
    leftInk: Color(0xFF2B2118),
    rightPage: Color(0xFF2E2A26),
    picture: Color(0xFFE9E2D4),
  );

  static const dark = _Palette(
    background: Color(0xFF0B0B0B),
    leftPage: Color(0xFF1C1C1C),
    leftInk: Color(0xFFF3EBDD),
    rightPage: Color(0xFF2A2622),
    picture: Color(0xFF262626),
  );

  static _Palette of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }
}
