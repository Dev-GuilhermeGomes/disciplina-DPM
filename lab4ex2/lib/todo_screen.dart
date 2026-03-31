import 'package:flutter/material.dart';

import 'models/todo.dart';

enum TodoFilter { all, active, completed }

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final List<Todo> _todos = exemplo();
  TodoFilter _filter = TodoFilter.all;
  final _ctrl = TextEditingController();

  List<Todo> get _filteredTodos {
    switch (_filter) {
      case TodoFilter.all:
        return _todos;
      case TodoFilter.active:
        return [for (final t in _todos) if (!t.completed) t];
      case TodoFilter.completed:
        return [for (final t in _todos) if (t.completed) t];
    }
  }

  void _addTodo() {
    if (_ctrl.text.trim().isEmpty) return;

    setState(
      () => _todos.add(
        Todo(
          id: (_todos.isEmpty ? 0 : _todos.last.id) + 1,
          title: _ctrl.text.trim(),
        ),
      ),
    );
    _ctrl.clear();
  }

  void _toggleCompleted(Todo todo) =>
      setState(() => todo.completed = !todo.completed);

  void _deleteTodo(Todo todo) => setState(() => _todos.remove(todo));

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Tarefas'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Eliminar tarefas concluídas',
            onPressed: () =>
                setState(() => _todos.removeWhere((t) => t.completed)),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SegmentedButton<TodoFilter>(
              segments: const [
                ButtonSegment<TodoFilter>(
                  value: TodoFilter.all,
                  label: Text('Todas'),
                  icon: Icon(Icons.list),
                ),
                ButtonSegment<TodoFilter>(
                  value: TodoFilter.active,
                  label: Text('Ativas'),
                  icon: Icon(Icons.radio_button_unchecked),
                ),
                ButtonSegment<TodoFilter>(
                  value: TodoFilter.completed,
                  label: Text('Concluídas'),
                  icon: Icon(Icons.check_circle_outline),
                ),
              ],
              selected: {_filter},
              onSelectionChanged: (s) => setState(() => _filter = s.first),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${_todos.where((t) => !t.completed).length} tarefa(s) por concluir',
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ),
          ),
          Expanded(
            child: _filteredTodos.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 64,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Sem tarefas a apresentar',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _filteredTodos.length,
                    itemBuilder: (context, index) {
                      final todo = _filteredTodos[index];
                      return Dismissible(
                        key: ValueKey(todo.id),
                        direction: DismissDirection.startToEnd,
                        onDismissed: (_) => _deleteTodo(todo),
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        child: _TodoCard(
                          todo: todo,
                          onToggle: () => _toggleCompleted(todo),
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
                    decoration: const InputDecoration(hintText: 'Nova tarefa...'),
                    onSubmitted: (_) => _addTodo(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  icon: const Icon(Icons.add),
                  onPressed: _addTodo,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TodoCard extends StatelessWidget {
  const _TodoCard({
    required this.todo,
    required this.onToggle,
  });

  final Todo todo;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: CheckboxListTile(
        value: todo.completed,
        onChanged: (_) => onToggle(),
        title: Text(
          todo.title,
          style: TextStyle(
            decoration: todo.completed ? TextDecoration.lineThrough : null,
            color: todo.completed ? Colors.grey : null,
          ),
        ),
      ),
    );
  }
}
