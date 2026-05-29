import 'dart:convert';
import 'dart:developer' as developer;
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/api_config.dart';

class RatingService {
  final storage = const FlutterSecureStorage();

  Future<bool> calificarTutor({
    required int tutoriaId,
    required int tutorId,
    required int puntuacion,
    String? comentario,
  }) async {
    final token = await storage.read(key: "jwt_token");
    final response = await http.post(
      Uri.parse("${ApiConfig.baseUrl}/calificaciones/"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "tutoria_id": tutoriaId,
        "tutor_id": tutorId,
        "puntuacion": puntuacion,
        "comentario": comentario ?? "",
      }),
    );

    return response.statusCode == 201;
  }

  Future<List<dynamic>> obtenerCalificacionesTutor(int tutorId) async {
    try {
      final response = await http.get(
        Uri.parse("${ApiConfig.baseUrl}/calificaciones/tutor/$tutorId"),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      developer.log(e.toString());
    }
    return [];
  }
}
