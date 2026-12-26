# Recipes

**English** · [Português (BR)](README.pt-BR.md)

![Flutter](https://img.shields.io/badge/flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![GitHub Pages](https://img.shields.io/badge/github%20pages-222222?style=for-the-badge&logo=githubpages&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/github%20actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)

## Description
A collection of dish recipes, published as a static Flutter web site.

**Status:** the recipe pages are in progress. Each recipe is drawn in its own design, so the designs can be compared and the best one kept later.

## Live site
https://h-ssiqueira.github.io/Recipes/

## Languages
The site is available in English and Portuguese (Brazil). Use the language icon in the top bar to switch. The site starts in your browser's language when it is supported, and in English otherwise.

## Recipes and designs
Each recipe has its own page design.

| Recipe | Category | Design |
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

### Adding a recipe
1. Copy an existing file from `assets/recipes/` to `<id>.json`. Use a lowercase id with hyphens.
2. Add the id to `assets/recipes/index.json`.
3. Set `category` (`savory` or `sweet`) and `design` (`editorial`, `cards`, `night`, `receipt`, `magazine`, `minimal`, `chalkboard`, `bento`, or `neo`). Each recipe needs a design that no other recipe uses.
4. Fill in `en` and `pt`. Keep the same number of ingredients and steps in both. Use `"steps": []` if the preparation is not written yet.

Run `flutter test` after adding a recipe. The tests check the files, the translations, and the designs.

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
.claude/skills/   Claude Code skill for creating and testing pages
.github/          CI and deployment workflow
assets/recipes/   Recipes as JSON, one file per recipe, plus index.json
lib/              App code
lib/designs/      The nine recipe page designs
lib/l10n/         All user-facing text, in English and Portuguese
lib/models/       Recipe data types
lib/pages/        One file per screen
test/             Tests
web/              Web entry page and manifest
```

## Development with Claude Code
See [CLAUDE.md](CLAUDE.md) for project rules and commands.
