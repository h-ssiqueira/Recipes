# CLAUDE.md

Guidance for Claude Code when working in this repository.

## Project

Recipes is a Flutter web app with dish recipes, published as a static site on GitHub Pages.

- Live site: https://h-ssiqueira.github.io/Recipes/
- Default branch: `master`
- Base href for release builds: `/Recipes/`
- Current state: setup only. `lib/main.dart` shows a placeholder screen. Recipe content and pages come next.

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

- `lib/main.dart`: app entry point. Keep it small.
- `lib/pages/`: one file per screen, named `<name>_page.dart`.
- `test/`: widget tests. Every page needs at least one.
- `web/`: `index.html` and `manifest.json`. `index.html` keeps the `$FLUTTER_BASE_HREF` placeholder, so do not hardcode the base href there.
- `.github/workflows/deploy.yml`: CI for pull requests, and deployment from `master`.
- `.claude/skills/recipes-flutter-pages/`: step-by-step skill for creating, validating, and testing pages. Use it for any page work.

## Rules

- The site is static. Do not add a backend or server code, and do not put secrets or API keys in client code.
- Use Flutter's default hash URLs. Do not switch to path URLs (`usePathUrlStrategy`) unless deep-link 404s are handled.
- Ask before adding a package, a routing library, or a recipe data format. The recipe data format is not decided yet.
- Do not commit `build/` or `.dart_tool/`.
- Do not silence lints (`// ignore` comments or disabled rules) without asking.
- Work on a feature branch and open a PR into `master`. Deployment only happens from `master`.
- The base href `/Recipes/` appears in the workflow and in this file. If the repository is renamed, update both.
- Write code, comments, and docs in English.

## Documentation

- Update `README.md` when commands, deployment, or project structure change.
- Keep this file short. Put long procedures in the skill.
