import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import '../../models/tutor_model.dart';

import '../../services/tutoring_service.dart';

class TutoringScreen extends StatefulWidget {
  final TutorModel tutor;

  const TutoringScreen({super.key, required this.tutor});

  @override
  State<TutoringScreen> createState() => _TutoringScreenState();
}

class _TutoringScreenState extends State<TutoringScreen> {
  final tutoringService = TutoringService();

  final materiaController = TextEditingController();

  final temaController = TextEditingController();

  String modalidad = "virtual";

  String tipo = "programada";

  bool loading = false;

  Future<void> reservarTutoria() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    setState(() {
      loading = true;
    });

    final response = await tutoringService.crearTutoria(
      tutorId: widget.tutor.id,

      materia: materiaController.text,

      tema: temaController.text,

      modalidad: modalidad,

      tipo: tipo,
    );

    setState(() {
      loading = false;
    });

    if (response["message"] != null) {
      if (!mounted) return;
      messenger.showSnackBar(
        const SnackBar(content: Text("Tutoría reservada correctamente")),
      );

      navigator.pop(context);
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(response["error"] ?? "Error inesperado")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.indigo,

        title: Text(
          "Reservar Tutoría",

          style: GoogleFonts.poppins(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              widget.tutor.nombre,

              style: GoogleFonts.poppins(
                fontSize: 26,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // MATERIA
            TextField(
              controller: materiaController,

              decoration: InputDecoration(
                labelText: "Materia",

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // TEMA
            TextField(
              controller: temaController,

              maxLines: 4,

              decoration: InputDecoration(
                labelText: "Tema específico",

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // MODALIDAD
            DropdownButtonFormField(
              initialValue: modalidad,

              items: const [
                DropdownMenuItem(value: "virtual", child: Text("Virtual")),

                DropdownMenuItem(
                  value: "presencial",
                  child: Text("Presencial"),
                ),
              ],

              onChanged: (value) {
                setState(() {
                  modalidad = value.toString();
                });
              },

              decoration: InputDecoration(
                labelText: "Modalidad",

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // TIPO
            DropdownButtonFormField(
              initialValue: tipo,

              items: const [
                DropdownMenuItem(
                  value: "programada",
                  child: Text("Programada"),
                ),

                DropdownMenuItem(
                  value: "bajo_demanda",
                  child: Text("Bajo demanda"),
                ),
              ],

              onChanged: (value) {
                setState(() {
                  tipo = value.toString();
                });
              },

              decoration: InputDecoration(
                labelText: "Tipo",

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,

              height: 60,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                onPressed: loading ? null : reservarTutoria,

                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        "Confirmar Reserva",

                        style: GoogleFonts.poppins(
                          fontSize: 18,

                          fontWeight: FontWeight.bold,

                          color: Colors.white,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
