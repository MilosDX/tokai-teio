import 'package:flutter/material.dart';
import 'package:javerage_timer/features/timer/presentation/widgets/actions_buttons.dart';
import 'package:javerage_timer/features/timer/presentation/widgets/background.dart';
import 'package:javerage_timer/features/timer/presentation/widgets/timer_text.dart';

/// The main view for the timer feature.
///
/// It assembles the background, the timer text, and the action buttons
/// into a cohesive UI. A `LayoutBuilder` is used to create a responsive
/// vertical padding.
class TimerView extends StatelessWidget {
  const TimerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Timer'),
        backgroundColor: const Color(0xFF3C3E69),
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double verticalPadding = constraints.maxHeight * 0.15;
          return Stack(
            children: [
              const Background(),
              Padding(
                padding: EdgeInsets.symmetric(vertical: verticalPadding),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(child: TimerText()),
                    SizedBox(height: 40),
                    ActionsButtons(),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
