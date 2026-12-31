# Recipes

**English** · [Português (BR)](README.pt-BR.md)

![Flutter](https://img.shields.io/badge/flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![GitHub Pages](https://img.shields.io/badge/github%20pages-222222?style=for-the-badge&logo=githubpages&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/github%20actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)

## Description
A collection of dish recipes, published as a static Flutter web site.

Each recipe shows its servings, estimated time, difficulty, ingredients, and step-by-step preparation. A picture is optional.

**Status:** the recipe pages are in progress.

## Live site
https://h-ssiqueira.github.io/Recipes/

## Home page
The home page lists the recipes, grouped into savory and sweet.

* **Search:** type a name or an ingredient, in English or Portuguese. Accents are ignored, so "pao" finds "Pão".
* **Views:** show the recipes as a list, or as cards with a picture and the main facts. Use the two buttons above the recipes to switch.

## Languages
The site is available in English and Portuguese (Brazil). Use the language icon in the top bar, on the home page or on a recipe, to switch. The site starts in your browser's language when it is supported, and in English otherwise.

## Light and dark mode
The site follows your device's light or dark setting. Use the sun/moon icon in the top bar to switch. It is available on the home page and on each recipe. Both recipe layouts work in either mode.

## Recipe layouts
The top bar of the home page and of each recipe has a design icon that chooses how recipes are drawn:
* **Random** (default): each time a recipe opens, one of the two layouts is picked at random.
* **Cookbook:** a picture panel on top, the title and ingredients on a tinted sidebar, and numbered directions beside them.
* **Spread:** two facing pages, with the picture, title, and ingredients on the left and the steps on a darker page on the right.

Both layouts show the servings, the estimated time, and the difficulty. A recipe without a picture shows a placeholder. Changing the design on a recipe switches its layout at once, and the choice also applies to the next recipe you open.

### Recipe format
Each recipe is a JSON file in `assets/recipes/`:

| Field | Required | Value |
|---|---|---|
| `id` | yes | Lowercase with hyphens, same as the file name |
| `category` | yes | `savory` or `sweet` |
| `design` | yes | One of the design names in `lib/models/recipe.dart`. The app does not use it for display. |
| `servings` | yes | Number of portions |
| `estimatedMinutes` | yes | Estimated total time, in minutes |
| `difficulty` | yes | `easy`, `medium`, or `hard` |
| `image` | no | Picture path, such as `assets/recipes/brownie.jpg`, or `null` |
| `translations` | yes | `en` and `pt`, each with `name`, `ingredients`, and `steps` |

Ingredients are required. Steps should be written in both languages. A missing step list or a missing picture is reported as a warning, not an error.

### Adding a recipe
1. Copy an existing file from `assets/recipes/` to `<id>.json`. Use a lowercase id with hyphens.
2. Add the id to `assets/recipes/index.json`.
3. Fill in the fields in the table above.
4. Fill in `en` and `pt`. Keep the same number of ingredients and steps in both. Use `"steps": []` if the preparation is not written yet.
5. To add a picture, put the image in `assets/recipes/` and set `image` to its path. Keep it under 300 KB.

Run `flutter test` after adding a recipe. The tests check the files, the translations, and the servings and times. Warnings about missing steps or pictures appear in the output as `WARNING:` lines.

## Executing
Requirements: [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel).

Install dependencies and run in the browser:
```shell
flutter pub get
flutter run -d chrome
```

Validate and test:
```shell
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos
flutter test
```

Build for GitHub Pages:
```shell
flutter build web --release --base-href "/Recipes/"
```

## Deployment
* Pull requests into `master` run format, analyze, test, and build. They are not deployed.
* Pushes to `master` build and deploy to GitHub Pages.
* In the repository settings, Pages → Source must be set to **GitHub Actions**.

## Project structure
```
.claude/skills/   Claude Code skills for pages and the recipe format
.github/          CI and deployment workflow
assets/recipes/   Recipes as JSON, one file per recipe, plus index.json and pictures
lib/              App code
lib/designs/      The cookbook and spread layouts
lib/l10n/         All user-facing text, in English and Portuguese
lib/models/       Recipe data types and the design mode
lib/pages/        Home page and recipe page
lib/widgets/      Shared parts: top bar controls, servings row, picture
test/             Tests
web/              Web entry page, manifest, and favicon
```

## Development with Claude Code
See [CLAUDE.md](CLAUDE.md) for project rules, commands, and known issues.
