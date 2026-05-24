import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'monedas_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController usuarioController = TextEditingController(text: 'admin');
  final TextEditingController claveController = TextEditingController(text: '1234');

  final AuthService authService = AuthService();

  bool cargando = false;
  String mensajeError = '';

  Future<void> iniciarSesion() async {
    setState(() {
      cargando = true;
      mensajeError = '';
    });

    try {
      final respuesta = await authService.login(
        usuarioController.text.trim(),
        claveController.text.trim(),
      );

      if (!mounted) return;

      if (respuesta.loginCorrecto) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => MonedasScreen(token: respuesta.token),
          ),
        );
      } else {
        setState(() {
          mensajeError = 'Usuario o contraseña incorrectos';
        });
      }
    } catch (e) {
      setState(() {
        mensajeError = 'No se pudo conectar con la API';
      });
    } finally {
      if (mounted) {
        setState(() {
          cargando = false;
        });
      }
    }
  }

  @override
  void dispose() {
    usuarioController.dispose();
    claveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.currency_exchange,
                    size: 70,
                    color: Colors.indigo,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Monedas App',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Consulta monedas desde una API REST',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: usuarioController,
                    decoration: const InputDecoration(
                      labelText: 'Usuario',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: claveController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Contraseña',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.lock),
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (mensajeError.isNotEmpty)
                    Text(
                      mensajeError,
                      style: const TextStyle(color: Colors.red),
                    ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: cargando ? null : iniciarSesion,
                      child: cargando
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('Iniciar sesión'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}