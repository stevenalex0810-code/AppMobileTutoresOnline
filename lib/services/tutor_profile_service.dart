import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../config/api_config.dart';

class TutorProfileService {
  final storage = const FlutterSecureStorage();

  Future<Map<String, dynamic>> actualizarPerfil({
    required String formacion,

    required String experiencia,

    required String nivel,

    required String modalidad,

    required double precio,
  }) async {
    final token = await storage.read(key: "jwt_token");

    final response = await http.post(
      Uri.parse("${ApiConfig.baseUrl}/tutores/perfil"),

      headers: {
        "Content-Type": "application/json",

        "Authorization": "Bearer $token",
      },

      body: jsonEncode({
        "formacion_academica": formacion,

        "experiencia": experiencia,

        "nivel_educativo_imparte": nivel,

        "modalidad": modalidad,

        "precio_por_sesion": precio,
      }),
    );

    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> actualizarMaterias(List<String> materias) async {
    final token = await storage.read(key: "jwt_token");

    final response = await http.post(
      Uri.parse("${ApiConfig.baseUrl}/tutores/materias"),

      headers: {
        "Content-Type": "application/json",

        "Authorization": "Bearer $token",
      },

      body: jsonEncode({"materias": materias}),
    );

    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> guardarDisponibilidad(
    List<Map<String, dynamic>> disponibilidad,
  ) async {
    final token = await storage.read(key: "jwt_token");

    final response = await http.post(
      Uri.parse("${ApiConfig.baseUrl}/tutores/disponibilidad"),

      headers: {
        "Content-Type": "application/json",

        "Authorization": "Bearer $token",
      },

      body: jsonEncode({"disponibilidad": disponibilidad}),
    );

    return jsonDecode(response.body);
  }
}
