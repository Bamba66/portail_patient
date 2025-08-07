import 'dart:math';
import 'package:flutter/material.dart';
import 'package:portail_patient/models/appointment.dart';
import 'package:portail_patient/models/recommandation.dart';
import 'package:portail_patient/services/data_loader.dart';
import 'package:portail_patient/widgets/appointment_card.dart';
import 'package:portail_patient/widgets/health_tip_card.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String prenom = 'Patient';
  Appointment? dernierRdv;
  Recommandation? recommandationDuJour;

  @override
  void initState() {
    super.initState();
    chargerDonnees();
  }

  Future<void> chargerDonnees() async {
    final p = await DataLoader.loadPrenomPatient();
    final rdvs = await DataLoader.loadAppointments();
    final rdvsPasses = rdvs.where((r) => r.statut.toLowerCase() == 'passé').toList();
    rdvsPasses.sort((a, b) => b.date.compareTo(a.date));
    final dernier = rdvsPasses.isNotEmpty ? rdvsPasses.first : null;
    final recommandations = await DataLoader.loadRecommandations();
    final random = Random();
    final rec = recommandations.isNotEmpty ? recommandations[random.nextInt(recommandations.length)] : null;

    setState(() {
      prenom = p;
      dernierRdv = dernier;
      recommandationDuJour = rec;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accueil')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text('Bienvenue, $prenom !', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            const Text('Votre dernier rendez-vous:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            if (dernierRdv != null)
              AppointmentCard(appointment: dernierRdv!)
            else
              const Text('Aucun rendez-vous passé trouvé.', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            const Text('Recommandation santé du jour:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            if (recommandationDuJour != null)
              HealthTipCard(recommandation: recommandationDuJour!)
            else
              const Text('Aucune recommandation disponible.', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),

            // 🔵 Trois boutons d'accès
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                context.go('/rendez-vous');
              },
              child: const Text('Voir mes rendez-vous'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.go('/dossier');
              },
              child: const Text('Accéder à mon dossier médical'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.go('/recommandations');
              },
              child: const Text('Voir les recommandations'),
            ),
          ],
        ),
      ),
    );
  }
}
