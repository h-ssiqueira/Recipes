# CLAUDE.md

Guidance for Claude Code when working in this repository.

## Project

Recipes is a Flutter web app with dish recipes, published as a static site on GitHub Pages. The site and the README are available in English and Brazilian Portuguese (pt-BR).

- Live site: https://h-ssiqueira.github.io/Recipes/ (not verified from this environment)
- Default branch: `master`
- Base href for release builds: `/Recipes/`

### Current state (branch `feature/home-search-and-views`, not yet merged)

- The nine recipes from `receitas.md` (originally on `feature/rascunho`) are JSON files in `assets/recipes/`. Each has `servings`, `estimatedMinutes`, `difficulty`, and `en` and `pt` texts. Only the traditional chocolate mousse has a picture (`assets/recipes/mousse-chocolate-tradicional.png`). The other eight have `image` set to `null`, so each one produces a warning. Two recipes (Baked Eggs and Chocolate Mousse (simple)) have no steps, which also produces a warning.
- The home page has a search field above the recipes. It matches the name and the ingredients of every recipe, in both languages, and ignores accents. A message is shown when nothing matches.
- The home page can show the recipes as a list (default) or as cards with a picture, name, and facts. The choice is kept while the app is open.
- The top bar of the home page and of every recipe page has the same three controls: theme toggle, design selector (`cookbook`, `random`, or `spread`; default `random`), and language menu. They are built by `TopBarActions`.
- Recipe page: draws the recipe in the cookbook or spread layout. Changing the design in the top bar switches the layout at once. With `random`, a layout is picked each time the design is selected, and it stays until the design changes or the page closes. The design chosen is also used for the next recipe opened.
- Changing the language on a recipe page updates the whole app and keeps the current layout.
- Both layouts work in light and dark mode, and show the picture (or a placeholder), servings, estimated time, difficulty, ingredients, and steps.
- The nine earlier designs are no longer in `lib/designs/`. Only the cookbook and spread layouts remain.
- The tests have not been run in this environment. CI has not been confirmed on this branch.

### Known issues

- Formatting: `dart format --set-exit-if-changed` has not been run on the code in this branch. Run `dart format .` before opening a PR.
- The `design` field is parsed but not used for display. The test "each recipe is drawn in a different design" still checks it.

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
- `lib/models/design_mode.dart`: the `DesignMode` enum (`cookbook`, `spread`, `random`).
- `lib/models/recipe.dart`: recipe types, and the `RecipeDesign`, `RecipeCategory`, and `RecipeDifficulty` enums.
- `lib/data/recipe_repository.dart`: reads the recipe index (a JSON list of ids) and each `<id>.json` from `assets/recipes/`.
- `assets/recipes/`: `index.json` lists the recipe ids in display order. Each recipe is `<id>.json`. Pictures go in the same folder.
- `lib/l10n/app_strings.dart`: every user-facing text, with an `en` and a `pt` value.
- `lib/pages/home_page.dart`: the recipe list, with the search field, the list or cards choice (`HomeView`), and the category groups.
- `lib/pages/recipe_page.dart`: finds one recipe and draws it in the layout chosen by `DesignMode`, and handles the design selection.
- `lib/designs/`: `cookbook_recipe_design.dart` and `spread_recipe_design.dart`. Each takes a `Recipe`, its `RecipeText`, and the callbacks for language, theme, and design.
- `lib/widgets/`: shared parts. `top_bar_actions.dart` holds the theme, design, and language controls. `recipe_meta_row.dart` shows servings, time, and difficulty. `recipe_picture.dart` shows the picture or a placeholder.
- `test/`:
  - `recipe_test.dart` checks the recipe files and prints `WARNING:` lines.
  - `home_page_test.dart` covers the search, the list and cards views, the empty and error messages. It uses three small test recipes, not the real files.
  - `widget_test.dart` covers the app flows with the real recipe files: language, theme, opening a recipe, a missing recipe, the layouts, and the controls.
  - `app_strings_test.dart` checks the category and difficulty labels in both languages.
- `web/`: `index.html` (keeps the `$FLUTTER_BASE_HREF` placeholder, so do not hardcode the base href there), `manifest.json`, and `favicon.svg`.
- `analysis_options.yaml`: `flutter_lints`. Excludes `build/**` and `web/**` from analysis.
- `README.md` (English) and `README.pt-BR.md` (Portuguese).
- `.github/workflows/deploy.yml`: CI for pull requests, and deployment from `master`.
- `.claude/skills/recipes-flutter-pages/`: steps for creating, validating, and testing pages.
- `.claude/skills/recipe-format/`: the format for each recipe.

## Rules

- Import Material widgets from `package:material_ui/material_ui.dart`, never from `package:flutter/material.dart`. Since Flutter 3.47 the latter is deprecated, and `flutter analyze --fatal-infos` fails on it. Use `GlobalMaterialLocalizations.delegates` for localization. Do not import `flutter_localizations` alongside it.
- Every user-facing text must exist in both languages. Add it to `AppStrings` with an English and a Portuguese value. Do not hardcode text in widgets.
- The theme, design, and language menus live only in `TopBarActions`. Do not copy them into a page or a layout.
- The search must keep matching names and ingredients in both languages, and must keep ignoring accents. `home_page_test.dart` checks this.
- Every behaviour added to the app needs a test. Put home page behaviour in `home_page_test.dart` and app flows in `widget_test.dart`.
- Every recipe must have `servings`, `estimatedMinutes`, `difficulty` (`easy`, `medium`, or `hard`), and `en` and `pt` texts with at least one ingredient each. The tests check this. Missing steps or a missing picture are warnings, not errors.
- Every recipe must have the same number of ingredients and steps in `en` and `pt`. The tests check this.
- Never invent ingredients, steps, servings, times, or difficulty. Ask the user. If the user accepts an estimate, say so in the reply.
- Recipe pages draw the layout chosen by `DesignMode`. Both layouts must work in light and dark mode, and must keep their layout when the theme or language changes.
- The `design` field is not used for display. Do not treat it as a display choice. Ask the user before removing it or the test that checks it.
- Every README change must be made in both `README.md` and `README.pt-BR.md`. Use natural Brazilian Portuguese, not European Portuguese.
- Do not copy photos or text from reference images into the repository. Layouts are original work.
- The site is static. Do not add a backend or server code, and do not put secrets or API keys in client code.
- Use Flutter's default hash URLs. Recipe routes look like `/#/recipes/<id>`. Do not switch to path URLs (`usePathUrlStrategy`) unless deep-link 404s are handled.
- Ask before adding a package or a routing library.
- Do not commit `build/` or `.dart_tool/`.
- Do not silence lints (`// ignore` comments or disabled rules) without asking. The only analyzer setting is the exclusion of `build/` and `web/`.
- Work on a feature branch and open a PR into `master`. Deployment only happens from `master`.
- The base href `/Recipes/` appears in the workflow and in this file. If the repository is renamed, update both.
- Write code and code comments in English.

## Documentation

- Update both README files when commands, deployment, recipes, layouts, controls, search, or project structure change.
- Keep this file short. Put long procedures in the skills.
- Keep "Current state" and "Known issues" true for the branch being worked on. Remove an item once it is fixed.
