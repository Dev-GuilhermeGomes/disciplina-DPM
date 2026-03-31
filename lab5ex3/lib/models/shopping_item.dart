// Modelo de dados simples para representar um item da lista de compras.
class ShoppingItem {
  ShoppingItem({
    required this.id,
    required this.name,
    // Comeca fora do carrinho por omissao.
    this.inCart = false,
  });

  // Identificador unico do item.
  final int id;
  // Nome apresentado no ecran.
  final String name;
  // Estado mutavel: true quando o item ja esta no carrinho.
  bool inCart;
}

// Dados de exemplo para iniciar a app com alguns itens.
List<ShoppingItem> exemplo() => [
      ShoppingItem(id: 1, name: 'Leite', inCart: true),
      ShoppingItem(id: 2, name: 'Pao'),
      ShoppingItem(id: 3, name: 'Queijo'),
      ShoppingItem(id: 4, name: 'Fruta', inCart: true),
    ];
