import 'package:flutter/material.dart';

class LanguagesMenu extends StatelessWidget {
  const LanguagesMenu({
    super.key,
    required this.languages,
    required this.selectedLanguage,
    required this.onChanged,
  });

  final List<String> languages;
  final String selectedLanguage;
  final void Function(String? value) onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Sprache',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Divider(thickness: 1),
            SizedBox(height: 16),
            DropdownButton<String>(
              value: selectedLanguage,
              itemHeight: 48,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              borderRadius: BorderRadius.circular(8),
              onChanged: onChanged,
              items: languages.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Row(children: [Text(value)]),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
