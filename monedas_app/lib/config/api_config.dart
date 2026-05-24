class ApiConfig {
  static const String baseUrl = 'http://192.168.1.5:8080';

  static const String login = '$baseUrl/api/usuarios/validar';
  static const String listarMonedas = '$baseUrl/api/monedas/listar';
  static const String listarPorPeriodo = '$baseUrl/api/monedas/listarporperiodo';
}