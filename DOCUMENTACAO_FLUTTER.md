# Flutter: Guia Rapido de Conceitos e Comandos

## O que e o Flutter
Flutter e um framework da Google para criar apps multiplataforma com uma unica base de codigo, usando a linguagem Dart.
Com Flutter consegues criar aplicacoes para:
- Android
- iOS
- Web
- Windows
- macOS
- Linux

A interface e baseada em widgets (componentes visuais reutilizaveis).

## Conceitos Base
- `Widget`: bloco de construcao da UI.
- `StatelessWidget`: widget sem estado interno mutavel.
- `StatefulWidget`: widget com estado que pode mudar ao longo do tempo.
- `BuildContext`: contexto da arvore de widgets.
- `MaterialApp`: estrutura base para apps com Material Design.
- `Scaffold`: estrutura visual base (AppBar, body, etc.).
- `setState()`: atualiza o estado e redesenha a UI.

## Comandos Flutter Mais Usados

### 1) Verificar instalacao
```bash
flutter doctor
```
Mostra se o ambiente esta pronto (SDK, Android Studio, device, etc.).

### 2) Ver versao do Flutter
```bash
flutter --version
```

### 3) Criar um novo projeto
```bash
flutter create nome_do_projeto
```

### 4) Entrar na pasta do projeto
```bash
cd nome_do_projeto
```

### 5) Listar dispositivos disponiveis
```bash
flutter devices
```

### 6) Correr a aplicacao
```bash
flutter run
```
Podes selecionar o dispositivo com:
```bash
flutter run -d <device_id>
```

### 7) Hot Reload e Hot Restart
Durante `flutter run`:
- Tecla `r`: hot reload (mantem estado)
- Tecla `R`: hot restart (reinicia estado)

### 8) Adicionar dependencias
```bash
flutter pub add nome_pacote
```
Exemplo:
```bash
flutter pub add http
```

### 9) Obter dependencias
```bash
flutter pub get
```

### 10) Atualizar dependencias
```bash
flutter pub upgrade
```

### 11) Analisar codigo
```bash
flutter analyze
```

### 12) Executar testes
```bash
flutter test
```

### 13) Gerar build de producao
APK Android:
```bash
flutter build apk --release
```

App Bundle Android:
```bash
flutter build appbundle --release
```

Web:
```bash
flutter build web
```

Windows:
```bash
flutter build windows
```

### 14) Limpar cache/build
```bash
flutter clean
```

## Estrutura comum de um projeto Flutter
- `lib/main.dart`: ponto de entrada da app.
- `pubspec.yaml`: dependencias e configuracoes do projeto.
- `test/`: testes automatizados.
- `android/`, `ios/`, `web/`, `windows/`, etc.: codigo especifico de plataforma.

## Fluxo de trabalho recomendado
1. `flutter doctor`
2. `flutter create meu_app`
3. `cd meu_app`
4. `flutter run`
5. Alterar codigo e usar hot reload (`r`)
6. `flutter analyze`
7. `flutter test`
8. `flutter build ...`

## Exemplo basico
Foi criado um exemplo funcional em:
- `exemplo_flutter_basico/lib/main.dart`

Podes copiar este ficheiro para o `lib/main.dart` de um projeto criado com `flutter create`.
