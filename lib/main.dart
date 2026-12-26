import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'data/recipe_repository.dart';
import 'l10n/app_strings.dart';
import 'models/recipe.dart';
import 'pages/home_page.dart';
import 'pages/recipe_page.dart';

void main() {
  runApp(const RecipesApp());
}

class RecipesApp extends StatefulWidget {
  const RecipesApp({
    super.key,
    this.loadAsset,
    this.initialThemeMode = ThemeMode.system,
  });

  /// Reads a bundled file as text. Tests pass their own loader.
  final Future<String> Function(String key)? loadAsset;

  /// Starts in the device's setting unless told otherwise.
  final ThemeMode initialThemeMode;

  @override
  State<RecipesApp> createState() => _RecipesAppState();
}

class _RecipesAppState extends State<RecipesApp> {
  // Null means "follow the browser language", with English as the fallback.
  Locale? _locale;
  late ThemeMode _themeMode;
  late final Future<List<Recipe>> _recipes;

  @override
  void initState() {
    super.initState();
    _themeMode = widget.initialThemeMode;
    final loader = widget.loadAsset ?? _bundledAsset;
    _recipes = RecipeRepository(loadString: loader).loadAll();
  }

  static Future<String> _bundledAsset(String key) {
    return rootBundle.loadString(key);
  }

  void _selectLocale(Locale locale) => setState(() => _locale = locale);

  void _selectTheme(ThemeMode mode) => setState(() => _themeMode = mode);

  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    const recipePrefix = '/recipes/';
    final name = settings.name ?? '/';
    if (name.startsWith(recipePrefix)) {
      final id = name.substring(recipePrefix.length);
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => RecipePage(
          id: id,
          recipes: _recipes,
          onThemeSelected: _selectTheme,
        ),
      );
    }
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => HomePage(
        recipes: _recipes,
        onLanguageSelected: _selectLocale,
        onThemeSelected: _selectTheme,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (titleContext) {
        final code = Localizations.localeOf(titleContext).languageCode;
        return AppStrings.forLanguageCode(code).appTitle;
      },
      locale: _locale,
      supportedLocales: const [Locale('en'), Locale('pt')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: ThemeData(
        colorSchemeSeed: Colors.deepOrange,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.deepOrange,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      themeMode: _themeMode,
      onGenerateRoute: _onGenerateRoute,
    );
  }
}
