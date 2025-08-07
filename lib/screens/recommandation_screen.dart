import 'package:flutter/material.dart';
import 'package:portail_patient/models/recommandation.dart';
import 'package:portail_patient/services/data_loader.dart';
import 'package:portail_patient/widgets/health_tip_card.dart';
import 'package:portail_patient/widgets/filter_tabs.dart';

class RecommandationsScreen extends StatefulWidget {
  const RecommandationsScreen({super.key});

  @override
  State<RecommandationsScreen> createState() => _RecommandationsScreenState();
}

class _RecommandationsScreenState extends State<RecommandationsScreen> {
  List<Recommandation> allRecommendations = [];
  List<Recommandation> filteredRecommendations = [];
  String selectedCategory = 'Tous';

  final List<String> categories = ['Tous', 'Sommeil', 'Nutrition', 'Activité physique'];

  @override
  void initState() {
    super.initState();
    chargerRecommandations();
  }

  Future<void> chargerRecommandations() async {
    final recs = await DataLoader.loadRecommandations();
    setState(() {
      allRecommendations = recs;
      appliquerFiltre(selectedCategory);
    });
  }

  void appliquerFiltre(String category) {
    List<Recommandation> filtered;
    if (category == 'Tous') {
      filtered = List.from(allRecommendations);
    } else {
      filtered = allRecommendations.where((r) => r.categorie == category).toList();
    }
    setState(() {
      selectedCategory = category;
      filteredRecommendations = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recommandations Santé'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          FilterTabs(
            tabs: categories,
            selectedTab: selectedCategory,
            onTabSelected: appliquerFiltre,
          ),
          const SizedBox(height: 12),
          Expanded(
            child: filteredRecommendations.isEmpty
                ? const Center(child: Text('Aucune recommandation trouvée.'))
                : ListView.builder(
                    itemCount: filteredRecommendations.length,
                    itemBuilder: (context, index) {
                      return HealthTipCard(recommandation: filteredRecommendations[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
