import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import '../auth/login_screen.dart';

import '../auth/register_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: Padding(
        padding: const EdgeInsets.all(30),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Image.asset("assets/images/logo.png", width: 180),

            const SizedBox(height: 40),

            Text(
              "Bienvenido a TutoresOnline",

              textAlign: TextAlign.center,

              style: GoogleFonts.poppins(
                fontSize: 30,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Aprende con los mejores tutores en cualquier momento",

              textAlign: TextAlign.center,

              style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 50),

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

                onPressed: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },

                child: Text(
                  "Iniciar Sesión",

                  style: GoogleFonts.poppins(
                    fontSize: 18,

                    fontWeight: FontWeight.bold,

                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,

              height: 60,

              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                  );
                },

                child: Text(
                  "Crear Cuenta",

                  style: GoogleFonts.poppins(
                    fontSize: 18,

                    fontWeight: FontWeight.bold,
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
