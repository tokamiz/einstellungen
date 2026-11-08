import 'package:flutter/material.dart';

class DisplaySettings extends StatelessWidget {
  const DisplaySettings({
    super.key,
    required this.designs,
    required this.selected,
    required this.onChanged,
  });

  final Map<String, String> designs;
  final String selected;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return RadioGroup(
      groupValue: selected,
      onChanged: onChanged,
      child: Row(
        children: [
          for (final entry in designs.entries)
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
