import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import '../../models/tutoring_history_model.dart';

import '../../services/tutoring_service.dart';
import '../../services/payment_service.dart';
import '../../services/rating_service.dart';

class TutoringHistoryScreen extends StatefulWidget {
  const TutoringHistoryScreen({super.key});

  @override
  State<TutoringHistoryScreen> createState() => _TutoringHistoryScreenState();
}

class _TutoringHistoryScreenState extends State<TutoringHistoryScreen> {
  final tutoringService = TutoringService();

  List<TutoringHistoryModel> tutorias = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();

    cargarTutorias();
  }

  Future<void> cargarTutorias() async {
    try {
      final response = await tutoringService.obtenertutorias();

      setState(() {
        tutorias = response;

        loading = false;
      });
    } catch (e) {
      setState(() {
        loading = false;
      });
    }
  }

  Future<void> _mostrarDialogoCalificar(TutoringHistoryModel tutoria) async {
    int calificacion = 5;
    final comentarioController = TextEditingController();

    return showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Calificar Tutor'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('¿Cómo evaluarías la tutoría de ${tutoria.materia}?'),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return IconButton(
                        icon: Icon(
                          index < calificacion ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                          size: 32,
                        ),
                        onPressed: () {
                          setState(() {
                            calificacion = index + 1;
                          });
                        },
                      );
                    }),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: comentarioController,
                    decoration: const InputDecoration(
                      labelText: 'Comentario (opcional)',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  )
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                    onPressed: () async {
                    Navigator.pop(context);
                    try {
                      final success = await RatingService().calificarTutor(
                        tutoriaId: tutoria.id,
                        tutorId: tutoria.tutorId,
                        puntuacion: calificacion,
                        comentario: comentarioController.text,
                      );
                      if (success && mounted) {
                        ScaffoldMessenger.of(this.context).showSnackBar(
                          const SnackBar(content: Text('Calificación enviada exitosamente'))
                        );
                      }
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(this.context).showSnackBar(
                          SnackBar(content: Text('Error: $e'))
                        );
                      }
                    }
                  },
                  child: const Text('Enviar Calificación'),
                ),
              ],
            );
          }
        );
      }
    );
  }

  Future<void> _mostrarDialogoPago(TutoringHistoryModel tutoria) async {
    String metodoPago = 'tarjeta';
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Pagar Tutoría'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Vas a pagar por la tutoría de ${tutoria.materia}.'),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: metodoPago,
                items: ['tarjeta', 'paypal', 'transferencia']
                    .map((m) => DropdownMenuItem(value: m, child: Text(m.toUpperCase())))
                    .toList(),
                onChanged: (v) {
                  if (v != null) metodoPago = v;
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                try {
                  await PaymentService().pagarTutoria(tutoriaId: tutoria.id, metodoPago: metodoPago);
                  cargarTutorias();
                  if (mounted) ScaffoldMessenger.of(this.context).showSnackBar(const SnackBar(content: Text('Pago realizado exitosamente')));
                } catch (e) {
                  if (mounted) ScaffoldMessenger.of(this.context).showSnackBar(SnackBar(content: Text('Error: $e')));
                }
              },
              child: const Text('Confirmar Pago'),
            ),
          ],
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.indigo,

        title: Text(
          "Mis Tutorías",

          style: GoogleFonts.poppins(color: Colors.white),
        ),
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(20),

              itemCount: tutorias.length,

              itemBuilder: (context, index) {
                final tutoria = tutorias[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 20),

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

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Text(
                            tutoria.materia,

                            style: GoogleFonts.poppins(
                              fontSize: 20,

                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Chip(label: Text(tutoria.estado)),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Tutor: ${tutoria.tutorNombre}",

                        style: GoogleFonts.poppins(),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        tutoria.tema,

                        style: GoogleFonts.poppins(color: Colors.grey),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          const Icon(Icons.video_call, size: 18),

                          const SizedBox(width: 5),

                          Text(tutoria.modalidad),

                          const SizedBox(width: 20),

                          const Icon(Icons.schedule, size: 18),

                          const SizedBox(width: 5),

                          Text(tutoria.tipo),
                        ],
                      ),
                      
                      if (tutoria.estado == 'confirmada' || tutoria.estado == 'aceptada') ...[
                        const SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              onPressed: () => _mostrarDialogoCalificar(tutoria),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.amber,
                                foregroundColor: Colors.black,
                              ),
                              child: const Text("Calificar"),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: () => _mostrarDialogoPago(tutoria),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                              ),
                              child: const Text("Pagar"),
                            ),
                          ],
                        )
                      ] else if (tutoria.estado == 'pagada' || tutoria.estado == 'completada') ...[
                        const SizedBox(height: 15),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            onPressed: () => _mostrarDialogoCalificar(tutoria),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.amber,
                              foregroundColor: Colors.black,
                            ),
                            child: const Text("Calificar Tutor"),
                          ),
                        )
                      ],
                    ],
                  ),
                );
              },
            ),
    );
  }
}
