# Receitas

[English](README.md) · **Português (BR)**

![Flutter](https://img.shields.io/badge/flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![GitHub Pages](https://img.shields.io/badge/github%20pages-222222?style=for-the-badge&logo=githubpages&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/github%20actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)

## Descrição
Uma coleção de receitas de pratos, publicada como um site Flutter estático.

**Status:** as páginas de receitas estão em andamento. Cada vez que uma receita é aberta, ela é exibida em um de dois layouts de livro de receitas, escolhido ao acaso.

## Site no ar
https://h-ssiqueira.github.io/Recipes/

## Idiomas
O site está disponível em inglês e em português (Brasil). Use o ícone de idioma na barra superior para trocar. O site abre no idioma do seu navegador, quando ele é suportado, e em inglês nos demais casos.

## Modo claro e escuro
O site segue a configuração de claro ou escuro do seu dispositivo. Use o ícone de sol/lua na barra superior para trocar. Os dois layouts de receita funcionam nos dois modos.

## Layouts de receita
Cada vez que uma receita é aberta, ela é exibida em um dos dois layouts, escolhido ao acaso:
* **Livro de receitas:** um painel com foto no topo, o título e os ingredientes em uma coluna lateral colorida, e o modo de preparo numerado ao lado.
* **Página dupla:** duas páginas abertas, com o título e os ingredientes na página da esquerda e os passos numa página mais escura à direita.

As receitas ainda não têm fotos, então o layout de livro mostra um espaço reservado.

Os nove designs anteriores continuam em `lib/designs/`. Para exibir cada receita no seu próprio design (o campo `design` do arquivo JSON), defina `randomLayouts` como `false` em `lib/pages/recipe_page.dart`.

| Receita | Categoria | Design (JSON) |
|---|---|---|
| Ovos Assados | Salgadas | editorial |
| Omelete Assado | Salgadas | cards |
| Lanche de Forno de Calabresa | Salgadas | night |
| Calzone de Pizza | Salgadas | receipt |
| Pizza Sem Farinha | Salgadas | magazine |
| Brownie | Doces | minimal |
| Mousse Chocolate (simples) | Doces | chalkboard |
| Mousse Chocolate (tradicional) | Doces | bento |
| Bolo de Colher | Doces | neo |

### Como adicionar uma receita
1. Copie um arquivo existente de `assets/recipes/` para `<id>.json`. Use um id em minúsculas, com hífens.
2. Adicione o id em `assets/recipes/index.json`.
3. Defina `category` (`savory` para salgadas ou `sweet` para doces) e `design` (`editorial`, `cards`, `night`, `receipt`, `magazine`, `minimal`, `chalkboard`, `bento` ou `neo`). O `design` só é usado quando os layouts aleatórios estão desligados.
4. Preencha `en` e `pt`. Mantenha o mesmo número de ingredientes e de passos nos dois idiomas. Use `"steps": []` se o modo de preparo ainda não foi escrito.

Execute `flutter test` depois de adicionar uma receita. Os testes verificam os arquivos, as traduções e os layouts.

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
assets/recipes/   Receitas em JSON, um arquivo por receita, e o index.json
lib/              Código do app
lib/designs/      Os layouts de livro e de página dupla, e os nove designs anteriores
lib/l10n/         Todos os textos visíveis ao usuário, em inglês e português
lib/models/       Tipos de dados das receitas
lib/pages/        Um arquivo por tela
test/             Testes
web/              Página web de entrada e manifesto
```

## Desenvolvimento com Claude Code
Veja [CLAUDE.md](CLAUDE.md) para as regras do projeto e os comandos.
