class TutorModel {
  final int id;

  final String nombre;

  final String experiencia;

  final String formacionAcademica;

  final double calificacion;

  final double precio;

  final List<dynamic> materias;

  TutorModel({
    required this.id,
    required this.nombre,
    required this.experiencia,
    required this.formacionAcademica,
    required this.calificacion,
    required this.precio,
    required this.materias,
  });

  factory TutorModel.fromJson(Map<String, dynamic> json) {
    return TutorModel(
      id: json["id"],

      nombre: json["nombre"] ?? "",

      experiencia: json["experiencia"] ?? "",

      formacionAcademica: json["formacion_academica"] ?? "",

      calificacion: (json["calificacion_promedio"] ?? 0).toDouble(),

      precio: (json["precio_por_sesion"] ?? 0).toDouble(),

      materias: json["materias"] ?? [],
    );
  }
}
