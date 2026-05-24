import '../services/auth_service.dart';

class LoginController {
  final AuthService _authService = AuthService();

  bool isLoading = false;
  String? errorMessage;

  Future<String?> iniciarSesion(String usuario, String clave) async {
    try {
      isLoading = true;
      errorMessage = null;

      final response = await _authService.login(usuario, clave);

      if (response.token.isEmpty) {
        errorMessage = 'Usuario o clave incorrectos';
        return null;
      }

      return response.token;
    } catch (e) {
      errorMessage = 'No se pudo iniciar sesión';
      return null;
    } finally {
      isLoading = false;
    }
  }
}