import 'package:flutter_test/flutter_test.dart';
import 'package:recipes/main.dart';

void main() {
  testWidgets('app shows the setup placeholder', (tester) async {
    await tester.pumpWidget(const RecipesApp());

    expect(find.text('Recipes: setup complete'), findsOneWidget);
  });
}
