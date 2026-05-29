import 'dart:convert';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;

import '../config/api_config.dart';

import '../models/tutor_model.dart';

class TutorService {
  Future<List<TutorModel>> obtenerTutores() async {
    final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/tutores"));

    final data = jsonDecode(response.body);

    return List<TutorModel>.from(
      data.map((tutor) => TutorModel.fromJson(tutor)),
    );
  }

  Future<List<TutorModel>> buscarTutores(String query) async {
    if (query.isEmpty) return obtenerTutores();
    
    final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/tutores/busqueda?q=$query"));
    
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List<TutorModel>.from(
        data.map((tutor) => TutorModel.fromJson(tutor)),
      );
    } else {
      return [];
    }
  }

  Future<List<String>> obtenerMaterias() async {
    try {
      final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/tutores/materias"));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((e) => e.toString()).toList();
      }
    } catch (e) {
      developer.log(e.toString());
    }
    return [];
  }
}
