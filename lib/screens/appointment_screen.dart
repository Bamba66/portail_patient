import 'package:flutter/material.dart';
import 'package:portail_patient/models/appointment.dart';
import 'package:portail_patient/services/data_loader.dart';
import 'package:portail_patient/widgets/appointment_card.dart';
import 'package:portail_patient/widgets/filter_tabs.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  List<Appointment> allAppointments = [];
  List<Appointment> filteredAppointments = [];
  String filter = 'Tous';

  final List<String> filters = ['Tous', 'À venir', 'Passés'];

  @override
  void initState() {
    super.initState();
    chargerRendezVous();
  }

  Future<void> chargerRendezVous() async {
    final rdvs = await DataLoader.loadAppointments();
    setState(() {
      allAppointments = rdvs;
      appliquerFiltre(filter);
    });
  }

  void appliquerFiltre(String newFilter) {
    List<Appointment> filtered;
    if (newFilter == 'À venir') {
      filtered = allAppointments.where((a) => a.statut.toLowerCase() == 'à venir').toList();
    } else if (newFilter == 'Passés') {
      filtered = allAppointments.where((a) => a.statut.toLowerCase() == 'passé').toList();
    } else {
      filtered = List.from(allAppointments);
    }

    setState(() {
      filter = newFilter;
      filteredAppointments = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes rendez-vous'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          FilterTabs(
            tabs: filters,
            selectedTab: filter,
            onTabSelected: appliquerFiltre,
          ),
          const SizedBox(height: 12),
          Expanded(
            child: filteredAppointments.isEmpty
                ? const Center(child: Text('Aucun rendez-vous trouvé.'))
                : ListView.builder(
                    itemCount: filteredAppointments.length,
                    itemBuilder: (context, index) {
                      return AppointmentCard(appointment: filteredAppointments[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
