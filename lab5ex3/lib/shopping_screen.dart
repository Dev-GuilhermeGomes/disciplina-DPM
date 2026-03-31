import 'package:flutter/material.dart';

import 'models/shopping_item.dart';

// Filtros possiveis da lista.
enum ShoppingFilter {
  all,
  toBuy,
  inCart,
}

// Ecran principal da lista de compras. E Stateful porque o estado muda.
class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  // Lista inicial com dados de demonstracao.
  final List<ShoppingItem> _items = exemplo();
  // Filtro ativo no momento.
  ShoppingFilter _filter = ShoppingFilter.all;
  // Controlador do campo de texto para adicionar itens.
  final TextEditingController _ctrl = TextEditingController();

  // Devolve os itens de acordo com o filtro selecionado.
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

  // Adiciona um novo item se o texto nao estiver vazio.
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

  // Alterna entre "por comprar" e "no carrinho".
  void _toggleInCart(ShoppingItem item) {
    setState(() {
      item.inCart = !item.inCart;
    });
  }

  // Remove um item da lista.
  void _deleteItem(ShoppingItem item) {
    setState(() {
      _items.remove(item);
    });
  }

  @override
  void dispose() {
    // Liberta o controlador quando o widget e destruido.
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
          // Remove todos os itens marcados como "no carrinho".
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
          // Barra de filtros (todos / por comprar / no carrinho).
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
                  // O SegmentedButton devolve um Set; aqui usamos o primeiro.
                  _filter = selection.first;
                });
              },
            ),
          ),
          // Contador de itens que ainda faltam comprar.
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
          // Lista principal: mostra placeholder quando nao ha itens no filtro.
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
                      // Permite apagar um item ao deslizar da esquerda para a direita.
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
          // Campo de entrada + botao para adicionar novo item.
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
                    // Permite adicionar ao pressionar Enter no teclado.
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

// Card visual de um item. Nao guarda estado; apenas apresenta dados.
class _ShoppingCard extends StatelessWidget {
  const _ShoppingCard({
    required this.item,
    required this.onToggle,
  });

  // Dados do item a mostrar.
  final ShoppingItem item;
  // Callback chamada quando a checkbox e alterada.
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
