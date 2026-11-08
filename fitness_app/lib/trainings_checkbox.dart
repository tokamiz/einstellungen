import 'package:flutter/material.dart';

class TrainingsCheckbox extends StatelessWidget {
  const TrainingsCheckbox({
    super.key,
    required this.checkboxs,
    required this.onChanged,
  });
  final Map<String, bool> checkboxs;
  final void Function(String key, bool? value) onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (MapEntry<String, bool> entry in checkboxs.entries)
          CheckboxListTile(
            title: Text(entry.key),
            value: entry.value,
            onChanged: (value) => onChanged(entry.key, value),
          ),
      ],
    );
  }
}
