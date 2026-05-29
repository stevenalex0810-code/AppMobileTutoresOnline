import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import '../../services/tutor_profile_service.dart';

class TutorProfileSetupScreen extends StatefulWidget {
  const TutorProfileSetupScreen({super.key});

  @override
  State<TutorProfileSetupScreen> createState() =>
      _TutorProfileSetupScreenState();
}

class _TutorProfileSetupScreenState extends State<TutorProfileSetupScreen> {
  final service = TutorProfileService();

  final formacionController = TextEditingController();

  final experienciaController = TextEditingController();

  final nivelController = TextEditingController();

  final precioController = TextEditingController();

  final materiaController = TextEditingController();

  List<Map<String, dynamic>> disponibilidad = [];

  String diaSeleccionado = "1";

  final horaInicioController = TextEditingController();

  final horaFinController = TextEditingController();

  List<String> materias = [];

  String modalidad = "virtual";

  bool loading = false;

  Future<void> guardarPerfil() async {
    if (formacionController.text.trim().isEmpty ||
        experienciaController.text.trim().isEmpty ||
        nivelController.text.trim().isEmpty ||
        precioController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Todos los campos de texto son obligatorios"),
        ),
      );
      return;
    }

    if (materias.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Debes agregar al menos una materia")),
      );
      return;
    }

    if (disponibilidad.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Debes agregar al menos un horario de disponibilidad"),
        ),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      final perfilResponse = await service.actualizarPerfil(
        formacion: formacionController.text,

        experiencia: experienciaController.text,

        nivel: nivelController.text,

        modalidad: modalidad,

        precio: double.parse(precioController.text),
      );

      if (materias.isNotEmpty) {
        await service.actualizarMaterias(materias);
      }

      if (disponibilidad.isNotEmpty) {
        await service.guardarDisponibilidad(disponibilidad);
      }

      setState(() {
        loading = false;
      });

      if (perfilResponse["message"] != null) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Perfil actualizado correctamente")),
        );
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(perfilResponse["error"] ?? "Error inesperado"),
          ),
        );
      }
    } catch (e) {
      setState(() {
        loading = false;
      });

      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  void agregarMateria() {
    if (materiaController.text.trim().isEmpty) {
      return;
    }
    setState(() {
      materias.add(materiaController.text.trim());

      materiaController.clear();
    });
  }

  void agregarDisponibilidad() {
    if (horaInicioController.text.trim().isEmpty ||
        horaFinController.text.trim().isEmpty) {
      return;
    }
    setState(() {
      disponibilidad.add({
        "dia_semana": diaSeleccionado,
        "hora_inicio": horaInicioController.text.trim(),
        "hora_fin": horaFinController.text.trim(),
      });
      horaInicioController.clear();
      horaFinController.clear();
    });
  }

  Future<void> _seleccionarHora(
    BuildContext context,
    TextEditingController controller,
  ) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 8, minute: 0),
    );
    if (picked != null && mounted) {
      setState(() {
        controller.text = picked.format(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.indigo,

        title: Text(
          "Perfil Tutor",

          style: GoogleFonts.poppins(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              "Completa tu perfil profesional",

              style: GoogleFonts.poppins(
                fontSize: 24,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // FORMACIÓN
            TextField(
              controller: formacionController,

              maxLines: 3,

              decoration: InputDecoration(
                labelText: "Formación académica",

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // EXPERIENCIA
            TextField(
              controller: experienciaController,

              maxLines: 4,

              decoration: InputDecoration(
                labelText: "Experiencia",

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // NIVEL
            TextField(
              controller: nivelController,

              decoration: InputDecoration(
                labelText: "Nivel educativo que impartes",

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // PRECIO
            TextField(
              controller: precioController,

              keyboardType: TextInputType.number,

              decoration: InputDecoration(
                labelText: "Precio por sesión",

                prefixText: "\$ ",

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

            const SizedBox(height: 30),
            // MATERIAS
            Text(
              "Materias",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: materiaController,
                    decoration: InputDecoration(
                      hintText: "Agregar materia",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                  ),
                  onPressed: agregarMateria,
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 20),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: materias.map((materia) {
                return Chip(
                  label: Text(materia),
                  deleteIcon: const Icon(Icons.close),
                  onDeleted: () {
                    setState(() {
                      materias.remove(materia);
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 30),

            Text(
              "Disponibilidad",

              style: GoogleFonts.poppins(
                fontSize: 20,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField(
              initialValue: diaSeleccionado,

              items: const [
                DropdownMenuItem(value: "1", child: Text("Lunes")),

                DropdownMenuItem(value: "2", child: Text("Martes")),

                DropdownMenuItem(value: "3", child: Text("Miércoles")),

                DropdownMenuItem(value: "4", child: Text("Jueves")),

                DropdownMenuItem(value: "5", child: Text("Viernes")),

                DropdownMenuItem(value: "6", child: Text("Sábado")),

                DropdownMenuItem(value: "7", child: Text("Domingo")),
              ],

              onChanged: (value) {
                setState(() {
                  diaSeleccionado = value.toString();
                });
              },

              decoration: InputDecoration(
                labelText: "Día",

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: horaInicioController,
              readOnly: true,
              onTap: () => _seleccionarHora(context, horaInicioController),
              decoration: InputDecoration(
                labelText: "Hora inicio",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                prefixIcon: const Icon(Icons.access_time),
              ),
            ),

            const SizedBox(height: 15),

            TextFormField(
              controller: horaFinController,
              readOnly: true,
              onTap: () => _seleccionarHora(context, horaFinController),
              decoration: InputDecoration(
                labelText: "Hora fin",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                prefixIcon: const Icon(Icons.access_time),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: agregarDisponibilidad,

              child: const Text("Agregar Horario"),
            ),

            const SizedBox(height: 20),

            Column(
              children: disponibilidad.map((item) {
                return ListTile(
                  title: Text("Día ${item["dia_semana"]}"),

                  subtitle: Text(
                    "${item["hora_inicio"]} - ${item["hora_fin"]}",
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 15),


            // BOTÓN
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

                onPressed: loading ? null : guardarPerfil,

                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        "Guardar Perfil",

                        style: GoogleFonts.poppins(
                          fontSize: 18,

                          fontWeight: FontWeight.bold,

                          color: Colors.white,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
