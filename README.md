# Recipes

**English** · [Português (BR)](README.pt-BR.md)

![Flutter](https://img.shields.io/badge/flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![GitHub Pages](https://img.shields.io/badge/github%20pages-222222?style=for-the-badge&logo=githubpages&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/github%20actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)

## Description
A collection of dish recipes, published as a static Flutter web site.

**Status:** setup. The app shows a placeholder screen. Recipe pages are not built yet.

## Live site
https://h-ssiqueira.github.io/Recipes/

## Languages
The site is available in English and Portuguese (Brazil). Use the language icon in the top bar to switch. The site starts in your browser's language when it is supported, and in English otherwise.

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
lib/              App code
lib/l10n/         All user-facing text, in English and Portuguese
lib/pages/        One file per screen
test/             Widget tests
web/              Web entry page and manifest
```

## Development with Claude Code
See [CLAUDE.md](CLAUDE.md) for project rules and commands.
