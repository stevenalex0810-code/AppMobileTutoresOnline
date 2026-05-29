import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/api_config.dart';
import '../models/notification_model.dart';

class NotificationService {
  final storage = const FlutterSecureStorage();

  Future<List<NotificationModel>> obtenerNotificaciones() async {
    final token = await storage.read(key: "jwt_token");
    final response = await http.get(
      Uri.parse("${ApiConfig.baseUrl}/notificaciones/"),
      headers: {"Authorization": "Bearer $token"},
    );
    
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List<NotificationModel>.from(
        data.map((n) => NotificationModel.fromJson(n)),
      );
    }
    return [];
  }

  Future<void> marcarComoLeida(int id) async {
    final token = await storage.read(key: "jwt_token");
    await http.put(
      Uri.parse("${ApiConfig.baseUrl}/notificaciones/$id/leer"),
      headers: {"Authorization": "Bearer $token"},
    );
  }
}
