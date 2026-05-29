class TutoringHistoryModel {
  final int id;
  final int tutorId;
  final String materia;
  final String tema;
  final String estado;
  final String modalidad;
  final String tipo;
  final String tutorNombre;

  TutoringHistoryModel({
    required this.id,
    required this.tutorId,
    required this.materia,
    required this.tema,
    required this.estado,
    required this.modalidad,
    required this.tipo,
    required this.tutorNombre,
  });

  factory TutoringHistoryModel.fromJson(Map<String, dynamic> json) {
    return TutoringHistoryModel(
      id: json["id"],
      tutorId: json["tutor_id"] ?? 0,
      materia: json["materia"],
      tema: json["tema_especifico"] ?? "",
      estado: json["estado"],
      modalidad: json["modalidad"],
      tipo: json["tipo"],
      tutorNombre: json["tutor_nombre"] ?? "",
    );
  }
}
