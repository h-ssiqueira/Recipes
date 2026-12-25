# Receitas

[English](README.md) · **Português (BR)**

![Flutter](https://img.shields.io/badge/flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![GitHub Pages](https://img.shields.io/badge/github%20pages-222222?style=for-the-badge&logo=githubpages&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/github%20actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)

## Descrição
Uma coleção de receitas de pratos, publicada como um site Flutter estático.

**Status:** configuração inicial. O app mostra uma tela provisória. As páginas de receitas ainda não foram criadas.

## Site no ar
https://h-ssiqueira.github.io/Recipes/

## Idiomas
O site está disponível em inglês e em português (Brasil). Use o ícone de idioma na barra superior para trocar. O site abre no idioma do seu navegador, quando ele é suportado, e em inglês nos demais casos.

## Executando
Requisitos: [Flutter SDK](https://docs.flutter.dev/get-started/install) (canal stable).

Instale as dependências e execute no navegador:
```shell
flutter pub get
flutter run -d chrome
```

Valide e teste:
```shell
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos
flutter test
```

Gere a versão para o GitHub Pages:
```shell
flutter build web --release --base-href "/Recipes/"
```

## Deploy
* Pull requests para `master` executam formatação, análise, testes e build. Eles não são publicados.
* Pushes para `master` fazem o build e publicam no GitHub Pages.
* Em Configurações do repositório → Pages → Source, selecione **GitHub Actions**.

## Estrutura do projeto
```
.claude/skills/   Skill do Claude Code para criar e testar páginas
.github/          Workflow de CI e deploy
lib/              Código do app
lib/l10n/         Todos os textos visíveis ao usuário, em inglês e português
lib/pages/        Um arquivo por tela
test/             Testes de widget
web/              Página web de entrada e manifesto
```

## Desenvolvimento com Claude Code
Veja [CLAUDE.md](CLAUDE.md) para as regras do projeto e os comandos.
