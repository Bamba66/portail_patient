import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portail_patient/screens/appointment_screen.dart';
import 'package:portail_patient/screens/dossier_screen.dart';
import 'package:portail_patient/screens/home_screen.dart';
import 'package:portail_patient/screens/recommandation_screen.dart';

void main() {
  runApp(const PortailPatientApp());
}

class PortailPatientApp extends StatelessWidget {
  const PortailPatientApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/rendez-vous',
          builder: (context, state) => const AppointmentsScreen(),
        ),
        GoRoute(
          path: '/dossier',
          builder: (context, state) => const DossierScreen(),
        ),
        GoRoute(
          path: '/recommandations',
          builder: (context, state) => const RecommandationsScreen(),
        ),
      ],
    );

    return MaterialApp.router(
      title: 'Portail Patient',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}