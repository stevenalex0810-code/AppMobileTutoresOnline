class PaymentModel {
  final int id;
  final int tutoriaId;
  final int estudianteId;
  final int tutorId;
  final double monto;
  final String metodoPago;
  final String estado;
  final String fechaPago;
  final String? materia;

  PaymentModel({
    required this.id,
    required this.tutoriaId,
    required this.estudianteId,
    required this.tutorId,
    required this.monto,
    required this.metodoPago,
    required this.estado,
    required this.fechaPago,
    this.materia,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json["id"],
      tutoriaId: json["tutoria_id"],
      estudianteId: json["estudiante_id"],
      tutorId: json["tutor_id"],
      monto: (json["monto"] ?? 0).toDouble(),
      metodoPago: json["metodo_pago"],
      estado: json["estado"],
      fechaPago: json["fecha_pago"],
      materia: json["materia"],
    );
  }
}
