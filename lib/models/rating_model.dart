class RatingModel {
  final int id;
  final int puntuacion;
  final String comentario;
  final String estudianteNombre;
  final String fechaCalificacion;

  RatingModel({
    required this.id,
    required this.puntuacion,
    required this.comentario,
    required this.estudianteNombre,
    required this.fechaCalificacion,
  });

  factory RatingModel.fromJson(Map<String, dynamic> json) {
    return RatingModel(
      id: json['id'] ?? 0,
      puntuacion: json['puntuacion'] ?? 5,
      comentario: json['comentario'] ?? '',
      estudianteNombre: json['estudiante_nombre'] ?? 'Anónimo',
      fechaCalificacion: json['fecha_calificacion']?.toString() ?? '',
    );
  }
}
