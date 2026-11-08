import 'package:flutter/material.dart';

class FontSizeSlider extends StatelessWidget {
  const FontSizeSlider({
    super.key,
    required this.currentFontSize,
    required this.divisionsSize,
    required this.minValue,
    required this.maxValue,
    required this.onChanged,
  });

  final double currentFontSize;
  final int divisionsSize;
  final double minValue;
  final double maxValue;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Slider(
      value: currentFontSize.toDouble(),
      min: minValue,
      max: maxValue,
      divisions: divisionsSize,
      onChanged: onChanged,
      label: currentFontSize.round().toString(),
    );
  }
}
