enum TipoMovimentacao { receita, despesa }

class Movimentacao {
  final int id;
  final String descricao;
  final double valor;
  final TipoMovimentacao tipo;
  final String categoria;

  Movimentacao({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.categoria,
  });

  String get tipoTexto =>
      tipo == TipoMovimentacao.receita ? 'Receita' : 'Despesa';

  @override
  String toString() =>
      'ID: $id | $tipoTexto | $descricao | ${formatarReais(valor)} | Categoria: $categoria';
}

String formatarReais(double valor) {
  final negativo = valor < 0;
  final absoluto = valor.abs().toStringAsFixed(2).replaceAll('.', ',');
  return '${negativo ? '-' : ''}R\$ $absoluto';
}
