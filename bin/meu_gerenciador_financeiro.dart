import 'dart:io';
import 'package:meu_gerenciador_financeiro/gerenciador_financeiro.dart';
import 'package:meu_gerenciador_financeiro/movimentacao.dart';

Future<void> main() async {
  final gerenciador = GerenciadorFinanceiro();
  print('==========================================');
  print('       MEU GERENCIADOR FINANCEIRO');
  print('==========================================');
  print('Bem-vindo! Organize suas receitas e despesas.\n');

  var executando = true;
  while (executando) {
    _mostrarMenu();
    stdout.write('Escolha uma opção: ');
    final opcao = stdin.readLineSync()?.trim();
    try {
      switch (opcao) {
        case '1':
          _cadastrarMovimentacao(gerenciador);
          break;
        case '2':
          gerenciador.listarMovimentacoes();
          break;
        case '3':
          _filtrarMovimentacoes(gerenciador);
          break;
        case '4':
          _removerMovimentacao(gerenciador);
          break;
        case '5':
          await gerenciador.exibirResumo();
          break;
        case '0':
          executando = false;
          print('\nObrigado por utilizar o Meu Gerenciador Financeiro!');
          break;
        default:
          print('\nOpção inválida. Digite uma opção do menu.');
      }
    } catch (erro) {
      print('\nNão foi possível concluir a operação: $erro');
    }
    if (executando) {
      stdout.write('\nPressione ENTER para continuar...');
      stdin.readLineSync();
      print('');
    }
  }
}

void _mostrarMenu() {
  print('''
--------------- MENU PRINCIPAL ---------------
1 - Cadastrar movimentação
2 - Consultar todas as movimentações
3 - Filtrar movimentações
4 - Remover movimentação
5 - Consultar resumo financeiro
0 - Sair
----------------------------------------------''');
}

void _cadastrarMovimentacao(GerenciadorFinanceiro gerenciador) {
  print('\n--- CADASTRO DE MOVIMENTAÇÃO ---');
  stdout.write('Tipo (R = Receita / D = Despesa): ');
  final tipoDigitado = stdin.readLineSync()?.trim().toUpperCase();
  final TipoMovimentacao tipo;
  if (tipoDigitado == 'R') {
    tipo = TipoMovimentacao.receita;
  } else if (tipoDigitado == 'D') {
    tipo = TipoMovimentacao.despesa;
  } else {
    print('Tipo inválido. Informe R para receita ou D para despesa.');
    return;
  }

  stdout.write('Descrição: ');
  final descricao = stdin.readLineSync() ?? '';
  stdout.write('Valor (ex.: 125,50): ');
  final valorTexto = stdin.readLineSync() ?? '';
  final valor = double.tryParse(valorTexto.trim().replaceAll(',', '.'));
  stdout.write('Categoria: ');
  final categoria = stdin.readLineSync() ?? '';

  final movimentacao = gerenciador.cadastrar(
    descricao: descricao,
    valor: valor,
    tipo: tipo,
    categoria: categoria,
  );
  print('Movimentação cadastrada com sucesso! ID: ${movimentacao.id}');
}

void _filtrarMovimentacoes(GerenciadorFinanceiro gerenciador) {
  print('''
--- FILTRAR MOVIMENTAÇÕES ---
1 - Por tipo
2 - Por categoria''');
  stdout.write('Escolha: ');
  final opcao = stdin.readLineSync()?.trim();
  if (opcao == '1') {
    stdout.write('Tipo (R = Receita / D = Despesa): ');
    final tipo = stdin.readLineSync()?.trim().toUpperCase();
    if (tipo == 'R') {
      gerenciador.filtrarPorTipo(TipoMovimentacao.receita);
    } else if (tipo == 'D') {
      gerenciador.filtrarPorTipo(TipoMovimentacao.despesa);
    } else {
      print('Tipo inválido.');
    }
  } else if (opcao == '2') {
    stdout.write('Categoria: ');
    final categoria = stdin.readLineSync() ?? '';
    gerenciador.filtrarPorCategoria(categoria);
  } else {
    print('Opção de filtro inválida.');
  }
}

void _removerMovimentacao(GerenciadorFinanceiro gerenciador) {
  stdout.write('Informe o ID da movimentação que deseja remover: ');
  final id = int.tryParse(stdin.readLineSync()?.trim() ?? '');
  if (id == null) {
    print('ID inválido. Digite um número inteiro.');
    return;
  }
  if (gerenciador.remover(id)) {
    print('Movimentação $id removida com sucesso.');
  } else {
    print('Nenhuma movimentação encontrada com o ID $id.');
  }
}
