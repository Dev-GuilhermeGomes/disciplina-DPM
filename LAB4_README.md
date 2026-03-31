# LAB4 — Interfaces Gráficas e Navegação em Flutter

Laboratório com **dois exercícios práticos** focados em interfaces gráficas, gestão de estado e boas práticas em Flutter.

## Objetivo Geral

Consolidar os conceitos de:
- Widgets stateful e stateless
- Gestão de estado com `setState()`
- Layouts com **Column, Row, Container**
- Interações do utilizador (**GestureDetector, IconButton, CheckboxListTile**)
- Navigação e diálogos (**AlertDialog**)
- Listas dinâmicas com **ListView.builder** e **Dismissible**
- Filtros e contadores em tempo real

## Estrutura do LAB4

```
disciplina-web/
├── lab4ex1/                     # EX1: Pedra, Papel, Tesoura
│   ├── lib/
│   │   └── main.dart
│   ├── assets/
│   │   └── images/
│   │       ├── pedra.png
│   │       ├── papel.png
│   │       └── tesoura.png
│   ├── pubspec.yaml
│   └── README.md
│
├── lab4ex2/                     # EX2: Lista de Tarefas
│   ├── lib/
│   │   ├── main.dart
│   │   ├── todo_screen.dart
│   │   └── models/
│   │       └── todo.dart
│   ├── pubspec.yaml
│   └── README.md
│
└── README.md                    # Este ficheiro
```

## EX1 — Pedra, Papel, Tesoura

### Descrição
Jogo interativo onde o utilizador escolhe uma opção tocando numa imagem, a app gera uma escolha aleatória e o resultado é exibido com cores (verde = vitória, vermelho = derrota, laranja = empate). O placar acumula ao longo da sessão.

### Ficheiros principais
- `lib/main.dart` — Toda a lógica e UI do jogo

### Como executar
```bash
cd lab4ex1
flutter clean && flutter pub get
flutter run
```

### Requisitos
- Três imagens PNG em `assets/images/`:
  - `pedra.png`
  - `papel.png`
  - `tesoura.png`

### Conceitos abordados
- ✅ `StatefulWidget` com gestão de estado complexa
- ✅ Geração de números aleatórios com `Random()`
- ✅ Layouts com `Column` e `Row`
- ✅ Interação com `GestureDetector`
- ✅ Conditional rendering baseado em estado
- ✅ Asset images

### Resultado esperado
- Placar com Tu, Empates e App
- Imagem da app muda aleatoriamente
- Mensagem colorida indica resultado
- Botão de refresh repõe tudo

---

## EX2 — Lista de Tarefas

### Descrição
App de gestão de tarefas com:
- Lista de tarefas em cards com checkbox
- Três filtros: **Todas / Activas / Concluídas**
- Adição de tarefas via `AlertDialog`
- Remoção por swipe (Dismissible)
- Remoção em massa das concluídas
- Contagem de tarefas pendentes

### Ficheiros principais
- `lib/main.dart` — Ponto de entrada
- `lib/todo_screen.dart` — Tela principal e lógica
- `lib/models/todo.dart` — Modelo de dados

### Como executar
```bash
cd lab4ex2
flutter clean && flutter pub get
flutter run
```

### Conceitos abordados
- ✅ Modelos de dados simples
- ✅ Enums para estados
- ✅ `ListView.builder` com itens dinâmicos
- ✅ `Dismissible` para gestos de swipe
- ✅ `AlertDialog` para input
- ✅ `SegmentedButton` para filtros
- ✅ `CheckboxListTile`
- ✅ Lógica de filtram

### Resultado esperado
- Lista inicial com exemplo de tarefas
- Filtros funcionam em tempo real
- Tarefas concluídas aparecem riscadas e cinzentas
- Deslizar para a esquerda remove a tarefa
- Contador mostra pendentes
- Botão "sweep" remove todas as concluídas

---

## Instruções Gerais para Ambos

### Passo 1: Preparação
```bash
# Entrar na pasta do projeto
cd lab4ex1  # ou lab4ex2

# Validar ambiente
flutter doctor

# Listar dispositivos
flutter devices
```

### Passo 2: Setup
```bash
flutter clean
flutter pub get
```

### Passo 3: Execução
```bash
flutter run
# Ou selecionar dispositivo
flutter run -d <device_id>
```

### Passo 4: Development
Durante `flutter run`:
- Pressiona `r` para hot reload (mantém estado)
- Pressiona `R` para hot restart (limpa estado)
- Pressiona `q` para sair

### Passo 5: Validação
```bash
flutter analyze
flutter test
```

---

## Conceitos Chave

### StateManagement
Ambos os exercícios usam `setState()` para atualizar a UI quando o estado muda.

```dart
setState(() {
  // Altera aqui o estado
  _contador++;
});
```

### Gestão de Listas
- **EX1**: Lista simples de pontuação
- **EX2**: Lista dinâmica com filtros e remoção

### Interação do Utilizador
- **EX1**: `GestureDetector` para toques
- **EX2**: `CheckboxListTile`, `Dismissible`, `AlertDialog`

### Assets
- **EX1**: Usa imagens locais
- **EX2**: Sem assets externos (ícones do Flutter)

---

## Checklist de Conclusão

### EX1
- [ ] Imagens carregam corretamente
- [ ] Escolha aleatória é gerada
- [ ] Resultado é determinado corretamente
- [ ] Placar acumula
- [ ] Cores estão certas (verde/vermelho/laranja)
- [ ] Botão de refresh repõe tudo

### EX2
- [ ] Lista inicial mostra 3 tarefas
- [ ] Filtros funcionam (Todas/Activas/Concluídas)
- [ ] Checkbox marca/desmarc
- [ ] Tarefas concluídas ficar riscadas
- [ ] Swipe à esquerda remove
- [ ] AlertDialog adiciona nova tarefa
- [ ] Contador mostra pendentes
- [ ] Botão "sweep" remove concluídas

---

## Próximos Passos (Extensões)

### EX1
- Adicionar sons ao ganhar/perder
- Persistir placar em arquivo
- Adicionar animações de transição
- Modo multiplayer local

### EX2
- Persistir tarefas em base de dados
- Adicionar prioridades
- Notificações para tarefas
- Exportar tarefas em PDF

---

## Recursos

- [Flutter Widgets Documentação](https://flutter.dev/docs/development/ui/widgets)
- [Dart Random](https://dart.dev/guides/libraries/library-tour#math)
- [State Management](https://flutter.dev/docs/development/data-and-backend/state-mgmt/intro)

