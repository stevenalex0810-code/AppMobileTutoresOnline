import 'dart:convert';
import 'package:app_tutores_online/models/tutoring_history_model.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/api_config.dart';

class TutoringService {
  final storage = const FlutterSecureStorage();

  Future<Map<String, dynamic>> crearTutoria({
    required int tutorId,

    required String materia,

    required String tema,

    required String modalidad,

    required String tipo,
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

        "modalidad": modalidad,

        "tipo": tipo,
      }),
    );
    return jsonDecode(response.body);
  }

  Future<List<TutoringHistoryModel>> obtenertutorias() async {
    final token = await storage.read(key: "jwt_token");
    final response = await http.get(
      Uri.parse("${ApiConfig.baseUrl}/tutorias/mis-tutorias"),
      headers: {"Authorization": "Bearer $token"},
    );
    final data = jsonDecode(response.body);
    return List<TutoringHistoryModel>.from(
      data.map((tutoria) => TutoringHistoryModel.fromJson(tutoria)),
    );
  }
}
