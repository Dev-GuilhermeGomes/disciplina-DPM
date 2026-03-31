import 'package:flutter/material.dart';
import 'shopping_screen.dart';

// Ponto de entrada da aplicacao.
void main() {
  runApp(const ShoppingApp());
}

// Widget raiz: configura tema e pagina inicial.
class ShoppingApp extends StatelessWidget {
  const ShoppingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista de Compras',
      debugShowCheckedModeBanner: false,
      // Tema global usado em toda a app.
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      // Ecran principal da aplicacao.
      home: const ShoppingScreen(),
    );
  }
}
