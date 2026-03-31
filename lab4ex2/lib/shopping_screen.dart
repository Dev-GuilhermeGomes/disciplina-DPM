import 'package:flutter/material.dart';

import 'models/shopping_item.dart';

enum ShoppingFilter {
  all,
  toBuy,
  inCart,
}

class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  final List<ShoppingItem> _items = exemplo();
  ShoppingFilter _filter = ShoppingFilter.all;
  final TextEditingController _ctrl = TextEditingController();

  List<ShoppingItem> get _filteredItems {
    switch (_filter) {
      case ShoppingFilter.all:
        return _items;
      case ShoppingFilter.toBuy:
        return [for (final item in _items) if (!item.inCart) item];
      case ShoppingFilter.inCart:
        return [for (final item in _items) if (item.inCart) item];
    }
  }

  void _addItem() {
    final name = _ctrl.text.trim();
    if (name.isEmpty) return;

    setState(() {
      _items.add(
        ShoppingItem(
          id: (_items.isEmpty ? 0 : _items.last.id) + 1,
          name: name,
        ),
      );
    });
    _ctrl.clear();
  }

  void _toggleInCart(ShoppingItem item) {
    setState(() {
      item.inCart = !item.inCart;
    });
  }

  void _deleteItem(ShoppingItem item) {
    setState(() {
      _items.remove(item);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Compras'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.remove_shopping_cart),
            tooltip: 'Remover itens no carrinho',
            onPressed: () {
              setState(() {
                _items.removeWhere((item) => item.inCart);
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SegmentedButton<ShoppingFilter>(
              segments: const [
                ButtonSegment<ShoppingFilter>(
                  value: ShoppingFilter.all,
                  label: Text('Todos'),
                  icon: Icon(Icons.list),
                ),
                ButtonSegment<ShoppingFilter>(
                  value: ShoppingFilter.toBuy,
                  label: Text('Por comprar'),
                  icon: Icon(Icons.shopping_bag_outlined),
                ),
                ButtonSegment<ShoppingFilter>(
                  value: ShoppingFilter.inCart,
                  label: Text('No carrinho'),
                  icon: Icon(Icons.shopping_cart),
                ),
              ],
              selected: {_filter},
              onSelectionChanged: (selection) {
                setState(() {
                  _filter = selection.first;
                });
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${_items.where((item) => !item.inCart).length} item(ns) por comprar',
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ),
          ),
          Expanded(
            child: _filteredItems.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.shopping_cart_checkout,
                            size: 64, color: Colors.grey),
                        SizedBox(height: 12),
                        Text(
                          'Sem itens a apresentar',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _filteredItems.length,
                    itemBuilder: (context, index) {
                      final item = _filteredItems[index];
                      return Dismissible(
                        key: ValueKey(item.id),
                        direction: DismissDirection.startToEnd,
                        onDismissed: (_) => _deleteItem(item),
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: 20),
                          child:
                              const Icon(Icons.delete, color: Colors.white),
                        ),
                        child: _ShoppingCard(
                          item: item,
                          onToggle: () => _toggleInCart(item),
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    decoration: const InputDecoration(
                      hintText: 'Novo item...',
                    ),
                    onSubmitted: (_) => _addItem(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  icon: const Icon(Icons.add),
                  onPressed: _addItem,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShoppingCard extends StatelessWidget {
  const _ShoppingCard({
    required this.item,
    required this.onToggle,
  });

  final ShoppingItem item;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: CheckboxListTile(
        value: item.inCart,
        onChanged: (_) => onToggle(),
        title: Text(
          item.name,
          style: TextStyle(
            decoration: item.inCart ? TextDecoration.lineThrough : null,
            color: item.inCart ? Colors.grey : null,
          ),
        ),
      ),
    );
  }
}
