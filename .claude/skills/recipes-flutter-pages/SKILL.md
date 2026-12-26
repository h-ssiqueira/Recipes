---
name: recipes-flutter-pages
description: Create, validate, and test the Flutter web pages of the Recipes site published to GitHub Pages. Use when adding or changing a recipe page or screen, when running checks before a commit, when building or testing the web release, or when a Pages deploy fails or shows a blank page.
---

# Recipes Flutter Pages

A Flutter web app with dish recipes, published as a static site in English and Brazilian Portuguese (pt-BR).

- Live URL: https://h-ssiqueira.github.io/Recipes/
- Deploys run from `master` through `.github/workflows/deploy.yml`.
- Pages source must be set to **GitHub Actions** (Settings → Pages → Source).

## Ground rules

- The site is static. There is no server, and no secrets in client code.
- Every user-facing text exists in English and Portuguese. Keep it in `lib/l10n/app_strings.dart`, never inside widgets.
- Keep Flutter's default hash URLs (`/Recipes/#/recipe`). Do not call `usePathUrlStrategy()` unless the deep-link 404 problem has been handled.
- The release base href is `/Recipes/`. If the repo is renamed, update the workflow and this file together.
- Never commit `build/` or `.dart_tool/`. `.gitignore` already excludes them.
- The recipe data format is not decided yet. Ask the user before choosing how recipes are stored (Dart code, JSON assets, Markdown), and before adding any package.

## Create a page

1. Confirm you are not on `master` (`git branch --show-current`).
2. Run `flutter pub get`.
3. Put each screen in `lib/pages/<name>_page.dart`, with one public widget per file. Keep `lib/main.dart` as the entry point.
4. Add every new text to `AppStrings` with both an `en` and a `pt` value. Write Portuguese in Brazilian Portuguese.
5. Ask before adding a routing package. Any routing must work with hash URLs.
6. Give every new page a widget test in `test/`.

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

- Each page needs at least one widget test that pumps it and checks its key text.
- Test the page in both languages when it shows text. Switch with the language menu, or pump `RecipesApp` with a `Locale`.
- When navigation exists, test moving between pages.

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

Open http://localhost:8080/Recipes/ and confirm that the page renders and the browser console shows no errors. The first load downloads several MB, so wait a few seconds before judging. Check the page in both languages.

## Pull request and deploy

1. Commit on a feature branch and push it.
2. Open a PR into `master`. CI runs format, analyze, test, build, and the base href check. PRs are never deployed.
3. Merge into `master`. CI builds again and deploys to Pages.
4. If the site does not update, check the Actions tab first.

## Troubleshooting

| Symptom | Likely cause | Fix |
|---|---|---|
| Blank page, assets return 404 | Base href does not match the URL path | Rebuild with `--base-href "/Recipes/"` |
| Reloading a sub-URL returns 404 | Path URL strategy is in use | Switch back to hash URLs |
| CI fails at format check | Code is not formatted | Run `dart format .` and commit |
| CI fails at analyze | Lint issues | Fix the code. Do not silence lints |
| Text appears in only one language | A string was added to one language only, or hardcoded | Add it to `AppStrings` with both values |
| Deploy job skipped | Branch is not `master`, or the run is a PR | Deploys only run from `master` |
| Deploy step fails with a Pages error | Pages source is not GitHub Actions | Settings → Pages → Source → GitHub Actions |

## Checklist before opening a PR

- [ ] Format and analyze pass
- [ ] Tests pass
- [ ] Base href check passes
- [ ] Every new page has a test
- [ ] Every new user-facing text has an English and a Portuguese value
- [ ] README changes are made in both `README.md` and `README.pt-BR.md`
- [ ] No secrets or API keys in code or assets
- [ ] No files over 50 MB (GitHub warns above that size and blocks above 100 MB)
- [ ] No build output committed
