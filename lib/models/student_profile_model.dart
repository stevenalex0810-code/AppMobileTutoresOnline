class StudentProfileModel {
  final int id;
  final int usuarioId;
  final String nombre;
  final String correo;
  final String nivelEducativo;
  final String areasInteres;

  StudentProfileModel({
    required this.id,
    required this.usuarioId,
    required this.nombre,
    required this.correo,
    required this.nivelEducativo,
    required this.areasInteres,
  });

  factory StudentProfileModel.fromJson(Map<String, dynamic> json) {
    return StudentProfileModel(
      id: json['id'],
      usuarioId: json['usuario_id'],
      nombre: json['nombre'] ?? "",
      correo: json['correo'] ?? "",
      nivelEducativo: json['nivel_educativo'] ?? "",
      areasInteres: json['areas_interes'] ?? "",
    );
  }
}
