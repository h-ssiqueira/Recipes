import 'package:material_ui/material_ui.dart';
import 'package:recipes/main.dart';

import '../l10n/app_strings.dart';
import '../models/recipe.dart';

/// Lists the recipes, grouped by category, with the theme and language menus.
class HomePage extends StatelessWidget {
  const HomePage(
      {super.key,
      required this.recipes,
      required this.onLanguageSelected,
      required this.onThemeSelected,
      required this.onDesignSelected});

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
          _themeButton(context, strings),
          _designButton(context, strings),
          _languageMenu(strings)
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

  Widget _designButton(BuildContext context, AppStrings strings) {
    return PopupMenuButton<DesignMode>(
      tooltip: strings.designTooltip,
      icon: const Icon(Icons.design_services_rounded),
      onSelected: onDesignSelected,
      itemBuilder: (context) => [
        PopupMenuItem(
          value: DesignMode.cookbook,
          child: Text(strings.designCookbook),
        ),
        PopupMenuItem(
          value: DesignMode.random,
          child: Text(strings.designRandom),
        ),
        PopupMenuItem(
          value: DesignMode.spread,
          child: Text(strings.designSpread),
        ),
      ],
    );
  }

  Widget _themeButton(BuildContext context, AppStrings strings) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return IconButton(
      tooltip: strings.themeTooltip,
      icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
      onPressed: () {
        onThemeSelected(dark ? ThemeMode.light : ThemeMode.dark);
      },
    );
  }

  Widget _languageMenu(AppStrings strings) {
    return PopupMenuButton<Locale>(
      tooltip: strings.languageMenu,
      icon: const Icon(Icons.language),
      onSelected: onLanguageSelected,
      itemBuilder: (context) => [
        PopupMenuItem(
          value: const Locale('en'),
          child: Text(strings.languageEnglish),
        ),
        PopupMenuItem(
          value: const Locale('pt'),
          child: Text(strings.languagePortuguese),
        ),
      ],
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
