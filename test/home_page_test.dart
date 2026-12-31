import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipes/l10n/app_strings.dart';
import 'package:recipes/main.dart';

import 'screen_helpers.dart';

/// Three small recipes, so the search and the views are tested with known
/// names and ingredients, not with the real recipe files.
final Map<String, String> _files = {
  'assets/recipes/index.json': jsonEncode([
    'pao-de-queijo',
    'bolo-de-cenoura',
    'brownie',
  ]),
  'assets/recipes/pao-de-queijo.json': _recipe(
    id: 'pao-de-queijo',
    category: 'savory',
    enName: 'Cheese Bread',
    ptName: 'Pão de queijo',
    enIngredients: ['Tapioca flour', 'Grated cheese'],
    ptIngredients: ['Polvilho doce', 'Queijo ralado'],
  ),
  'assets/recipes/bolo-de-cenoura.json': _recipe(
    id: 'bolo-de-cenoura',
    category: 'sweet',
    enName: 'Carrot Cake',
    ptName: 'Bolo de cenoura',
    enIngredients: ['Carrot', 'Sugar', 'Eggs'],
    ptIngredients: ['Cenoura', 'Açúcar', 'Ovos'],
  ),
  'assets/recipes/brownie.json': _recipe(
    id: 'brownie',
    category: 'sweet',
    enName: 'Apple Brownie',
    ptName: 'Brownie de maçã',
    enIngredients: ['Apples', 'Chocolate', 'Flour'],
    ptIngredients: ['Maçãs', 'Chocolate', 'Farinha'],
  ),
};

String _recipe({
  required String id,
  required String category,
  required String enName,
  required String ptName,
  required List<String> enIngredients,
  required List<String> ptIngredients,
}) {
  return jsonEncode({
    'id': id,
    'category': category,
    'design': 'editorial',
    'servings': 2,
    'estimatedMinutes': 20,
    'difficulty': 'easy',
    'image': null,
    'translations': {
      'en': {
        'name': enName,
        'ingredients': enIngredients,
        'steps': ['Mix everything.'],
      },
      'pt': {
        'name': ptName,
        'ingredients': ptIngredients,
        'steps': ['Misture tudo.'],
      },
    },
  });
}

Future<String> _loadFixture(String key) async {
  final text = _files[key];
  if (text == null) {
    throw ArgumentError('No test file for $key');
  }
  return text;
}

Future<String> _loadEmptyIndex(String key) async => '[]';

Future<String> _loadNothing(String key) async {
  throw StateError('The files are not available');
}

Future<void> _pumpHome(
  WidgetTester tester, {
  Future<String> Function(String key) loader = _loadFixture,
}) async {
  useTallScreen(tester);
  await tester.pumpWidget(RecipesApp(loadAsset: loader));
  await tester.pumpAndSettle();
}

Future<void> _search(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  await tester.pumpAndSettle();
}

Future<void> _showCards(WidgetTester tester) async {
  await tester.tap(find.text(AppStrings.en.viewCards));
  await tester.pumpAndSettle();
}

void main() {
  group('search', () {
    testWidgets('shows every recipe while the search is empty', (tester) async {
      await _pumpHome(tester);

      expect(find.text('Cheese Bread'), findsOneWidget);
      expect(find.text('Carrot Cake'), findsOneWidget);
      expect(find.text('Apple Brownie'), findsOneWidget);
    });

    testWidgets('filters by the English name as you type', (tester) async {
      await _pumpHome(tester);

      await _search(tester, 'carrot');

      expect(find.text('Carrot Cake'), findsOneWidget);
      expect(find.text('Cheese Bread'), findsNothing);
      expect(find.text('Apple Brownie'), findsNothing);
    });

    testWidgets('finds a Portuguese name without its accents', (tester) async {
      await _pumpHome(tester);

      await _search(tester, 'pao de queijo');

      expect(find.text('Cheese Bread'), findsOneWidget);
      expect(find.text('Carrot Cake'), findsNothing);
    });

    testWidgets('finds ingredients in either language', (tester) async {
      await _pumpHome(tester);

      await _search(tester, 'tapioca');
      expect(find.text('Cheese Bread'), findsOneWidget);
      expect(find.text('Carrot Cake'), findsNothing);

      await _search(tester, 'acucar');
      expect(find.text('Carrot Cake'), findsOneWidget);
      expect(find.text('Cheese Bread'), findsNothing);
    });

    testWidgets('ignores case and spaces around the text', (tester) async {
      await _pumpHome(tester);

      await _search(tester, '   CHOCOLATE  ');

      expect(find.text('Apple Brownie'), findsOneWidget);
      expect(find.text('Carrot Cake'), findsNothing);
    });

    testWidgets('shows everything again when the search is cleared', (
      tester,
    ) async {
      await _pumpHome(tester);
      await _search(tester, 'brownie');
      expect(find.text('Carrot Cake'), findsNothing);

      await _search(tester, '');

      expect(find.text('Cheese Bread'), findsOneWidget);
      expect(find.text('Carrot Cake'), findsOneWidget);
      expect(find.text('Apple Brownie'), findsOneWidget);
    });

    testWidgets('shows a category heading only when it has a match', (
      tester,
    ) async {
      await _pumpHome(tester);

      await _search(tester, 'brownie');

      expect(find.text(AppStrings.en.savory), findsNothing);
      expect(find.text(AppStrings.en.sweet), findsOneWidget);
    });

    testWidgets('shows a message when nothing matches', (tester) async {
      await _pumpHome(tester);

      await _search(tester, 'zzzz');

      expect(find.text(AppStrings.en.noResults), findsOneWidget);
      expect(find.text(AppStrings.en.savory), findsNothing);
      expect(find.text(AppStrings.en.sweet), findsNothing);
    });

    testWidgets('filters the cards too', (tester) async {
      await _pumpHome(tester);
      await _showCards(tester);

      await _search(tester, 'carrot');

      expect(find.text('Carrot Cake'), findsOneWidget);
      expect(find.text('Cheese Bread'), findsNothing);
    });
  });

  group('views', () {
    testWidgets('shows the list by default', (tester) async {
      await _pumpHome(tester);

      expect(find.byType(SliverList), findsWidgets);
      expect(find.byType(SliverGrid), findsNothing);
    });

    testWidgets('switches to cards and back to the list', (tester) async {
      await _pumpHome(tester);

      await _showCards(tester);
      expect(find.byType(SliverGrid), findsWidgets);
      expect(find.byType(SliverList), findsNothing);
      expect(find.text('Carrot Cake'), findsOneWidget);

      await tester.tap(find.text(AppStrings.en.viewList));
      await tester.pumpAndSettle();
      expect(find.byType(SliverList), findsWidgets);
      expect(find.byType(SliverGrid), findsNothing);
    });

    testWidgets('opens a recipe from its card', (tester) async {
      await _pumpHome(tester);
      await _showCards(tester);

      await tester.tap(find.text('Carrot Cake'));
      await tester.pumpAndSettle();

      expect(
        find.text(AppStrings.en.ingredients.toUpperCase()),
        findsOneWidget,
      );
    });
  });

  group('loading', () {
    testWidgets('shows a message when there are no recipes', (tester) async {
      await _pumpHome(tester, loader: _loadEmptyIndex);

      expect(find.text(AppStrings.en.noRecipes), findsOneWidget);
    });

    testWidgets('shows a message when the recipes cannot be loaded', (
      tester,
    ) async {
      await _pumpHome(tester, loader: _loadNothing);

      expect(find.text(AppStrings.en.loadError), findsOneWidget);
    });
  });
}
