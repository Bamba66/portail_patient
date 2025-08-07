import 'package:flutter/material.dart';
import 'package:portail_patient/models/dossier.dart';
import 'package:portail_patient/services/data_loader.dart';
import 'package:portail_patient/widgets/dossier_section.dart';

class DossierScreen extends StatefulWidget {
  const DossierScreen({super.key});

  @override
  State<DossierScreen> createState() => _DossierScreenState();
}

class _DossierScreenState extends State<DossierScreen> {
  Dossier? dossier;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    chargerDossier();
  }

  Future<void> chargerDossier() async {
    final d = await DataLoader.loadDossier();
    setState(() {
      dossier = d;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dossier Médical'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : dossier == null
              ? const Center(child: Text('Dossier médical non disponible.'))
              : ListView(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  children: [
                    DossierSection(title: 'Antécédents médicaux', items: dossier!.antecedents),
                    DossierSection(title: 'Allergies', items: dossier!.allergies),
                    DossierSection(title: 'Traitements en cours', items: dossier!.traitements),
                  ],
                ),
    );
  }
}
