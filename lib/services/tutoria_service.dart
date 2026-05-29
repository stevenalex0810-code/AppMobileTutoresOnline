import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../config/api_config.dart';

class TutoriaService {
  final storage = const FlutterSecureStorage();

  Future<Map<String, dynamic>> crearTutoria({
    required int tutorId,

    required String materia,

    required String tema,

    required String fechaHora,

    required String modalidad,
  }) async {
    final token = await storage.read(key: "jwt_token");

    final response = await http.post(
      Uri.parse("${ApiConfig.baseUrl}/tutorias/crear"),

      headers: {
        "Content-Type": "application/json",

        "Authorization": "Bearer $token",
      },

      body: jsonEncode({
        "tutor_id": tutorId,

        "materia": materia,

        "tema_especifico": tema,

        "fecha_hora_programada": fechaHora,

        "estado": "solicitada",

        "tipo": "programada",

        "modalidad": modalidad,
      }),
    );
    return jsonDecode(response.body);
  }

  Future<List<dynamic>> obtenerSolicitudes() async {
    final token = await storage.read(key: "jwt_token");

    final response = await http.get(
      Uri.parse("${ApiConfig.baseUrl}/tutorias/solicitudes"),

      headers: {"Authorization": "Bearer $token"},
    );

    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> actualizarEstado({
    required int tutoriaId,

    required String estado,
  }) async {
    final token = await storage.read(key: "jwt_token");

    final response = await http.put(
      Uri.parse("${ApiConfig.baseUrl}/tutorias/actualizar_estado/$tutoriaId"),

      headers: {
        "Content-Type": "application/json",

        "Authorization": "Bearer $token",
      },

      body: jsonEncode({"estado": estado}),
    );

    return jsonDecode(response.body);
  }
}
