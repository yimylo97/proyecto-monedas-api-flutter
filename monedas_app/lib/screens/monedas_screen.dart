import 'package:flutter/material.dart';

import '../models/moneda.dart';
import '../services/moneda_service.dart';
import 'periodo_screen.dart';

class MonedasScreen extends StatefulWidget {
  final String token;

  const MonedasScreen({
    super.key,
    required this.token,
  });

  @override
  State<MonedasScreen> createState() => _MonedasScreenState();
}

class _MonedasScreenState extends State<MonedasScreen> {
  final MonedaService monedaService = MonedaService();

  late Future<List<Moneda>> monedasFuture;

  @override
  void initState() {
    super.initState();
    monedasFuture = monedaService.listarMonedas();
  }

  void abrirConsultaPeriodo(Moneda moneda) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PeriodoScreen(moneda: moneda),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        title: const Text('Listado de monedas'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<Moneda>>(
        future: monedasFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          final monedas = snapshot.data ?? [];

          if (monedas.isEmpty) {
            return const Center(
              child: Text('No hay monedas disponibles'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: monedas.length,
            itemBuilder: (context, index) {
              final moneda = monedas[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.indigo,
                    child: Text(
                      moneda.sigla.isNotEmpty
                          ? moneda.sigla.substring(0, 1)
                          : '?',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(moneda.nombre),
                  subtitle: Text('Sigla: ${moneda.sigla}'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                  onTap: () => abrirConsultaPeriodo(moneda),
                ),
              );
            },
          );
        },
      ),
    );
  }
}