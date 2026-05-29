import 'package:flutter/material.dart';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthProvider extends ChangeNotifier {
  final storage = const FlutterSecureStorage();

  String? rol;

  String? token;

  String? nombre;

  bool get isLoggedIn => token != null;

  Future<void> saveToken(
    String newToken,

    String userRol,

    String userName,
  ) async {
    token = newToken;

    rol = userRol;

    nombre = userName;

    await storage.write(key: "jwt_token", value: newToken);

    await storage.write(key: "user_rol", value: userRol);

    await storage.write(key: "user_nombre", value: userName);

    notifyListeners();
  }

  Future<void> loadToken() async {
    token = await storage.read(key: "jwt_token");

    rol = await storage.read(key: "user_rol");

    nombre = await storage.read(key: "user_nombre");

    notifyListeners();
  }

  Future<void> logout() async {
    token = null;

    rol = null;

    nombre = null;

    await storage.delete(key: "jwt_token");

    await storage.delete(key: "user_rol");

    await storage.delete(key: "user_nombre");

    notifyListeners();
  }
}
