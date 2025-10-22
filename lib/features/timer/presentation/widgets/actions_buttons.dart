import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:javerage_timer/features/timer/application/timer_bloc.dart';

/// A widget that displays the appropriate action buttons (play, pause, reset)
/// based on the current state of the [TimerBloc].
///
/// It uses `BlocBuilder` with a `buildWhen` condition to ensure it only
/// rebuilds when the type of the state changes, not on every tick.
class ActionsButtons extends StatelessWidget {
  const ActionsButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimerBloc, TimerState>(
      // Rebuild if the runtimeType or duration changes.
      buildWhen: (prev, state) =>
          prev.runtimeType != state.runtimeType || prev.duration != state.duration,
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ...switch (state) {
              // Show Play button in the initial state.
              TimerInitial() => [
                  FloatingActionButton(
                    onPressed: () =>
                        context.read<TimerBloc>().add(const TimerStarted()),
                    child: const Icon(Icons.play_arrow),
                  ),
                ],
              // Show Pause and Reset buttons when ticking.
              TimerTicking() => [
                  FloatingActionButton(
                    onPressed: () =>
                        context.read<TimerBloc>().add(const TimerPaused()),
                    child: const Icon(Icons.pause),
                  ),
                  FloatingActionButton(
                    onPressed: () =>
                        context.read<TimerBloc>().add(const TimerReset()),
                    child: const Icon(Icons.replay),
                  ),
                ],
              // Show Resume and Reset buttons when paused.
              TimerPausedState() => [
                  FloatingActionButton(
                    onPressed: () =>
                        context.read<TimerBloc>().add(const TimerResumed()),
                    child: const Icon(Icons.play_arrow),
                  ),
                  FloatingActionButton(
                    onPressed: () =>
                        context.read<TimerBloc>().add(const TimerReset()),
                    child: const Icon(Icons.replay),
                  ),
                ],
              // Show Reset button when finished.
              TimerFinished() => [
                  FloatingActionButton(
                    onPressed: () =>
                        context.read<TimerBloc>().add(const TimerReset()),
                    child: const Icon(Icons.replay),
                  ),
                ]
            }
          ],
        );
      },
    );
  }
}
