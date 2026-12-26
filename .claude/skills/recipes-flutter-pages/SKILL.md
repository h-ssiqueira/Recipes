---
name: recipes-flutter-pages
description: Create, validate, and test the Flutter web pages of the Recipes site published to GitHub Pages. Use when adding or changing a recipe, a recipe layout or design, or a screen, when running checks before a commit, when building or testing the web release, or when a Pages deploy fails or shows a blank page.
---

# Recipes Flutter Pages

A Flutter web app with dish recipes, published as a static site in English and Brazilian Portuguese (pt-BR).

- Live URL: https://h-ssiqueira.github.io/Recipes/
- Deploys run from `master` through `.github/workflows/deploy.yml`.
- Pages source must be set to **GitHub Actions** (Settings → Pages → Source).

## Ground rules

- The site is static. There is no server, and no secrets in client code.
- Every user-facing text exists in English and Portuguese. Keep it in `lib/l10n/app_strings.dart`, never inside widgets.
- Recipes are JSON files in `assets/recipes/`, one per recipe, listed in `index.json`. Each recipe has `en` and `pt` texts with the same number of ingredients and steps. The format is described in the README.
- Recipe pages pick a layout at random once per visit: `CookbookRecipeDesign` or `SpreadRecipeDesign`. Both must work in light and dark mode. The nine earlier designs in `lib/designs/` are used only when `RecipePage.randomLayouts` is false.
- The test "each recipe is drawn in a different design" checks the `design` field in the JSON files. Keep it until the user chooses one design.
- Import Material from `package:material_ui/material_ui.dart`, not `package:flutter/material.dart`, which is deprecated.
- Do not invent, add, or remove recipe ingredients or steps. Ask the user first.
- Do not copy photos or text from reference images into the repository.
- Keep Flutter's default hash URLs (`/#/recipes/<id>`). Do not call `usePathUrlStrategy()` unless the deep-link 404 problem has been handled.
- The release base href is `/Recipes/`. If the repo is renamed, update the workflow and this file together.
- Never commit `build/` or `.dart_tool/`. `.gitignore` already excludes them.
- Ask before adding any package.

## Add a recipe

1. Confirm you are not on `master` (`git branch --show-current`).
2. Run `flutter pub get`.
3. Copy an existing file in `assets/recipes/` to `<id>.json`, then add the id to `index.json`.
4. Set `category` (`savory` or `sweet`) and a `design` (used only when random layouts are off).
5. Fill in `en` and `pt` with the same number of ingredients and steps.
6. Run `flutter test`. The recipe tests check the files, the translations, and the designs.

## Add a screen or a layout

1. Put each screen in `lib/pages/<name>_page.dart`, with one public widget per file. Keep `lib/main.dart` as the entry point.
2. Put each recipe layout in `lib/designs/<name>_recipe_design.dart`. It takes a `Recipe`, a `RecipeText`, and an `onThemeSelected` callback. Read the colors from `Theme.of(context).brightness`, and give it a light and a dark palette.
3. To add a layout to the random choice, update `RecipePage` (`lib/pages/recipe_page.dart`). To add a design to the JSON choice, also register it in `RecipeDesign` (`lib/models/recipe.dart`) and in the switch in the same file.
4. Add every new text to `AppStrings` with both an `en` and a `pt` value. Write Portuguese in Brazilian Portuguese.
5. Ask before adding a routing package. Any routing must work with hash URLs.
6. Give every new screen a widget test in `test/`. Test the layouts in light and dark mode.

## Validate (run before every commit)

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos
```

Both must exit with code 0. Fix the code. Do not add `// ignore` comments or disable lint rules without the user's approval.

## Test

```bash
flutter test
```

- Each screen needs at least one widget test that pumps it and checks its key text.
- Test screens in both languages when they show text. Switch with the language menu, or pump `RecipesApp` with a `Locale`.
- Test layouts in dark mode with `RecipesApp(initialThemeMode: ThemeMode.dark)`.
- Pick a layout deterministically with `RecipePage(random: Random(seed))`.
- The widget tests load recipes from the project folder through `RecipesApp(loadAsset: ...)`.

## Build and check the Pages artifact

```bash
flutter build web --release --base-href "/Recipes/"
grep -q '<base href="/Recipes/">' build/web/index.html && echo "base href OK"
! grep -q 'FLUTTER_BASE_HREF' build/web/index.html && echo "placeholder replaced"
```

To test the output under the same sub-path that production uses:

```bash
rm -rf /tmp/pages-test && mkdir -p /tmp/pages-test/Recipes
cp -r build/web/. /tmp/pages-test/Recipes/
python3 -m http.server 8080 --directory /tmp/pages-test
```

Open http://localhost:8080/Recipes/ and confirm that the list renders, a recipe opens in one of the two layouts, the theme toggle works, and the browser console shows no errors. The first load downloads several MB, so wait a few seconds before judging. Check both languages and both themes.

## Pull request and deploy

1. Commit on a feature branch and push it.
2. Open a PR into `master`. CI runs format, analyze, test, build, and the base href check. PRs are never deployed.
3. Merge into `master` with "Squash and merge", so each PR is one commit.
4. If the site does not update, check the Actions tab first.

## Troubleshooting

| Symptom | Likely cause | Fix |
|---|---|---|
| Blank page, assets return 404 | Base href does not match the URL path | Rebuild with `--base-href "/Recipes/"` |
| Recipe missing from the list | Id not in `index.json`, or the JSON is invalid | Fix the index and the JSON, then run `flutter test` |
| Recipe text in one language only | A text was added to one language only, or hardcoded | Add it to the JSON or `AppStrings` with both values |
| Layout breaks in dark mode | A color is hardcoded instead of read from the palette | Use the light and dark palette for that layout |
| Reloading a sub-URL returns 404 | Path URL strategy is in use | Switch back to hash URLs |
| CI fails at format check | Code is not formatted | Run `dart format .` and commit |
| CI fails at analyze with `deprecated_member_use` | `package:flutter/material.dart` was imported | Import `package:material_ui/material_ui.dart` instead |
| CI fails at analyze | Lint issues | Fix the code. Do not silence lints |
| Deploy job skipped | Branch is not `master`, or the run is a PR | Deploys only run from `master` |
| Deploy step fails with a Pages error | Pages source is not GitHub Actions | Settings → Pages → Source → GitHub Actions |

## Checklist before opening a PR

- [ ] Format and analyze pass
- [ ] Tests pass, including the recipe and layout tests
- [ ] Base href check passes
- [ ] Every new screen has a test
- [ ] Every new layout works in light and dark mode
- [ ] Every new user-facing text has an English and a Portuguese value
- [ ] Every new recipe has `en` and `pt` texts with matching counts
- [ ] README changes are made in both `README.md` and `README.pt-BR.md`
- [ ] No secrets or API keys in code or assets
- [ ] No files over 50 MB (GitHub warns above that size and blocks above 100 MB)
- [ ] No build output committed
