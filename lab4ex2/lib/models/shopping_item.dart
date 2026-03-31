class ShoppingItem {
  ShoppingItem({
    required this.id,
    required this.name,
    this.inCart = false,
  });

  final int id;
  final String name;
  bool inCart;
}

List<ShoppingItem> exemplo() => [
      ShoppingItem(id: 1, name: 'Leite', inCart: true),
      ShoppingItem(id: 2, name: 'Pao'),
      ShoppingItem(id: 3, name: 'Queijo'),
      ShoppingItem(id: 4, name: 'Fruta', inCart: true),
    ];
