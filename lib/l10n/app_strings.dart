/// Every user-facing text in the app, in each supported language.
///
/// Add a field here and give it a value in both [en] and [pt]. The compiler
/// rejects a language that is missing a value, so the two stay in sync.
class AppStrings {
  const AppStrings({
    required this.appTitle,
    required this.setupComplete,
    required this.languageMenu,
    required this.languageEnglish,
    required this.languagePortuguese,
  });

  final String appTitle;
  final String setupComplete;
  final String languageMenu;
  final String languageEnglish;
  final String languagePortuguese;

  static const en = AppStrings(
    appTitle: 'Recipes',
    setupComplete: 'Setup complete',
    languageMenu: 'Language',
    languageEnglish: 'English',
    languagePortuguese: 'Português',
  );

  static const pt = AppStrings(
    appTitle: 'Receitas',
    setupComplete: 'Configuração concluída',
    languageMenu: 'Idioma',
    languageEnglish: 'English',
    languagePortuguese: 'Português',
  );

  /// Returns the strings for a language code. Unknown codes use English.
  static AppStrings forLanguageCode(String code) => code == 'pt' ? pt : en;
}
