import 'package:flutter/material.dart';
import 'package:portail_patient/models/appointment.dart';

class AppointmentCard extends StatelessWidget {
  final Appointment appointment;

  const AppointmentCard({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    final bool isPast = appointment.statut.toLowerCase() == "passé";

    return Card(
      color: isPast ? Colors.grey[200] : Colors.white,
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              appointment.medecin,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text("Spécialité : ${appointment.specialite}"),
            Text("Date : ${appointment.date}"),
            Text("Lieu : ${appointment.lieu}"),
            const SizedBox(height: 6),
            Chip(
              label: Text(
                appointment.statut.toUpperCase(),
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: isPast ? Colors.grey : Colors.green,
            )
          ],
        ),
      ),
    );
  }
}
