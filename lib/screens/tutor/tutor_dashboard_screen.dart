import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';

import '../../services/user_service.dart';

import '../profile/profile_screen.dart';

import 'tutor_profile_setup_screen.dart';

import 'tutor_requests_screen.dart';

import 'tutor_ratings_screen.dart';

class TutorDashboardScreen extends StatefulWidget {
  const TutorDashboardScreen({super.key});

  @override
  State<TutorDashboardScreen> createState() => _TutorDashboardScreenState();
}

class _TutorDashboardScreenState extends State<TutorDashboardScreen> {
  final userService = UserService();
  int? tutorId;

  @override
  void initState() {
    super.initState();
    _cargarTutorId();
  }

  Future<void> _cargarTutorId() async {
    try {
      final perfil = await userService.obtenerPerfilTutor();
      if (mounted) {
        setState(() {
          tutorId = perfil['id'];
        });
      }
    } catch (e) {
      debugPrint('Error al cargar tutor ID: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.indigo,

        elevation: 0,

        title: Text(
          "Panel Principal",

          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,

            color: Colors.white,
          ),
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.person, color: Colors.white),

            onPressed: () {
              Navigator.push(
                context,

                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // ── Saludo compacto ───────────────────────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.indigo,
                  child: Text(
                    (authProvider.nombre?.isNotEmpty ?? false)
                        ? authProvider.nombre![0].toUpperCase()
                        : 'T',
                    style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hola, ${authProvider.nombre ?? ''} 👋',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Panel del tutor',
                        style: GoogleFonts.poppins(
                            fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(24),

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const TutorRequestsScreen(),
                        ),
                      );
                    },

                    child: Container(
                      padding: const EdgeInsets.all(22),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(24),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),

                            blurRadius: 12,

                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),

                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),

                            decoration: BoxDecoration(
                              color: Colors.orange.withValues(alpha: 0.15),

                              borderRadius: BorderRadius.circular(18),
                            ),

                            child: const Icon(
                              Icons.bookmark,

                              color: Colors.orange,

                              size: 32,
                            ),
                          ),

                          const SizedBox(height: 15),

                          Text(
                            "Solicitudes",

                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,

                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 18),

                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(24),

                    onTap: () {
                      if (tutorId != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                TutorRatingsScreen(tutorId: tutorId!),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Cargando información del perfil..."),
                          ),
                        );
                      }
                    },

                    child: Container(
                      padding: const EdgeInsets.all(22),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(24),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),

                            blurRadius: 12,

                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),

                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),

                            decoration: BoxDecoration(
                              color: Colors.amber.withValues(alpha: 0.15),

                              borderRadius: BorderRadius.circular(18),
                            ),

                            child: const Icon(
                              Icons.star,

                              color: Colors.amber,

                              size: 32,
                            ),
                          ),

                          const SizedBox(height: 15),

                          Text(
                            "Calificación",

                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,

                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 35),

            Text(
              "Acciones Rápidas",

              style: GoogleFonts.poppins(
                fontSize: 26,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),
            InkWell(
              borderRadius: BorderRadius.circular(24),

              onTap: () {
                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) => const TutorRequestsScreen(),
                  ),
                );
              },

              child: Container(
                margin: const EdgeInsets.only(bottom: 20),

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: const Color(0xFFF3EEF7),

                  borderRadius: BorderRadius.circular(24),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),

                      blurRadius: 10,

                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: Colors.indigo.withValues(alpha: 0.12),

                        borderRadius: BorderRadius.circular(18),
                      ),

                      child: const Icon(
                        Icons.list_alt,

                        color: Colors.indigo,

                        size: 28,
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Ver mis Solicitudes",

                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,

                              fontSize: 18,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            "Revisa quién quiere una tutoría contigo",

                            style: GoogleFonts.poppins(color: Colors.grey[700]),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.chevron_right,

                      size: 30,

                      color: Colors.black54,
                    ),
                  ],
                ),
              ),
            ),

            InkWell(
              borderRadius: BorderRadius.circular(24),

              onTap: () {
                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) => const TutorProfileSetupScreen(),
                  ),
                );
              },

              child: Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: const Color(0xFFF3EEF7),

                  borderRadius: BorderRadius.circular(24),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),

                      blurRadius: 10,

                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: Colors.indigo.withValues(alpha: 0.12),

                        borderRadius: BorderRadius.circular(18),
                      ),

                      child: const Icon(
                        Icons.settings,

                        color: Colors.indigo,

                        size: 28,
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Configurar Perfil",

                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,

                              fontSize: 18,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            "Actualiza tus materias y horarios",

                            style: GoogleFonts.poppins(color: Colors.grey[700]),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.chevron_right,

                      size: 30,

                      color: Colors.black54,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
