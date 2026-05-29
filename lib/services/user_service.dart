import 'dart:convert';
import 'dart:developer' as developer;
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/api_config.dart';
import '../models/user_model.dart';

class UserService {
  final storage = const FlutterSecureStorage();

  /// Obtiene el usuario actual. Retorna null si el token es inválido o hay error.
  Future<UserModel?> obtenerUsuario() async {
    try {
      final token = await storage.read(key: "jwt_token");
      if (token == null) return null;

      final response = await http.get(
        Uri.parse("${ApiConfig.baseUrl}/auth/me"),
        headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['id'] != null && data['nombre'] != null) {
          return UserModel.fromJson(data);
        }
      }

      developer.log('UserService: status ${response.statusCode} - ${response.body}');
      return null;
    } catch (e) {
      developer.log('UserService.obtenerUsuario error: $e');
      return null;
    }
  }

  /// Obtiene el perfil del tutor autenticado (para obtener su ID de perfil).
  Future<Map<String, dynamic>> obtenerPerfilTutor() async {
    final token = await storage.read(key: "jwt_token");
    final response = await http.get(
      Uri.parse("${ApiConfig.baseUrl}/tutores/mi-perfil"),
      headers: {"Authorization": "Bearer $token"},
    );
    return jsonDecode(response.body);
  }
}
