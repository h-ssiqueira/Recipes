import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/design_mode.dart';
import '../models/recipe.dart';
import '../widgets/recipe_meta_row.dart';
import '../widgets/recipe_picture.dart';
import '../widgets/top_bar_actions.dart';

/// A cookbook page: a picture panel on top, the title and ingredients on a
/// tinted sidebar, and numbered directions beside them. Stacks when narrow.
class CookbookRecipeDesign extends StatelessWidget {
  const CookbookRecipeDesign({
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

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final palette = _Palette.of(context);

    return Scaffold(
      backgroundColor: palette.paper,
      appBar: AppBar(
        backgroundColor: palette.paper,
        foregroundColor: palette.ink,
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            RecipePicture(
              recipe: recipe,
              height: 200,
              placeholderColor: palette.picture,
              iconColor: palette.muted,
            ),
            LayoutBuilder(
              builder: (context, constraints) {
                final sidebar = _sidebar(palette, strings);
                final directions = _directions(palette, strings);
                if (constraints.maxWidth < 720) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [sidebar, directions],
                  );
                }
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(flex: 2, child: sidebar),
                      Expanded(flex: 3, child: directions),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _sidebar(_Palette palette, AppStrings strings) {
    return Container(
      color: palette.sidebar,
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text.name,
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 34,
              fontStyle: FontStyle.italic,
              height: 1.15,
              color: palette.ink,
            ),
          ),
          const SizedBox(height: 12),
          RecipeMetaRow(recipe: recipe, color: palette.ink),
          const SizedBox(height: 12),
          Divider(color: palette.ink),
          const SizedBox(height: 16),
          Text(
            strings.ingredients.toUpperCase(),
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 18,
              letterSpacing: 1.5,
              color: palette.ink,
            ),
          ),
          const SizedBox(height: 16),
          for (final item in text.ingredients)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                item,
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 17,
                  height: 1.4,
                  color: palette.ink,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _directions(_Palette palette, AppStrings strings) {
    return Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strings.steps.toUpperCase(),
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 22,
              letterSpacing: 1.5,
              color: palette.ink,
            ),
          ),
          const SizedBox(height: 20),
          if (text.steps.isEmpty)
            Text(
              strings.noSteps,
              style: TextStyle(
                fontFamily: 'serif',
                fontStyle: FontStyle.italic,
                color: palette.muted,
              ),
            ),
          for (var i = 0; i < text.steps.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 28,
                    child: Text(
                      '${i + 1}.',
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 17,
                        color: palette.ink,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      text.steps[i],
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 17,
                        height: 1.5,
                        color: palette.ink,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Colors for the cookbook layout, in light and dark mode.
class _Palette {
  const _Palette({
    required this.paper,
    required this.sidebar,
    required this.ink,
    required this.muted,
    required this.picture,
  });

  final Color paper;
  final Color sidebar;
  final Color ink;
  final Color muted;
  final Color picture;

  static const light = _Palette(
    paper: Color(0xFFFFFFFF),
    sidebar: Color(0xFFFFF1DE),
    ink: Color(0xFF2B2118),
    muted: Color(0xFF7A6A5C),
    picture: Color(0xFFE9E2D4),
  );

  static const dark = _Palette(
    paper: Color(0xFF121212),
    sidebar: Color(0xFF2B241C),
    ink: Color(0xFFF3EBDD),
    muted: Color(0xFFB8A894),
    picture: Color(0xFF262626),
  );

  static _Palette of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }
}
