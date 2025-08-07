import 'package:flutter/material.dart';

class DossierSection extends StatelessWidget {
  final String title;
  final List<String> items;

  const DossierSection({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...items.map((item) => ListTile(
                  leading: const Icon(Icons.check_circle_outline),
                  title: Text(item),
                )),
          ],
        ),
      ),
    );
  }
}
