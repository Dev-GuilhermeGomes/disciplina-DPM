import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pedra, Papel, Tesoura',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late AssetImage _appImage;
  String _message = 'Escolhe:';
  int _userScore = 0;
  int _appScore = 0;
  int _draws = 0;
  Color _messageColor = Colors.black87;

  @override
  void initState() {
    super.initState();
    _appImage = const AssetImage('assets/images/pedra.png');
  }

  void _reset() {
    setState(() {
      _appImage = const AssetImage('assets/images/pedra.png');
      _message = 'Escolhe:';
      _userScore = 0;
      _appScore = 0;
      _draws = 0;
      _messageColor = Colors.black87;
    });
  }

  Widget _scoreBox(String label, int value, Color labelColor, Color valueColor) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(color: labelColor, fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          '$value',
          style: TextStyle(color: valueColor, fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  int _generateAppChoice() {
    return Random().nextInt(3);
  }

  void _updateAppImage(int choice) {
    String imagePath;
    if (choice == 0) {
      imagePath = 'assets/images/pedra.png';
    } else if (choice == 1) {
      imagePath = 'assets/images/papel.png';
    } else {
      imagePath = 'assets/images/tesoura.png';
    }
    _appImage = AssetImage(imagePath);
  }

  void _onOptionSelected(int userChoice) {
    final appChoice = _generateAppChoice();
    _updateAppImage(appChoice);

    setState(() {
      if (userChoice == appChoice) {
        _message = 'Empate!';
        _messageColor = Colors.orange;
        _draws++;
      } else if ((userChoice == 0 && appChoice == 2) ||
          (userChoice == 2 && appChoice == 1) ||
          (userChoice == 1 && appChoice == 0)) {
        _message = 'Tu ganhaste!';
        _messageColor = Colors.green;
        _userScore++;
      } else {
        _message = 'A app ganhou!';
        _messageColor = Colors.red;
        _appScore++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedra, Papel, Tesoura'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _reset,
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _scoreBox('Tu', _userScore, Colors.blue, Colors.blue),
                _scoreBox('Empates', _draws, Colors.orange, Colors.orange),
                _scoreBox('App', _appScore, Colors.red, Colors.red),
              ],
            ),
          ),
          Column(
            children: [
              const Text('A app escolheu:'),
              const SizedBox(height: 8),
              SizedBox(
                width: 150,
                height: 150,
                child: Image(image: _appImage),
              ),
            ],
          ),
          Text(
            _message,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: _messageColor,
            ),
          ),
          Column(
            children: [
              const Text('A tua escolha:'),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () => _onOptionSelected(0),
                    child: Image.asset(
                      'assets/images/pedra.png',
                      height: 100,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _onOptionSelected(1),
                    child: Image.asset(
                      'assets/images/papel.png',
                      height: 100,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _onOptionSelected(2),
                    child: Image.asset(
                      'assets/images/tesoura.png',
                      height: 100,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
