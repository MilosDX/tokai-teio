import 'package:flutter/material.dart';
import 'package:wave/config.dart';
import 'package:wave/wave.dart';

/// A reusable widget that displays a beautiful, animated wave background.
class CustomWaves extends StatelessWidget {
  const CustomWaves({super.key});

  @override
  Widget build(BuildContext context) {
    return WaveWidget(
      config: CustomConfig(
        gradients: [
          [const Color(0xFF484A7E), const Color(0xFF3C3E69)],
          [const Color(0xFF484A7E).withOpacity(0.6), const Color(0xFF3C3E69).withOpacity(0.6)],
          [const Color(0xFF484A7E).withOpacity(0.4), const Color(0xFF3C3E69).withOpacity(0.4)],
          [const Color(0xFF484A7E).withOpacity(0.2), const Color(0xFF3C3E69).withOpacity(0.2)],
        ],
        durations: [35000, 19440, 10800, 6000],
        heightPercentages: [0.20, 0.23, 0.25, 0.30],
        blur: const MaskFilter.blur(BlurStyle.solid, 10),
        gradientBegin: Alignment.bottomLeft,
        gradientEnd: Alignment.topRight,
      ),
      waveAmplitude: 0,
      size: const Size(
        double.infinity,
        double.infinity,
      ),
    );
  }
}
