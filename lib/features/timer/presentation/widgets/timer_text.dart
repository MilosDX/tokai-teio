import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:javerage_timer/features/timer/application/timer_bloc.dart';

/// Displays the remaining time and allows changing it when the timer is idle.
class TimerText extends StatelessWidget {
  const TimerText({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TimerBloc>().state;
    final duration = state.duration;

    final minutesStr =
        ((duration / 60) % 60).floor().toString().padLeft(2, '0');
    final secondsStr = (duration % 60).floor().toString().padLeft(2, '0');

    return InkWell(
      onTap: state is TimerInitial
          ? () => _showDurationPicker(context, duration)
          : null,
      child: Text(
        '$minutesStr:$secondsStr',
        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  /// Shows a dialog to let the user pick a new duration in seconds.
  Future<void> _showDurationPicker(BuildContext context, int initialDuration) async {
    final bloc = context.read<TimerBloc>();
    final newDurationInSeconds = await showDialog<int>(
      context: context,
      builder: (ctx) {
        final controller = TextEditingController(text: (initialDuration).toString());
        return AlertDialog(
          title: const Text('Set Duration (in seconds)'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Seconds'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                final seconds = int.tryParse(controller.text);
                if (seconds != null && seconds > 0) {
                  Navigator.of(ctx).pop(seconds);
                }
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );

    if (newDurationInSeconds != null) {
      bloc.add(TimerDurationChanged(duration: newDurationInSeconds));
    }
  }
}
