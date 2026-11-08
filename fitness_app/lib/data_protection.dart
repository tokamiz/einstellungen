import 'package:flutter/material.dart';

class DataProtection extends StatelessWidget {
  const DataProtection({
    super.key,
    required this.dataProtectionSettings,
    required this.onChanged,
  });

  final Map<String, bool> dataProtectionSettings;
  final void Function(String key, bool? value) onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Datenschutz-Einstellungen',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Divider(thickness: 1),
            for (MapEntry<String, bool> entry in dataProtectionSettings.entries)
              CheckboxListTile(
                title: Text(entry.key),
                value: entry.value,
                onChanged: (value) => onChanged(entry.key, value),
              ),
          ],
        ),
      ),
    );
  }
}
