import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onLanguageSelected});

  final ValueChanged<Locale> onLanguageSelected;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.forLanguageCode(
      Localizations.localeOf(context).languageCode,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.appTitle),
        actions: [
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
      ),
      body: Center(child: Text(strings.setupComplete)),
    );
  }
}
