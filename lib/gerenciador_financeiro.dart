import 'dart:async';
import 'movimentacao.dart';

class GerenciadorFinanceiro {
  final List<Movimentacao> _movimentacoes = [];
  int _proximoId = 1;

  Movimentacao cadastrar({
    required String descricao,
    required double? valor,
    required TipoMovimentacao tipo,
    required String categoria,
  }) {
    final descricaoLimpa = descricao.trim();
    final categoriaLimpa = categoria.trim();
    if (descricaoLimpa.isEmpty) {
      throw ArgumentError('A descrição não pode ficar vazia.');
    }
    if (categoriaLimpa.isEmpty) {
      throw ArgumentError('A categoria não pode ficar vazia.');
    }
    if (valor == null || !valor.isFinite || valor <= 0) {
      throw ArgumentError('O valor deve ser numérico, positivo e finito.');
    }

    final movimentacao = Movimentacao(
      id: _proximoId++,
      descricao: descricaoLimpa,
      valor: valor,
      tipo: tipo,
      categoria: categoriaLimpa,
    );
    _movimentacoes.add(movimentacao);
    return movimentacao;
  }

  void listarMovimentacoes() {
    print('\n--- TODAS AS MOVIMENTAÇÕES ---');
    if (_movimentacoes.isEmpty) {
      print('Nenhuma movimentação cadastrada.');
      return;
    }
    for (final movimentacao in _movimentacoes) {
      print(movimentacao);
    }
  }

  void filtrarPorTipo(TipoMovimentacao tipo) {
    final resultado = _movimentacoes.where((m) => m.tipo == tipo).toList();
    _exibirResultadoFiltro(
      'Movimentações do tipo ${tipo == TipoMovimentacao.receita ? 'Receita' : 'Despesa'}',
      resultado,
    );
  }

  void filtrarPorCategoria(String categoria) {
    if (categoria.trim().isEmpty) {
      print('A categoria do filtro não pode ficar vazia.');
      return;
    }
    final resultado = _movimentacoes
        .where((m) => m.categoria.toLowerCase() == categoria.trim().toLowerCase())
        .toList();
    _exibirResultadoFiltro('Categoria: ${categoria.trim()}', resultado);
  }

  void _exibirResultadoFiltro(String titulo, List<Movimentacao> resultado) {
    print('\n--- $titulo ---');
    if (resultado.isEmpty) {
      print('Nenhuma movimentação encontrada.');
      return;
    }
    for (final movimentacao in resultado) {
      print(movimentacao);
    }
  }

  bool remover(int id) {
    final indice = _movimentacoes.indexWhere((m) => m.id == id);
    if (indice == -1) return false;
    _movimentacoes.removeAt(indice);
    return true;
  }

  double get totalReceitas => _movimentacoes
      .where((m) => m.tipo == TipoMovimentacao.receita)
      .fold(0.0, (total, m) => total + m.valor);

  double get totalDespesas => _movimentacoes
      .where((m) => m.tipo == TipoMovimentacao.despesa)
      .fold(0.0, (total, m) => total + m.valor);

  double get saldo => totalReceitas - totalDespesas;

  Map<String, double> get despesasPorCategoria {
    final Map<String, double> resumo = {};
    for (final movimentacao in _movimentacoes) {
      if (movimentacao.tipo == TipoMovimentacao.despesa) {
        resumo.update(
          movimentacao.categoria,
          (atual) => atual + movimentacao.valor,
          ifAbsent: () => movimentacao.valor,
        );
      }
    }
    return resumo;
  }

  Future<void> exibirResumo() async {
    print('\nCarregando resumo financeiro...');
    await Future.delayed(const Duration(seconds: 2));
    print('\n========== RESUMO FINANCEIRO ==========');
    print('Total de receitas: ${formatarReais(totalReceitas)}');
    print('Total de despesas: ${formatarReais(totalDespesas)}');
    print('Saldo disponível:  ${formatarReais(saldo)}');
    print('\nGastos por categoria:');
    final categorias = despesasPorCategoria;
    if (categorias.isEmpty) {
      print('Nenhuma despesa cadastrada.');
    } else {
      categorias.forEach((categoria, total) {
        print('- $categoria: ${formatarReais(total)}');
      });
    }
    print('=======================================');
  }
}
