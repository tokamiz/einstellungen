import 'package:flutter/material.dart';

class UnitsSystem extends StatelessWidget {
  const UnitsSystem({
    super.key,
    required this.units,
    required this.selected,
    required this.onChanged,
  });

  final Map<String, String> units;
  final String selected;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return RadioGroup<String>(
      groupValue: selected,
      onChanged: onChanged,
      child: Row(
        children: [
          for (final entry in units.entries)
            Expanded(
              child: RadioListTile<String>(
                title: Text(entry.key),
                value: entry.value,
              ),
            ),
        ],
      ),
    );
  }
}
