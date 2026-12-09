# Meu Gerenciador Financeiro

**Integrante:** Anderson Kaliu Sena Cabral  
**Trilha:** Desenvolvimento Mobile  
**Linguagem:** Dart

## Descrição
Gerenciador financeiro desenvolvido em Dart para execução no terminal. Permite registrar receitas e despesas, consultar e filtrar movimentações, remover registros e acompanhar o resumo financeiro.

## Funcionalidades
- Cadastro de receitas e despesas com ID único.
- Listagem de movimentações.
- Filtros por tipo e categoria.
- Remoção pelo identificador.
- Cálculo de receitas, despesas e saldo.
- Agrupamento de despesas por categoria usando Map.
- Validação de dados e tratamento de erros.
- Resumo assíncrono usando Future, async, await e Future.delayed.

## Estrutura
```text
meu_gerenciador_financeiro/
├── bin/
│   └── meu_gerenciador_financeiro.dart
├── lib/
│   ├── movimentacao.dart
│   └── gerenciador_financeiro.dart
├── pubspec.yaml
└── README.md
```

## Como executar
É necessário ter o SDK do Dart instalado. Abra o terminal dentro da pasta do projeto e execute:

```bash
dart pub get
dart run
```

## Menu
- 1: cadastrar movimentação.
- 2: consultar todas as movimentações.
- 3: filtrar por tipo ou categoria.
- 4: remover pelo ID.
- 5: consultar resumo financeiro.
- 0: sair.

O valor informado deve ser numérico, positivo e finito. O saldo pode ficar negativo.

## Conceitos de Dart utilizados
Classes, construtores, enum, List, Map, funções, condicionais, repetição, Future, async, await, Future.delayed, validação e try/catch.

## Utilização de inteligência artificial
### Utilização de inteligência artificial

A inteligência artificial foi utilizada como ferramenta de apoio, na sugestão da divisão das classes e na identificação de erros.

O desenvolvimento envolveu a participação ativa do integrante, que realizou a configuração do ambiente Dart, organizou os arquivos do projeto, executou o programa no computador, resolução dos erros e realizou testes práticos das funcionalidades.

O integrante é responsável por estudar, compreender e apresentar o funcionamento do código, buscando desenvolver seus conhecimentos em programação Dart e lógica de programação.

## Testes sugeridos
1. Cadastre receita de R$ 2.000,00 na categoria Salário.
2. Cadastre despesa de R$ 500,00 na categoria Moradia.
3. Cadastre despesa de R$ 150,00 na categoria Alimentação.
4. Consulte, filtre por tipo e categoria e confira os IDs.
5. Consulte o resumo: receitas R$ 2.000,00, despesas R$ 650,00 e saldo R$ 1.350,00.
6. Remova uma movimentação e confira novamente o resumo.
7. Teste valor inválido, descrição vazia, categoria vazia e ID inexistente.

## Apresentação em vídeo
O vídeo deve identificar o integrante, apresentar brevemente o projeto e demonstrar o funcionamento no terminal. Depois de gravar, disponibilize o vídeo por um link acessível e inclua-o na entrega.
