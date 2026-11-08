
import 'package:flutter/material.dart';

class TrainingsRadioButton extends StatelessWidget{
  const TrainingsRadioButton({
    super.key,
    required this.buttons,
    required this.selected,
    required this.direction,
    required this.onChanged,
  });

  final Map<String, String> buttons;
  final String selected;
  final Axis direction;
  final ValueChanged<String?> onChanged;

    @override
  Widget build(BuildContext context) {
    return RadioGroup<String>(
      groupValue: selected,
      onChanged: onChanged,
      child: Flex(
        direction: direction,
        children: [
          for (final entry in buttons.entries)
          direction == Axis.horizontal
            ? Expanded(
              child: RadioListTile<String>(
                title: Text(entry.key),
                value: entry.value,
              ),
            ): _tile(entry),
        ],
      ),
    );
  }

    Widget _tile(MapEntry<String, String> entry) {
    return RadioListTile<String>(
      title: Text(entry.key),
      value: entry.value,
    );
  }
}
