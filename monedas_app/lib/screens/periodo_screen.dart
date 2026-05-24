import 'package:flutter/material.dart';

import '../models/moneda.dart';
import '../models/cambio_moneda.dart';
import '../services/moneda_service.dart';

class PeriodoScreen extends StatefulWidget {
  final Moneda moneda;

  const PeriodoScreen({
    super.key,
    required this.moneda,
  });

  @override
  State<PeriodoScreen> createState() => _PeriodoScreenState();
}

class _PeriodoScreenState extends State<PeriodoScreen> {
  final MonedaService monedaService = MonedaService();

  final TextEditingController desdeController =
      TextEditingController(text: '2010-01-01');

  final TextEditingController hastaController =
      TextEditingController(text: '2010-01-20');

  bool cargando = false;
  String mensajeError = '';
  List<CambioMoneda> resultados = [];

  Future<void> consultarPeriodo() async {
    setState(() {
      cargando = true;
      mensajeError = '';
      resultados = [];
    });

    try {
      final datos = await monedaService.listarPorPeriodo(
        idMoneda: widget.moneda.id,
        desde: desdeController.text.trim(),
        hasta: hastaController.text.trim(),
      );

      setState(() {
        resultados = datos;
      });
    } catch (e) {
      setState(() {
        mensajeError = 'No se pudo consultar el período';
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
    desdeController.dispose();
    hastaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final moneda = widget.moneda;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        title: Text(moneda.sigla),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.monetization_on, color: Colors.indigo),
                title: Text(moneda.nombre),
                subtitle: Text('Código: ${moneda.sigla}'),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: desdeController,
              decoration: const InputDecoration(
                labelText: 'Fecha inicial',
                hintText: 'YYYY-MM-DD',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: hastaController,
              decoration: const InputDecoration(
                labelText: 'Fecha final',
                hintText: 'YYYY-MM-DD',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton.icon(
                onPressed: cargando ? null : consultarPeriodo,
                icon: const Icon(Icons.search),
                label: cargando
                    ? const Text('Consultando...')
                    : const Text('Consultar período'),
              ),
            ),
            const SizedBox(height: 12),
            if (mensajeError.isNotEmpty)
              Text(
                mensajeError,
                style: const TextStyle(color: Colors.red),
              ),
            Expanded(
              child: resultados.isEmpty
                  ? const Center(
                      child: Text('Selecciona un período para consultar'),
                    )
                  : ListView.builder(
                      itemCount: resultados.length,
                      itemBuilder: (context, index) {
                        final cambio = resultados[index];

                        return Card(
                          child: ListTile(
                            title: Text('Fecha: ${cambio.fecha}'),
                            subtitle: Text('Valor: ${cambio.valor}'),
                            leading: const Icon(Icons.trending_up),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}