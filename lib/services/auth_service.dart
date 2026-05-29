import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';

class AuthService {

  Future<Map<String, dynamic>>
      register({

    required String nombre,

    required String correo,

    required String password,

    required String rol,

  }) async {

    final response = await http.post(

      Uri.parse(
        "${ApiConfig.baseUrl}/auth/register"
      ),

      headers: {

        "Content-Type":
            "application/json",
      },

      body: jsonEncode({

        "nombre": nombre,

        "correo": correo,

        "contrasena": password,

        "rol": rol,
      }),
    );

    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>>
      login({

    required String correo,

    required String password,

  }) async {

    final response = await http.post(

      Uri.parse(
        "${ApiConfig.baseUrl}/auth/login"
      ),

      headers: {

        "Content-Type":
            "application/json",
      },

      body: jsonEncode({

        "correo": correo,

        "contrasena": password,
      }),
    );

    return jsonDecode(response.body);
  }
}