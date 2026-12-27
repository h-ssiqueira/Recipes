import 'package:material_ui/material_ui.dart';

import '../l10n/app_strings.dart';
import '../models/design_mode.dart';

/// The theme, design, and language controls shown in a top bar.
class TopBarActions extends StatelessWidget {
  const TopBarActions({
    super.key,
    required this.onThemeSelected,
    required this.onDesignSelected,
    required this.onLanguageSelected,
  });

  final ValueChanged<ThemeMode> onThemeSelected;
  final ValueChanged<DesignMode> onDesignSelected;
  final ValueChanged<Locale> onLanguageSelected;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: strings.themeTooltip,
          icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
          onPressed: () {
            onThemeSelected(dark ? ThemeMode.light : ThemeMode.dark);
          },
        ),
        PopupMenuButton<DesignMode>(
          tooltip: strings.designTooltip,
          icon: const Icon(Icons.design_services_rounded),
          onSelected: onDesignSelected,
          itemBuilder: (context) => [
            PopupMenuItem(
              value: DesignMode.cookbook,
              child: Text(strings.designCookbook),
            ),
            PopupMenuItem(
              value: DesignMode.random,
              child: Text(strings.designRandom),
            ),
            PopupMenuItem(
              value: DesignMode.spread,
              child: Text(strings.designSpread),
            ),
          ],
        ),
        PopupMenuButton<Locale>(
          tooltip: strings.languageMenu,
          icon: const Icon(Icons.language),
          onSelected: onLanguageSelected,
          itemBuilder: (context) => [
            PopupMenuItem(
              value: const Locale('en'),
              child: Text(strings.languageEnglish),
            ),
            PopupMenuItem(
              value: const Locale('pt'),
              child: Text(strings.languagePortuguese),
            ),
          ],
        ),
      ],
    );
  }
}
