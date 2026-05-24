import 'dart:convert';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/moneda.dart';
import '../models/cambio_moneda.dart';

class MonedaService {
  Future<List<Moneda>> listarMonedas() async {
    final url = Uri.parse(ApiConfig.listarMonedas);

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((item) => Moneda.fromJson(item)).toList();
    }

    throw Exception('Error al listar monedas. Código: ${response.statusCode}');
  }

  Future<List<CambioMoneda>> listarPorPeriodo({
    required int idMoneda,
    required String desde,
    required String hasta,
  }) async {
    final url = Uri.parse(ApiConfig.listarPorPeriodo);

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'idMoneda': idMoneda,
        'desde': desde,
        'hasta': hasta,
      }),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((item) => CambioMoneda.fromJson(item)).toList();
    }

    throw Exception('Error al consultar período. Código: ${response.statusCode}');
  }
}