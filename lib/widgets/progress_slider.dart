import 'package:flutter/material.dart';

class ProgressSlider extends StatelessWidget {
  final double progress;
  final ValueChanged<double> onChanged;

  const ProgressSlider({Key? key, required this.progress, required this.onChanged}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Progresso da música',
      value: '${(progress * 100).round()} por cento',
      slider: true,
      child: Slider(
        value: progress,
        onChanged: onChanged,
        min: 0.0,
        max: 1.0,
        activeColor: Colors.green,
        inactiveColor: Colors.grey,
      ),
    );
  }
}
