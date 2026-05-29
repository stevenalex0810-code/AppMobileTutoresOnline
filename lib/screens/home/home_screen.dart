import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:provider/provider.dart';

import '../../models/tutor_model.dart';

import '../../models/user_model.dart';

import '../../providers/auth_provider.dart';

import '../../services/tutor_service.dart';

import '../../services/user_service.dart';

import '../profile/profile_screen.dart';

import '../tutor/tutor_detail_screen.dart';

import '../tutor/tutor_profile_setup_screen.dart';

import '../tutoring/tutoring_history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final tutorService = TutorService();

  final userService = UserService();

  List<TutorModel> tutores = [];

  List<String> materiasDisponibles = [];

  String categoriaSeleccionada = "Todas";

  UserModel? usuario;

  bool loading = true;

  @override
  void initState() {
    super.initState();

    cargarUsuario();

    cargarTutores();
  }

  Future<void> cargarUsuario() async {
    try {
      final data = await userService.obtenerUsuario();
      if (mounted) {
        setState(() {
          usuario = data;
        });
      }
    } catch (e) {
      debugPrint('cargarUsuario error: $e');
    }
  }

  Future<void> cargarTutores() async {
    try {
      final response = await tutorService.obtenerTutores();
      final materias = await tutorService.obtenerMaterias();

      if (!mounted) return;
      setState(() {
        tutores = response;
        materiasDisponibles = materias;

        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        loading = false;
      });

      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // ── HEADER ──────────────────────────────────────────────
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Avatar con inicial — tap → perfil
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ProfileScreen()),
                    ),
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.indigo,
                      child: Text(
                        usuario?.nombre.isNotEmpty == true
                            ? usuario!.nombre[0].toUpperCase()
                            : (authProvider.nombre?.isNotEmpty == true
                                ? authProvider.nombre![0].toUpperCase()
                                : '?'),
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Saludo con nombre completo
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hola, ${usuario?.nombre ?? authProvider.nombre ?? ''} 👋',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          authProvider.rol == "tutor"
                              ? "Gestiona tus tutorías"
                              : "Encuentra el tutor ideal",
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // ESTUDIANTE
              if (authProvider.rol != "tutor") ...[
                // SEARCH
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(18),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,

                        blurRadius: 10,

                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),

                  child: TextField(
                    onSubmitted: (value) async {
                      setState(() => loading = true);
                      try {
                        final response = await tutorService.buscarTutores(
                          value,
                        );
                        if (mounted) {
                          setState(() {
                            tutores = response;
                            loading = false;
                          });
                        }
                      } catch (e) {
                        if (mounted) {
                          setState(() => loading = false);
                        }
                      }
                    },
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      icon: Icon(Icons.search),
                      hintText: "Buscar tutores o materias",
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // CATEGORÍAS
                Text(
                  "Categorías",

                  style: GoogleFonts.poppins(
                    fontSize: 22,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  height: 48,
                  child: materiasDisponibles.isEmpty
                      ? const Center(
                          child: Text("No hay categorías disponibles"),
                        )
                      : ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: materiasDisponibles.length + 1,
                          itemBuilder: (context, index) {
                            final esTodas = index == 0;
                            final materia = esTodas
                                ? "Todas"
                                : materiasDisponibles[index - 1];
                            final seleccionada =
                                categoriaSeleccionada == materia;

                            return GestureDetector(
                              onTap: () async {
                                setState(() {
                                  categoriaSeleccionada = materia;
                                  loading = true;
                                });
                                try {
                                  final response = esTodas
                                      ? await tutorService.obtenerTutores()
                                      : await tutorService
                                          .buscarTutores(materia);
                                  if (mounted) {
                                    setState(() {
                                      tutores = response;
                                      loading = false;
                                    });
                                  }
                                } catch (e) {
                                  if (mounted) {
                                    setState(() => loading = false);
                                  }
                                }
                              },
                              child: Container(
                                margin: const EdgeInsets.only(right: 10),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 10),
                                decoration: BoxDecoration(
                                  color: seleccionada
                                      ? Colors.indigo
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(24),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black
                                          .withValues(alpha: 0.07),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _iconForMateria(materia),
                                      size: 16,
                                      color: seleccionada
                                          ? Colors.white
                                          : Colors.indigo,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      materia,
                                      style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: seleccionada
                                            ? Colors.white
                                            : Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),

                const SizedBox(height: 30),

                // TUTORES
                Text(
                  "Tutores destacados",

                  style: GoogleFonts.poppins(
                    fontSize: 22,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                loading
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.builder(
                        shrinkWrap: true,

                        physics: const NeverScrollableScrollPhysics(),

                        itemCount: tutores.length,

                        itemBuilder: (context, index) {
                          final tutor = tutores[index];

                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (_) =>
                                      TutorDetailScreen(tutor: tutor),
                                ),
                              );
                            },

                            child: tutorCard(
                              tutor.nombre,

                              tutor.materias.join(", "),

                              tutor.calificacion.toString(),
                            ),
                          );
                        },
                      ),
              ],

              // TUTOR
              if (authProvider.rol == "tutor") ...[
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(25),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.indigo, Color(0xFF5C6BC0)],
                    ),

                    borderRadius: BorderRadius.circular(25),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        "Panel Tutor",

                        style: GoogleFonts.poppins(
                          fontSize: 26,

                          fontWeight: FontWeight.bold,

                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Configura tu perfil y administra tus tutorías",

                        style: GoogleFonts.poppins(color: Colors.white70),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                quickActionCard(
                  Icons.person,

                  "Configurar Perfil",

                  "Actualiza tu información profesional",

                  () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) => const TutorProfileSetupScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),

                quickActionCard(
                  Icons.calendar_month,

                  "Mis Tutorías",

                  "Gestiona tus clases y estudiantes",

                  () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) => const TutoringHistoryScreen(),
                      ),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget categoryCard(IconData icon, String title, Color color) {
    return Container(
      width: 120,

      margin: const EdgeInsets.only(right: 15),

      decoration: BoxDecoration(
        color: color,

        borderRadius: BorderRadius.circular(22),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Icon(icon, size: 40, color: Colors.white),

          const SizedBox(height: 10),

          Text(
            title,

            textAlign: TextAlign.center,

            style: GoogleFonts.poppins(
              color: Colors.white,

              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget tutorCard(String nombre, String materias, String rating) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),

      padding: const EdgeInsets.all(18),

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

      child: Row(
        children: [
          CircleAvatar(
            radius: 30,

            backgroundColor: Colors.indigo,

            child: Text(
              nombre[0],

              style: GoogleFonts.poppins(
                color: Colors.white,

                fontWeight: FontWeight.bold,

                fontSize: 24,
              ),
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  nombre,

                  style: GoogleFonts.poppins(
                    fontSize: 18,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(materias, style: GoogleFonts.poppins(color: Colors.grey)),
              ],
            ),
          ),

          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber),

              const SizedBox(width: 5),

              Text(
                rating,

                style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget quickActionCard(
    IconData icon,

    String title,

    String subtitle,

    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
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

        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: Colors.indigo.withValues(alpha: 0.1),

                borderRadius: BorderRadius.circular(15),
              ),

              child: Icon(icon, color: Colors.indigo),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    title,

                    style: GoogleFonts.poppins(
                      fontSize: 18,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    subtitle,

                    style: GoogleFonts.poppins(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const Icon(Icons.arrow_forward_ios),
          ],
        ),
      ),
    );
  }

  IconData _iconForMateria(String materia) {
    switch (materia.toLowerCase()) {
      case "matemáticas":
      case "matematicas":
        return Icons.calculate;
      case "programación":
      case "programacion":
        return Icons.code;
      case "inglés":
      case "ingles":
        return Icons.language;
      case "ciencias":
      case "física":
      case "fisica":
      case "química":
      case "quimica":
        return Icons.science;
      case "todas":
        return Icons.all_inclusive;
      default:
        return Icons.school;
    }
  }
}
