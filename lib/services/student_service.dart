import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/api_config.dart';
import '../models/student_profile_model.dart';

class StudentService {
  final storage = const FlutterSecureStorage();

  Future<StudentProfileModel?> obtenerPerfil() async {
    final token = await storage.read(key: "jwt_token");
    final response = await http.get(
      Uri.parse("${ApiConfig.baseUrl}/estudiantes/perfil"),
      headers: {"Authorization": "Bearer $token"},
    );
    
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return StudentProfileModel.fromJson(data);
    }
    return null;
  }

  Future<bool> actualizarPerfil(String nivelEducativo, String areasInteres) async {
    final token = await storage.read(key: "jwt_token");
    final response = await http.put(
      Uri.parse("${ApiConfig.baseUrl}/estudiantes/perfil"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "nivel_educativo": nivelEducativo,
        "areas_interes": areasInteres,
      }),
    );
    
    return response.statusCode == 200;
  }
}
