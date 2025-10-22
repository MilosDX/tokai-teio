import 'package:flutter/material.dart';
import 'package:javerage_timer/features/timer/presentation/widgets/custom_waves.dart';

/// A simple widget that returns the animated wave background.
///
/// This helps in keeping the main UI tree clean by abstracting away the
/// background implementation.
class Background extends StatelessWidget {
  const Background({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomWaves();
  }
}
