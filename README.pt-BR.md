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
* **Página dupla:** duas páginas abertas, com a foto, o título e os ingredientes na página da esquerda e os passos numa página mais escura à direita.

Os dois layouts mostram as porções, o tempo estimado e a dificuldade. Uma receita sem foto mostra um espaço reservado.

Os nove designs anteriores continuam em `lib/designs/`. Para exibir cada receita no seu próprio design (o campo `design` do arquivo JSON), defina `randomLayouts` como `false` em `lib/pages/recipe_page.dart`. Esses designs ainda não mostram as porções, o tempo e a dificuldade.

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

### Formato da receita
Cada receita é um arquivo JSON em `assets/recipes/`:

| Campo | Obrigatório | Valor |
|---|---|---|
| `id` | sim | Minúsculas, com hífens, igual ao nome do arquivo |
| `category` | sim | `savory` (salgadas) ou `sweet` (doces) |
| `design` | sim | Um dos nove nomes de design |
| `servings` | sim | Número de porções |
| `estimatedMinutes` | sim | Tempo total estimado, em minutos |
| `difficulty` | sim | `easy` (fácil), `medium` (médio) ou `hard` (difícil) |
| `image` | não | Caminho da foto, como `assets/recipes/brownie.jpg`, ou `null` |
| `translations` | sim | `en` e `pt`, cada um com `name`, `ingredients` e `steps` |

Os ingredientes são obrigatórios. O modo de preparo deve ser escrito nos dois idiomas. Um modo de preparo ou uma foto que faltam são avisados como alerta, e não como erro.

### Como adicionar uma receita
1. Copie um arquivo existente de `assets/recipes/` para `<id>.json`. Use um id em minúsculas, com hífens.
2. Adicione o id em `assets/recipes/index.json`.
3. Preencha os campos da tabela acima.
4. Preencha `en` e `pt`. Mantenha o mesmo número de ingredientes e de passos nos dois idiomas. Use `"steps": []` se o modo de preparo ainda não foi escrito.
5. Para adicionar uma foto, coloque a imagem em `assets/recipes/` e defina `image` com o caminho dela. Mantenha o arquivo com menos de 300 KB.

Execute `flutter test` depois de adicionar uma receita. Os testes verificam os arquivos, as traduções e os layouts. Os avisos sobre modo de preparo ou foto que faltam aparecem na saída como linhas `WARNING:`.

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
.claude/skills/   Skills do Claude Code para páginas e formato de receita
.github/          Workflow de CI e deploy
assets/recipes/   Receitas em JSON, um arquivo por receita, index.json e fotos
lib/              Código do app
lib/designs/      Os layouts de livro e de página dupla, e os nove designs anteriores
lib/l10n/         Todos os textos visíveis ao usuário, em inglês e português
lib/models/       Tipos de dados das receitas
lib/pages/        Um arquivo por tela
lib/widgets/      Partes compartilhadas das páginas de receita (porções, foto)
test/             Testes
web/              Página web de entrada e manifesto
```

## Desenvolvimento com Claude Code
Veja [CLAUDE.md](CLAUDE.md) para as regras do projeto e os comandos.
