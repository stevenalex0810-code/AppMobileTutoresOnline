import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'dart:developer' as developer;

import '../../services/tutoria_service.dart';

class TutorRequestsScreen extends StatefulWidget {
  const TutorRequestsScreen({super.key});

  @override
  State<TutorRequestsScreen> createState() => _TutorRequestsScreenState();
}

class _TutorRequestsScreenState extends State<TutorRequestsScreen> {
  final service = TutoriaService();

  List solicitudes = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();

    cargarSolicitudes();
  }

  Future<void> cargarSolicitudes() async {
    try {
      final response = await service.obtenerSolicitudes();

      setState(() {
        solicitudes = response;

        loading = false;
      });
    } catch (e) {
      setState(() {
        loading = false;
      });

      developer.log(e.toString());
    }
  }

  Future<void> actualizarEstado(int id, String estado) async {
    await service.actualizarEstado(tutoriaId: id, estado: estado);

    cargarSolicitudes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.indigo,

        title: Text(
          "Solicitudes",

          style: GoogleFonts.poppins(color: Colors.white),
        ),
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : solicitudes.isEmpty
          ? Center(
              child: Text("No hay solicitudes", style: GoogleFonts.poppins()),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),

              itemCount: solicitudes.length,

              itemBuilder: (context, index) {
                final solicitud = solicitudes[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 20),

                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(22),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,

                        blurRadius: 8,

                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        solicitud["materia"],
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        "Estudiante: ${solicitud["estudiante_nombre"] ?? 'Desconocido'}",
                        style: GoogleFonts.poppins(
                          color: Colors.indigo,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        solicitud["tema_especifico"],

                        style: GoogleFonts.poppins(),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        solicitud["fecha_hora_programada"],

                        style: GoogleFonts.poppins(color: Colors.grey),
                      ),

                      const SizedBox(height: 20),

                      if (solicitud["estado"] == "solicitada")
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                ),
                                onPressed: () => actualizarEstado(
                                  solicitud["id"],
                                  "confirmada",
                                ),
                                child: const Text(
                                  "Aceptar",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                ),
                                onPressed: () => actualizarEstado(
                                  solicitud["id"],
                                  "cancelada",
                                ),
                                child: const Text(
                                  "Rechazar",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        )
                      else if (solicitud["estado"] == "confirmada")
                        Center(
                          child: Text(
                            "Esperando pago del estudiante...",
                            style: GoogleFonts.poppins(
                              color: Colors.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      else if (solicitud["estado"] == "pagada")
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.indigo,
                            ),
                            onPressed: () =>
                                actualizarEstado(solicitud["id"], "completada"),
                            child: const Text(
                              "Marcar como Completada",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        )
                      else
                        Center(
                          child: Text(
                            "Estado: ${solicitud["estado"].toString().toUpperCase()}",
                            style: GoogleFonts.poppins(
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
