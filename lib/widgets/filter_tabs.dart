import 'package:flutter/material.dart';

class FilterTabs extends StatelessWidget {
  final List<String> tabs;
  final String selectedTab;
  final Function(String) onTabSelected;

  const FilterTabs({
    super.key,
    required this.tabs,
    required this.selectedTab,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: tabs.map((tab) {
        final bool isSelected = tab == selectedTab;

        return ChoiceChip(
          label: Text(tab),
          selected: isSelected,
          onSelected: (_) => onTabSelected(tab),
          selectedColor: Colors.blue,
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
        );
      }).toList(),
    );
  }
}
