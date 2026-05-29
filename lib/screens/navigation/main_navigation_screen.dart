import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';

import '../home/home_screen.dart';
import '../tutor/tutor_dashboard_screen.dart';
import '../tutoring/tutoring_history_screen.dart';
import '../tutor/tutor_requests_screen.dart';
import '../notifications/notifications_screen.dart';
import '../payments/payments_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    final isTutor = authProvider.rol == "tutor";

    final screens = isTutor
        ? [
            const TutorDashboardScreen(),
            const TutorRequestsScreen(),
            const PaymentsScreen(),
            const NotificationsScreen(),
          ]
        : [
            const HomeScreen(),
            const TutoringHistoryScreen(),
            const PaymentsScreen(),
            const NotificationsScreen(),
          ];

    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: isTutor
            ? const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.dashboard),
                  label: "Panel",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.school),
                  label: "Solicitudes",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.payments),
                  label: "Pagos",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.notifications),
                  label: "Notificaciones",
                ),
              ]
            : const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: "Inicio",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.school),
                  label: "Tutorías",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.payments),
                  label: "Pagos",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.notifications),
                  label: "Notificaciones",
                ),
              ],
      ),
    );
  }
}
