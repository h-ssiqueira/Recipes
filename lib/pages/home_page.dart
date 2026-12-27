import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/design_mode.dart';
import '../models/recipe.dart';
import '../widgets/top_bar_actions.dart';

/// Lists the recipes, grouped by category, with the top bar controls.
class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.recipes,
    required this.onLanguageSelected,
    required this.onThemeSelected,
    required this.onDesignSelected,
  });

  final Future<List<Recipe>> recipes;
  final ValueChanged<Locale> onLanguageSelected;
  final ValueChanged<ThemeMode> onThemeSelected;
  final ValueChanged<DesignMode> onDesignSelected;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.appTitle),
        actions: [
          TopBarActions(
            onThemeSelected: onThemeSelected,
            onDesignSelected: onDesignSelected,
            onLanguageSelected: onLanguageSelected,
          ),
        ],
      ),
      body: FutureBuilder<List<Recipe>>(
        future: recipes,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text(strings.loadError));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final all = snapshot.data ?? const <Recipe>[];
          if (all.isEmpty) {
            return Center(child: Text(strings.noRecipes));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _group(context, RecipeCategory.savory, all),
              _group(context, RecipeCategory.sweet, all),
            ],
          );
        },
      ),
    );
  }

  Widget _group(
    BuildContext context,
    RecipeCategory category,
    List<Recipe> all,
  ) {
    final strings = AppStrings.of(context);
    final languageCode = Localizations.localeOf(context).languageCode;
    final group = all.where((recipe) => recipe.category == category).toList();
    if (group.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
          child: Text(
            strings.categoryLabel(category),
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        for (final recipe in group)
          Card(
            child: ListTile(
              title: Text(recipe.localized(languageCode).name),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).pushNamed('/recipes/${recipe.id}');
              },
            ),
          ),
      ],
    );
  }
}
