import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/api_config.dart';
import '../models/payment_model.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';

class PaymentService {
  final storage = const FlutterSecureStorage();

  Future<Map<String, dynamic>> pagarTutoria({
    required int tutoriaId,
    required String metodoPago,
  }) async {
    final token = await storage.read(key: "jwt_token");
    final response = await http.post(
      Uri.parse("${ApiConfig.baseUrl}/pagos/pagar"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({"tutoria_id": tutoriaId, "metodo_pago": metodoPago}),
    );
    return jsonDecode(response.body);
  }

  Future<List<PaymentModel>> obtenerMisPagos() async {
    final token = await storage.read(key: "jwt_token");
    final response = await http.get(
      Uri.parse("${ApiConfig.baseUrl}/pagos/mis-pagos"),
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List<PaymentModel>.from(data.map((p) => PaymentModel.fromJson(p)));
    }
    return [];
  }

  String urlFactura(int pagoId) {
    return "${ApiConfig.baseUrl}/pagos/$pagoId/factura";
  }

  Future<void> descargarFactura(int pagoId) async {
    final token = await storage.read(key: "jwt_token");
    final uri = Uri.parse(urlFactura(pagoId));
    final response = await http.get(
      uri,
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      final bytes = response.bodyBytes;
      final tempDir = await getTemporaryDirectory();
      final filePath = '${tempDir.path}/factura_pago_$pagoId.pdf';
      final file = File(filePath);
      await file.writeAsBytes(bytes);
      await OpenFile.open(file.path);
    } else {
      throw Exception('Error al descargar factura: ${response.statusCode}');
    }
  }
}
