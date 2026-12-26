---
name: recipe-format
description: Required format for each recipe and its page: servings, estimated time, difficulty, ingredients, step-by-step preparation, and an optional picture. Use when adding or editing a recipe JSON file, when a recipe page looks incomplete, or when checking recipe data before a commit.
---

# Recipe format

Each recipe is one JSON file in `assets/recipes/`, listed in `assets/recipes/index.json`. The recipe page shows the facts below. The tests in `test/recipe_test.dart` check them.

## Fields

| Field | Required | Type | Rule |
|---|---|---|---|
| `id` | yes | string | Lowercase with hyphens. Same as the file name. |
| `category` | yes | string | `savory` or `sweet` |
| `design` | yes | string | One of the nine design names. Used only when random layouts are off. |
| `servings` | yes | integer | 1 or more. Number of portions. |
| `estimatedMinutes` | yes | integer | 1 or more. Estimated total time, including waiting and baking. |
| `difficulty` | yes | string | `easy`, `medium`, or `hard` |
| `image` | no | string or null | Asset path, such as `assets/recipes/brownie.jpg`. `null` when there is no picture yet. |
| `translations.en`, `translations.pt` | yes | object | Each has `name`, `ingredients`, and `steps`. |

Each translation:
- `name` is not empty.
- `ingredients` has at least one item.
- `steps` lists the preparation in order.
- `en` and `pt` have the same number of ingredients and the same number of steps.

## Errors and warnings

**Errors** fail `flutter test` and CI:
- a required field is missing, or has the wrong type or an out-of-range value
- `difficulty` is not `easy`, `medium`, or `hard`
- a recipe has no ingredients
- `en` and `pt` have different numbers of ingredients or steps
- an id in `index.json` has no file

**Warnings** do not fail the build. The test prints them as `WARNING:` lines:
- no steps yet
- no picture yet, to be added in a future update

## Do not invent data

- Never invent ingredients, steps, servings, times, or difficulty. Ask the user for any missing value.
- If the user accepts an estimate for servings, time, or difficulty, say in the reply that the value is an estimate to confirm.
- Never write missing steps yourself. Leave `steps` empty and report the warning.

## Pictures

1. Put the file in `assets/recipes/`, named `<id>.jpg`, `.png`, or `.webp`. The flat folder is bundled automatically.
2. Keep the file under 300 KB, with a landscape crop.
3. Set `image` to its path, for example `"assets/recipes/brownie.jpg"`.

Both layouts show the picture when it is set, and a placeholder otherwise.

## Page layout

Both recipe layouts show the picture (or placeholder), the name, servings, estimated time, difficulty, ingredients, and steps. The servings, time, and difficulty come from `RecipeMetaRow`, and the picture from `RecipePicture`. Keep both in the layouts when editing them.

## Workflow

1. Work on a feature branch, not on `master`.
2. Edit the JSON, following the field table.
3. Run `dart format --output=none --set-exit-if-changed .`, `flutter analyze --fatal-infos`, and `flutter test`. Read the `WARNING:` lines.
4. Report every warning to the user, with the recipe id.
5. If the format changes, update both README files and `CLAUDE.md`.

## Checklist

- [ ] Required fields are present, with values in range
- [ ] `difficulty` is `easy`, `medium`, or `hard`
- [ ] Ingredients in `en` and `pt`, with the same count
- [ ] Steps in both languages, or a warning reported
- [ ] Picture set, or a warning reported
- [ ] Servings, time, and difficulty confirmed by the user, or marked as estimates
