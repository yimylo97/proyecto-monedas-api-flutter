class Moneda {
  final int id;
  final String nombre;
  final String sigla;
  final String? simbolo;
  final String? emisor;

  Moneda({
    required this.id,
    required this.nombre,
    required this.sigla,
    this.simbolo,
    this.emisor,
  });

  factory Moneda.fromJson(Map<String, dynamic> json) {
    return Moneda(
      id: json['id'],
      nombre: json['nombre'],
      sigla: json['sigla'],
      simbolo: json['simbolo'],
      emisor: json['emisor'],
    );
  }
}