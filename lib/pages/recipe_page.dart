import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../designs/cookbook_recipe_design.dart';
import '../designs/spread_recipe_design.dart';
import '../l10n/app_strings.dart';
import '../models/design_mode.dart';
import '../models/recipe.dart';
import '../widgets/top_bar_actions.dart';

/// Shows one recipe, in the cookbook or the spread layout.
///
/// [design] is the mode chosen on the home page. With [DesignMode.random], the
/// layout is picked when the page opens. The design control in the top bar
/// switches the layout at once and is reported through [onDesignSelected].
class RecipePage extends StatefulWidget {
  const RecipePage({
    super.key,
    required this.id,
    required this.recipes,
    required this.design,
    required this.onLanguageSelected,
    required this.onThemeSelected,
    required this.onDesignSelected,
    this.random,
  });

  final String id;
  final Future<List<Recipe>> recipes;
  final DesignMode design;
  final ValueChanged<Locale> onLanguageSelected;
  final ValueChanged<ThemeMode> onThemeSelected;
  final ValueChanged<DesignMode> onDesignSelected;

  /// Source of the random choice. Tests pass a seeded one.
  final Random? random;

  @override
  State<RecipePage> createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
  late final Random _random;
  late bool _showSpread;

  @override
  void initState() {
    super.initState();
    _random = widget.random ?? Random();
    _showSpread = _spreadFor(widget.design);
  }

  bool _spreadFor(DesignMode mode) {
    return switch (mode) {
      DesignMode.cookbook => false,
      DesignMode.spread => true,
      DesignMode.random => _random.nextBool(),
    };
  }

  void _selectDesign(DesignMode mode) {
    setState(() => _showSpread = _spreadFor(mode));
    widget.onDesignSelected(mode);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return FutureBuilder<List<Recipe>>(
      future: widget.recipes,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _message(strings.loadError);
        }
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final all = snapshot.data ?? const <Recipe>[];
        final matches = all.where((recipe) => recipe.id == widget.id).toList();
        if (matches.isEmpty) {
          return _message(strings.recipeNotFound);
        }
        final recipe = matches.first;
        final languageCode = Localizations.localeOf(context).languageCode;
        return _designFor(recipe, recipe.localized(languageCode));
      },
    );
  }

  Widget _message(String message) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TopBarActions(
            onThemeSelected: widget.onThemeSelected,
            onDesignSelected: _selectDesign,
            onLanguageSelected: widget.onLanguageSelected,
          ),
        ],
      ),
      body: Center(child: Text(message)),
    );
  }

  Widget _designFor(Recipe recipe, RecipeText text) {
    if (_showSpread) {
      return SpreadRecipeDesign(
        recipe: recipe,
        text: text,
        onLanguageSelected: widget.onLanguageSelected,
        onThemeSelected: widget.onThemeSelected,
        onDesignSelected: _selectDesign,
      );
    }
    return CookbookRecipeDesign(
      recipe: recipe,
      text: text,
      onLanguageSelected: widget.onLanguageSelected,
      onThemeSelected: widget.onThemeSelected,
      onDesignSelected: _selectDesign,
    );
  }
}
