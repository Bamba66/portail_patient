import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:portail_patient/models/appointment.dart';
import 'package:portail_patient/models/dossier.dart';
import 'package:portail_patient/models/recommandation.dart';

class DataLoader {
  // Charger les rendez-vous depuis rendezvous.json
  static Future<List<Appointment>> loadAppointments() async {
    final String response = await rootBundle.loadString('assets/rendezvous.json');
    final List<dynamic> data = jsonDecode(response);
    return data.map((json) => Appointment.fromJson(json)).toList();
  }

  // Charger le dossier médical depuis dossier.json
  static Future<Dossier> loadDossier() async {
    final String response = await rootBundle.loadString('assets/dossier.json');
    final Map<String, dynamic> data = jsonDecode(response);
    return Dossier.fromJson(data);
  }

  // Charger les recommandations depuis recommandations.json
  static Future<List<Recommandation>> loadRecommandations() async {
    final String response = await rootBundle.loadString('assets/recommandations.json');
    final List<dynamic> data = jsonDecode(response);
    return data.map((json) => Recommandation.fromJson(json)).toList();
  }

  // Charger le prénom du patient depuis patient.json
  static Future<String> loadPrenomPatient() async {
    final String response = await rootBundle.loadString('assets/patient.json');
    final Map<String, dynamic> data = jsonDecode(response);
    return data['prenom'] ?? 'Patient';
  }
}
