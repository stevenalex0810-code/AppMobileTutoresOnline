import 'package:app_tutores_online/screens/navigation/main_navigation_screen.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';

import '../../services/auth_service.dart';

import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final correoController = TextEditingController();

  final passwordController = TextEditingController();

  final authService = AuthService();

  bool loading = false;

  Future<void> login() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final authProvider = context.read<AuthProvider>();

    if (correoController.text.isEmpty || passwordController.text.isEmpty) {
      messenger.showSnackBar(
        const SnackBar(content: Text("Completa todos los campos")),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    try {
      final response = await authService.login(
        correo: correoController.text,

        password: passwordController.text,
      );

      setState(() {
        loading = false;
      });

      if (response["token"] != null) {
        final tokenRaw = response["token"];
        if (tokenRaw == null) {
          messenger.showSnackBar(const SnackBar(content: Text('Respuesta inválida del servidor')));
          return;
        }

        final token = tokenRaw.toString();
        final rol = response["rol"]?.toString() ?? 'estudiante';
        final nombre = response["nombre"]?.toString() ?? '';

        if (token.isEmpty) {
          messenger.showSnackBar(const SnackBar(content: Text('Token inválido')));
          return;
        }

        await authProvider.saveToken(token, rol, nombre);

        if (!mounted) return;
        navigator.pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
          (route) => false,
        );
      } else {
        if (!mounted) return;
        messenger.showSnackBar(
          SnackBar(
            content: Text(response["error"] ?? "Credenciales incorrectas"),
          ),
        );
      }
    } catch (e) {
      setState(() {
        loading = false;
      });

      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 40),

              // LOGO
              Center(
                child: Column(
                  children: [
                    Image.asset("assets/images/logo.png", width: 130, semanticLabel: 'Logo TutoresOnline'),

                    const SizedBox(height: 25),

                    Text(
                      "Bienvenido",

                      style: GoogleFonts.poppins(
                        fontSize: 34,

                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "Inicia sesión para continuar",

                      style: GoogleFonts.poppins(
                        fontSize: 15,

                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              // EMAIL
              Text(
                "Correo",

                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: correoController,

                keyboardType: TextInputType.emailAddress,

                decoration: InputDecoration(
                  hintText: "correo@ejemplo.com",

                  prefixIcon: const Icon(Icons.email),

                  filled: true,

                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),

                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // PASSWORD
              Text(
                "Contraseña",

                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: passwordController,

                obscureText: true,

                decoration: InputDecoration(
                  hintText: "********",

                  prefixIcon: const Icon(Icons.lock),

                  filled: true,

                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),

                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // LOGIN BUTTON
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

                  onPressed: loading ? null : login,

                  child: loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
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

              // REGISTER
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(builder: (_) => const RegisterScreen()),
                    );
                  },

                  child: Text(
                    "¿No tienes cuenta? Regístrate",

                    style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
