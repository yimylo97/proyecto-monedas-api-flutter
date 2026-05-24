import 'package:flutter/material.dart';

import 'screens/login_screen.dart';

void main() {
  runApp(const MonedasApp());
}

class MonedasApp extends StatelessWidget {
  const MonedasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Monedas App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}