import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:intl/intl.dart';

import '../../models/tutor_model.dart';

import '../../services/tutoria_service.dart';

class TutorBookingScreen extends StatefulWidget {
  final TutorModel tutor;

  const TutorBookingScreen({super.key, required this.tutor});

  @override
  State<TutorBookingScreen> createState() => _TutorBookingScreenState();
}

class _TutorBookingScreenState extends State<TutorBookingScreen> {
  final temaController = TextEditingController();

  final materiaController = TextEditingController();

  final service = TutoriaService();

  DateTime? fechaSeleccionada;

  TimeOfDay? horaSeleccionada;

  String modalidad = "virtual";

  bool loading = false;

  Future<void> seleccionarFecha() async {
    final fecha = await showDatePicker(
      context: context,

      firstDate: DateTime.now(),

      lastDate: DateTime(2030),

      initialDate: DateTime.now(),
    );

    if (fecha != null) {
      setState(() {
        fechaSeleccionada = fecha;
      });
    }
  }

  Future<void> seleccionarHora() async {
    final hora = await showTimePicker(
      context: context,

      initialTime: TimeOfDay.now(),
    );

    if (hora != null) {
      setState(() {
        horaSeleccionada = hora;
      });
    }
  }

  Future<void> reservarTutoria() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    if (fechaSeleccionada == null || horaSeleccionada == null) {
      messenger.showSnackBar(const SnackBar(content: Text("Selecciona fecha y hora")));

      return;
    }

    setState(() {
      loading = true;
    });

    final fechaCompleta = DateTime(
      fechaSeleccionada!.year,

      fechaSeleccionada!.month,

      fechaSeleccionada!.day,

      horaSeleccionada!.hour,

      horaSeleccionada!.minute,
    );

    final fechaFormateada = DateFormat(
      "yyyy-MM-dd HH:mm:ss",
    ).format(fechaCompleta);

    final response = await service.crearTutoria(
      tutorId: widget.tutor.id,

      materia: materiaController.text,

      tema: temaController.text,

      fechaHora: fechaFormateada,

      modalidad: modalidad,
    );

    setState(() {
      loading = false;
    });

      if (response["message"] != null) {
        if (!mounted) return;
        messenger.showSnackBar(
          const SnackBar(content: Text("Tutoría solicitada correctamente")),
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
          widget.tutor.nombre,

          style: GoogleFonts.poppins(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              "Solicitar Tutoría",

              style: GoogleFonts.poppins(
                fontSize: 28,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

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

            TextField(
              controller: temaController,

              maxLines: 4,

              decoration: InputDecoration(
                labelText: "Describe lo que necesitas",

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 20),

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

            const SizedBox(height: 30),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: seleccionarFecha,

                    icon: const Icon(Icons.calendar_month),

                    label: Text(
                      fechaSeleccionada == null
                          ? "Fecha"
                          : DateFormat("dd/MM/yyyy").format(fechaSeleccionada!),
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: seleccionarHora,

                    icon: const Icon(Icons.access_time),

                    label: Text(
                      horaSeleccionada == null
                          ? "Hora"
                          : horaSeleccionada!.format(context),
                    ),
                  ),
                ),
              ],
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
                        "Solicitar Tutoría",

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
