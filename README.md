# Recipes

**English** · [Português (BR)](README.pt-BR.md)

![Flutter](https://img.shields.io/badge/flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![GitHub Pages](https://img.shields.io/badge/github%20pages-222222?style=for-the-badge&logo=githubpages&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/github%20actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)

## Description
A collection of dish recipes, published as a static Flutter web site.

**Status:** the recipe pages are in progress. Each visit to a recipe draws it in one of two cookbook layouts, chosen at random.

## Live site
https://h-ssiqueira.github.io/Recipes/

## Languages
The site is available in English and Portuguese (Brazil). Use the language icon in the top bar to switch. The site starts in your browser's language when it is supported, and in English otherwise.

## Light and dark mode
The site follows your device's light or dark setting. Use the sun/moon icon in the top bar to switch. Both recipe layouts work in either mode.

## Recipe layouts
Each time a recipe opens, it is drawn in one of two layouts, chosen at random:
* **Cookbook:** a picture panel on top, the title and ingredients on a tinted sidebar, and numbered directions beside them.
* **Spread:** two facing pages, with the picture, title, and ingredients on the left and the steps on a darker page on the right.

Both layouts show the servings, the estimated time, and the difficulty. A recipe without a picture shows a placeholder.

The nine designs from earlier are still in `lib/designs/`. To draw each recipe in its own design (the `design` field in its JSON file), set `randomLayouts` to `false` in `lib/pages/recipe_page.dart`. Those designs do not show the servings, time, and difficulty yet.

| Recipe | Category | Design (JSON) |
|---|---|---|
| Baked Eggs | Savory | editorial |
| Baked Omelette | Savory | cards |
| Calabresa Baked Sandwich | Savory | night |
| Pizza Calzone | Savory | receipt |
| Flourless Chicken Pizza | Savory | magazine |
| Apple Brownie | Sweet | minimal |
| Chocolate Mousse (simple) | Sweet | chalkboard |
| Chocolate Mousse (traditional) | Sweet | bento |
| Spoon Cake (Bolo de Colher) | Sweet | neo |

### Recipe format
Each recipe is a JSON file in `assets/recipes/`:

| Field | Required | Value |
|---|---|---|
| `id` | yes | Lowercase with hyphens, same as the file name |
| `category` | yes | `savory` or `sweet` |
| `design` | yes | One of the nine design names |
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

Run `flutter test` after adding a recipe. The tests check the files, the translations, and the layouts. Warnings about missing steps or pictures appear in the output as `WARNING:` lines.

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
.claude/skills/   Claude Code skills for pages and recipe format
.github/          CI and deployment workflow
assets/recipes/   Recipes as JSON, one file per recipe, plus index.json and pictures
lib/              App code
lib/designs/      The cookbook and spread layouts, and the nine earlier designs
lib/l10n/         All user-facing text, in English and Portuguese
lib/models/       Recipe data types
lib/pages/        One file per screen
lib/widgets/      Shared parts of the recipe pages (servings row, picture)
test/             Tests
web/              Web entry page and manifest
```

## Development with Claude Code
See [CLAUDE.md](CLAUDE.md) for project rules and commands.
