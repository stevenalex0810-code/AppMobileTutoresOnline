import 'package:app_tutores_online/screens/tutoring/tutoring_screen.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/tutor_model.dart';
import '../../models/rating_model.dart';
import '../../services/rating_service.dart';
class TutorDetailScreen extends StatelessWidget {
  final TutorModel tutor;

  const TutorDetailScreen({super.key, required this.tutor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER
            Stack(
              children: [
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.only(top: 70, bottom: 40),

                  decoration: const BoxDecoration(
                    color: Colors.indigo,

                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40),

                      bottomRight: Radius.circular(40),
                    ),
                  ),

                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 55,

                        backgroundColor: Colors.white,

                        child: const Icon(
                          Icons.person,

                          size: 60,

                          color: Colors.indigo,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        tutor.nombre,

                        style: GoogleFonts.poppins(
                          fontSize: 28,

                          fontWeight: FontWeight.bold,

                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.star, color: Colors.amber),
                          const SizedBox(width: 5),
                          Text(
                            tutor.calificacion.toString(),
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(width: 15),
                          GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                builder: (context) {
                                  return _ResenasBottomSheet(tutorId: tutor.id);
                                }
                              );
                            },
                            child: Text(
                              "Ver Reseñas",
                              style: GoogleFonts.poppins(
                                color: Colors.amber,
                                decoration: TextDecoration.underline,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 10,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(25),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // FORMACIÓN
                  sectionTitle("Formación académica"),

                  const SizedBox(height: 10),

                  infoCard(tutor.formacionAcademica),

                  const SizedBox(height: 25),

                  // EXPERIENCIA
                  sectionTitle("Experiencia"),

                  const SizedBox(height: 10),

                  infoCard(tutor.experiencia),

                  const SizedBox(height: 25),

                  // MATERIAS
                  sectionTitle("Materias"),

                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 10,

                    runSpacing: 10,

                    children: tutor.materias.map<Widget>((materia) {
                      return Chip(
                        label: Text(materia),

                        backgroundColor: Colors.indigo.shade100,
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 25),

                  // PRECIO
                  sectionTitle("Precio por sesión"),

                  const SizedBox(height: 10),

                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(20),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,

                          blurRadius: 8,

                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Text(
                      "\$${tutor.precio.toStringAsFixed(0)} COP",

                      style: GoogleFonts.poppins(
                        fontSize: 24,

                        fontWeight: FontWeight.bold,

                        color: Colors.indigo,
                      ),
                    ),
                  ),

                  // BOTÓN RESERVAR
                  const SizedBox(height: 30),
                  
                  if (context.read<AuthProvider>().rol == "estudiante")
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => TutoringScreen(tutor: tutor),
                            ),
                          );
                        },
                        child: Text(
                          "Reservar Tutoría",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
    );
  }

  Widget infoCard(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Text(text, style: GoogleFonts.poppins(fontSize: 16)),
    );
  }
}

class _ResenasBottomSheet extends StatefulWidget {
  final int tutorId;
  const _ResenasBottomSheet({required this.tutorId});

  @override
  State<_ResenasBottomSheet> createState() => _ResenasBottomSheetState();
}

class _ResenasBottomSheetState extends State<_ResenasBottomSheet> {
  final RatingService ratingService = RatingService();
  List<RatingModel> resenas = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _cargarResenas();
  }

  Future<void> _cargarResenas() async {
    final data = await ratingService.obtenerCalificacionesTutor(widget.tutorId);
    if (mounted) {
      setState(() {
        resenas = data.map((e) => RatingModel.fromJson(e)).toList();
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      padding: const EdgeInsets.all(20),
      height: MediaQuery.of(context).size.height * 0.7,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Reseñas de estudiantes",
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: loading
                ? const Center(child: CircularProgressIndicator())
                : resenas.isEmpty
                    ? const Center(child: Text("Aún no hay reseñas para este tutor."))
                    : ListView.builder(
                        itemCount: resenas.length,
                        itemBuilder: (context, index) {
                          final resena = resenas[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                            child: Padding(
                              padding: const EdgeInsets.all(15),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        resena.estudianteNombre,
                                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                                      ),
                                      Row(
                                        children: [
                                          const Icon(Icons.star, color: Colors.amber, size: 18),
                                          const SizedBox(width: 5),
                                          Text(resena.puntuacion.toString()),
                                        ],
                                      )
                                    ],
                                  ),
                                  if (resena.comentario.isNotEmpty) ...[
                                    const SizedBox(height: 10),
                                    Text(resena.comentario),
                                  ]
                                ],
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
