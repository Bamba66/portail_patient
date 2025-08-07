import 'package:flutter/material.dart';
import 'package:portail_patient/models/recommandation.dart';

class HealthTipCard extends StatelessWidget {
  final Recommandation recommandation;

  const HealthTipCard({super.key, required this.recommandation});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: ListTile(
        leading: const Icon(Icons.health_and_safety),
        title: Text(
          recommandation.titre,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Text("Catégorie : ${recommandation.categorie}"),
      ),
    );
  }
}
