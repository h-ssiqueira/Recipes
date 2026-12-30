import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/design_mode.dart';
import '../models/recipe.dart';
import '../widgets/recipe_meta_row.dart';
import '../widgets/recipe_picture.dart';
import '../widgets/top_bar_actions.dart';

/// How the recipes on the home page are shown.
enum HomeView { list, cards }

/// Lists the recipes, grouped by category, with a search bar and a choice of
/// list or cards view.
class HomePage extends StatefulWidget {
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
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _query = '';
  HomeView _view = HomeView.list;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final languageCode = Localizations.localeOf(context).languageCode;

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.appTitle),
        actions: [
          TopBarActions(
            onThemeSelected: widget.onThemeSelected,
            onDesignSelected: widget.onDesignSelected,
            onLanguageSelected: widget.onLanguageSelected,
          ),
        ],
      ),
      body: FutureBuilder<List<Recipe>>(
        future: widget.recipes,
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
          final shown = all.where(_matchesQuery).toList();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _searchField(strings),
              _viewChoice(strings),
              Expanded(
                child: shown.isEmpty
                    ? Center(child: Text(strings.noResults))
                    : CustomScrollView(
                        slivers: _sections(context, shown, languageCode),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _searchField(AppStrings strings) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: TextField(
        onChanged: (value) => setState(() => _query = value),
        decoration: InputDecoration(
          hintText: strings.searchHint,
          prefixIcon: const Icon(Icons.search),
          border: const OutlineInputBorder(),
          isDense: true,
        ),
      ),
    );
  }

  Widget _viewChoice(AppStrings strings) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Align(
        alignment: Alignment.centerRight,
        child: SegmentedButton<HomeView>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: HomeView.list,
              icon: const Icon(Icons.view_list),
              label: Text(strings.viewList),
            ),
            ButtonSegment(
              value: HomeView.cards,
              icon: const Icon(Icons.grid_view),
              label: Text(strings.viewCards),
            ),
          ],
          selected: {_view},
          onSelectionChanged: (selection) {
            setState(() => _view = selection.first);
          },
        ),
      ),
    );
  }

  /// True when the recipe matches the search text in its name or in any
  /// ingredient, in either language. An empty search matches everything.
  bool _matchesQuery(Recipe recipe) {
    final query = _fold(_query.trim());
    if (query.isEmpty) {
      return true;
    }
    for (final text in recipe.translations.values) {
      if (_fold(text.name).contains(query)) {
        return true;
      }
      for (final item in text.ingredients) {
        if (_fold(item).contains(query)) {
          return true;
        }
      }
    }
    return false;
  }

  /// Lowercases the text and removes accents, so "pao" finds "Pão".
  static String _fold(String value) {
    const accented = 'áàâãäéèêëíìîïóòôõöúùûüç';
    const plain = 'aaaaaeeeeiiiiooooouuuuc';
    var result = value.toLowerCase();
    for (var i = 0; i < accented.length; i++) {
      result = result.replaceAll(accented[i], plain[i]);
    }
    return result;
  }

  List<Widget> _sections(
    BuildContext context,
    List<Recipe> shown,
    String languageCode,
  ) {
    final strings = AppStrings.of(context);
    final slivers = <Widget>[];
    for (final category in RecipeCategory.values) {
      final group = shown.where((recipe) => recipe.category == category);
      final recipes = group.toList();
      if (recipes.isEmpty) {
        continue;
      }
      slivers.add(
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          sliver: SliverToBoxAdapter(
            child: Text(
              strings.categoryLabel(category),
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
      );
      slivers.add(
        _view == HomeView.list
            ? _listSliver(context, recipes, languageCode)
            : _cardsSliver(context, recipes, languageCode),
      );
    }
    return slivers;
  }

  Widget _listSliver(
    BuildContext context,
    List<Recipe> recipes,
    String languageCode,
  ) {
    final colors = Theme.of(context).colorScheme;
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverList(
        delegate: SliverChildListDelegate([
          for (final recipe in recipes)
            Card(
              child: ListTile(
                title: Text(recipe.localized(languageCode).name),
                subtitle: RecipeMetaRow(
                  recipe: recipe,
                  color: colors.onSurfaceVariant,
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _open(context, recipe),
              ),
            ),
        ]),
      ),
    );
  }

  Widget _cardsSliver(
    BuildContext context,
    List<Recipe> recipes,
    String languageCode,
  ) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 260,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.72,
        ),
        delegate: SliverChildListDelegate([
          for (final recipe in recipes)
            _RecipeCard(
              recipe: recipe,
              name: recipe.localized(languageCode).name,
              onTap: () => _open(context, recipe),
            ),
        ]),
      ),
    );
  }

  void _open(BuildContext context, Recipe recipe) {
    Navigator.of(context).pushNamed('/recipes/${recipe.id}');
  }
}

/// A recipe shown as a card: its picture, name, and facts.
class _RecipeCard extends StatelessWidget {
  const _RecipeCard({
    required this.recipe,
    required this.name,
    required this.onTap,
  });

  final Recipe recipe;
  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            RecipePicture(
              recipe: recipe,
              height: 120,
              placeholderColor: colors.secondaryContainer,
              iconColor: colors.onSecondaryContainer,
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  RecipeMetaRow(
                    recipe: recipe,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
