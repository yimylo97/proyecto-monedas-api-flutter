class Usuario {
  final int id;
  final String usuario;
  final String nombre;
  final String clave;
  final String roles;

  Usuario({
    required this.id,
    required this.usuario,
    required this.nombre,
    required this.clave,
    required this.roles,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'],
      usuario: json['usuario'],
      nombre: json['nombre'],
      clave: json['clave'],
      roles: json['roles'],
    );
  }
}

class UsuarioResponse {
  final Usuario? usuario;
  final String token;

  UsuarioResponse({
    required this.usuario,
    required this.token,
  });

  factory UsuarioResponse.fromJson(Map<String, dynamic> json) {
    return UsuarioResponse(
      usuario: json['usuario'] != null
          ? Usuario.fromJson(json['usuario'])
          : null,
      token: json['token'] ?? '',
    );
  }

  bool get loginCorrecto => usuario != null && token.isNotEmpty;
}