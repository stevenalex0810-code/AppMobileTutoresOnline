class NotificationModel {
  final int id;
  final int usuarioId;
  final String titulo;
  final String mensaje;
  final bool leida;
  final String fechaCreacion;

  NotificationModel({
    required this.id,
    required this.usuarioId,
    required this.titulo,
    required this.mensaje,
    required this.leida,
    required this.fechaCreacion,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json["id"],
      usuarioId: json["usuario_id"],
      titulo: json["titulo"],
      mensaje: json["mensaje"],
      leida: json["leida"],
      fechaCreacion: json["fecha_creacion"],
    );
  }
}
