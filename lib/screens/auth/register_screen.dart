import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import '../../services/auth_service.dart';

import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nombreController = TextEditingController();

  final correoController = TextEditingController();

  final passwordController = TextEditingController();

  String rol = "estudiante";
  final authService = AuthService();
  bool loading = false;
  Future<void> register() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    setState(() {
      loading = true;
    });

    final response = await authService.register(
      nombre: nombreController.text,

      correo: correoController.text,

      password: passwordController.text,

      rol: rol,
    );

    setState(() {
      loading = false;
    });

    if (response["message"] != null) {
      if (!mounted) return;
      messenger.showSnackBar(
        const SnackBar(content: Text("Usuario registrado correctamente")),
      );

      navigator.pushReplacement(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    } else {
      if (!mounted) return;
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
          "Crear Cuenta",

          style: GoogleFonts.poppins(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),

        child: Column(
          children: [
            const SizedBox(height: 20),

            Image.asset("assets/images/logo.png", width: 120, semanticLabel: 'Logo TutoresOnline'),

            const SizedBox(height: 30),

            TextField(
              controller: nombreController,

              decoration: InputDecoration(
                labelText: "Nombre",

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: correoController,

              decoration: InputDecoration(
                labelText: "Correo",

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: passwordController,

              obscureText: true,

              decoration: InputDecoration(
                labelText: "Contraseña",

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField(
              initialValue: rol,

              items: const [
                DropdownMenuItem(
                  value: "estudiante",
                  child: Text("Estudiante"),
                ),

                DropdownMenuItem(value: "tutor", child: Text("Tutor")),
              ],

              onChanged: (value) {
                setState(() {
                  rol = value.toString();
                });
              },

              decoration: InputDecoration(
                labelText: "Rol",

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
                onPressed: loading ? null : register,
                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        "Registrarme",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: Text(
                "¿Ya tienes cuenta? Inicia sesión",

                style: GoogleFonts.poppins(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
