import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'data/recipe_repository.dart';
import 'l10n/app_strings.dart';
import 'models/recipe.dart';
import 'pages/home_page.dart';
import 'pages/recipe_page.dart';

void main() {
  runApp(const RecipesApp());
}

class RecipesApp extends StatefulWidget {
  const RecipesApp({super.key, this.loadAsset});

  /// Reads a bundled file as text. Tests pass their own loader.
  final Future<String> Function(String key)? loadAsset;

  @override
  State<RecipesApp> createState() => _RecipesAppState();
}

class _RecipesAppState extends State<RecipesApp> {
  // Null means "follow the browser language", with English as the fallback.
  Locale? _locale;
  late final Future<List<Recipe>> _recipes;

  @override
  void initState() {
    super.initState();
    final loader = widget.loadAsset ?? _bundledAsset;
    _recipes = RecipeRepository(loadString: loader).loadAll();
  }

  static Future<String> _bundledAsset(String key) {
    return rootBundle.loadString(key);
  }

  void _selectLocale(Locale locale) => setState(() => _locale = locale);

  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    const recipePrefix = '/recipes/';
    final name = settings.name ?? '/';
    if (name.startsWith(recipePrefix)) {
      final id = name.substring(recipePrefix.length);
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => RecipePage(id: id, recipes: _recipes),
      );
    }
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => HomePage(
        recipes: _recipes,
        onLanguageSelected: _selectLocale,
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
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        colorSchemeSeed: Colors.deepOrange,
        useMaterial3: true,
      ),
      onGenerateRoute: _onGenerateRoute,
    );
  }
}
