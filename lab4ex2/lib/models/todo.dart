class Todo {
  Todo({
    required this.id,
    required this.title,
    this.completed = false,
  });

  final int id;
  final String title;
  bool completed;
}

List<Todo> exemplo() => [
      Todo(id: 1, title: 'Estudar Flutter', completed: true),
      Todo(id: 2, title: 'Fazer o lab3'),
      Todo(id: 3, title: 'Fazer o lab4'),
      Todo(id: 4, title: 'Testar o emulador'),
    ];
