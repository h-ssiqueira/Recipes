# CLAUDE.md

Guidance for Claude Code when working in this repository.

## Project

Recipes is a Flutter web app with dish recipes, published as a static site on GitHub Pages. The site and the README are available in English and Brazilian Portuguese (pt-BR).

- Live site: https://h-ssiqueira.github.io/Recipes/
- Default branch: `master`
- Base href for release builds: `/Recipes/`
- Current state: the nine recipes from `receitas.md` (on the `feature/rascunho` branch) are in `assets/recipes/` as JSON. Each recipe has servings, an estimated time, a difficulty, and optionally a picture. Each visit to a recipe draws it in one of two cookbook layouts (cookbook or spread), chosen at random. Both work in light and dark mode. The nine earlier designs are kept in `lib/designs/` and are used only when `RecipePage.randomLayouts` is false.

## Commands

Run these from the repository root.

| Task | Command |
|---|---|
| Install dependencies | `flutter pub get` |
| Run in the browser | `flutter run -d chrome` |
| Check formatting | `dart format --output=none --set-exit-if-changed .` |
| Analyze | `flutter analyze --fatal-infos` |
| Test | `flutter test` |
| Build for Pages | `flutter build web --release --base-href "/Recipes/"` |

Before reporting a change as done, run format, analyze, and test. If Flutter is not installed in this environment, say so and rely on CI. Never report a check as passing if it did not run.

## Structure

- `lib/main.dart`: app entry point, with localization, light and dark themes, and routes. Keep it small.
- `lib/models/recipe.dart`: recipe types, and the `RecipeDesign`, `RecipeCategory`, and `RecipeDifficulty` enums.
- `lib/data/recipe_repository.dart`: reads the recipe JSON from `assets/recipes/`.
- `assets/recipes/`: `index.json` lists the recipe ids in display order. Each recipe is `<id>.json`. Pictures go in the same folder.
- `lib/l10n/app_strings.dart`: every user-facing text, with an `en` and a `pt` value.
- `lib/pages/`: screens. `home_page.dart` lists the recipes. `recipe_page.dart` finds one recipe and picks its layout.
- `lib/designs/`: `cookbook_recipe_design.dart` and `spread_recipe_design.dart` are the two layouts used by default. The other nine files are the earlier designs. Each takes a `Recipe`, its `RecipeText`, and an `onThemeSelected` callback.
- `lib/widgets/`: shared parts of the recipe pages. `recipe_meta_row.dart` shows servings, time, and difficulty. `recipe_picture.dart` shows the picture or a placeholder.
- `test/`: tests. `recipe_test.dart` checks the recipe files and prints warnings. `widget_test.dart` covers the screens. Every page needs at least one widget test.
- `web/`: `index.html` and `manifest.json`. `index.html` keeps the `$FLUTTER_BASE_HREF` placeholder, so do not hardcode the base href there.
- `README.md` (English) and `README.pt-BR.md` (Portuguese): the project README in both languages.
- `.github/workflows/deploy.yml`: CI for pull requests, and deployment from `master`.
- `.claude/skills/recipes-flutter-pages/`: step-by-step skill for creating, validating, and testing pages. Use it for any page work.
- `.claude/skills/recipe-format/`: the required format for each recipe. Use it for any recipe data work.

## Rules

- Import Material widgets from `package:material_ui/material_ui.dart`, never from `package:flutter/material.dart`. Since Flutter 3.47 the latter is deprecated, and `flutter analyze --fatal-infos` fails on it. Use `GlobalMaterialLocalizations.delegates` for localization. Do not import `flutter_localizations` alongside it.
- Every user-facing text must exist in both languages. Add it to `AppStrings` with an English and a Portuguese value. Do not hardcode text in widgets.
- Every recipe must have `servings`, `estimatedMinutes`, `difficulty` (`easy`, `medium`, or `hard`), and `en` and `pt` texts with at least one ingredient each. The tests check this. Missing steps or a missing picture are warnings, not errors.
- Every recipe must have `en` and `pt` texts with the same number of ingredients and steps. The tests check this.
- Never invent ingredients, steps, servings, times, or difficulty. Ask the user. If the user accepts an estimate, say so in the reply.
- Recipe pages choose a layout at random once per visit. Both layouts must work in light and dark mode, and must not change when the theme or language changes during a visit.
- The test "each recipe is drawn in a different design" checks the `design` field in the JSON files. Change or remove it only after the user has chosen one design.
- Every README change must be made in both `README.md` and `README.pt-BR.md`. Use natural Brazilian Portuguese, not European Portuguese.
- Do not copy photos or text from reference images into the repository. Layouts are original work.
- The site is static. Do not add a backend or server code, and do not put secrets or API keys in client code.
- Use Flutter's default hash URLs. Recipe routes look like `/#/recipes/<id>`. Do not switch to path URLs (`usePathUrlStrategy`) unless deep-link 404s are handled.
- Ask before adding a package or a routing library.
- Do not commit `build/` or `.dart_tool/`.
- Do not silence lints (`// ignore` comments or disabled rules) without asking.
- Work on a feature branch and open a PR into `master`. Deployment only happens from `master`.
- The base href `/Recipes/` appears in the workflow and in this file. If the repository is renamed, update both.
- Write code and code comments in English.

## Documentation

- Update both README files when commands, deployment, recipes, layouts, or project structure change.
- Keep this file short. Put long procedures in the skills.
