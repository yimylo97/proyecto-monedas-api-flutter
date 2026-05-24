import 'dart:convert';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/usuario_response.dart';

class AuthService {
  Future<UsuarioResponse> login(String usuario, String clave) async {
    final url = Uri.parse('${ApiConfig.login}/$usuario/$clave');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return UsuarioResponse.fromJson(data);
    }

    throw Exception('Error al iniciar sesión. Código: ${response.statusCode}');
  }
}