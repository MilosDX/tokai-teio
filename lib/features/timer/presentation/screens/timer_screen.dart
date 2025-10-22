import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:javerage_timer/features/timer/application/timer_bloc.dart';
import 'package:javerage_timer/features/timer/data/repositories/timer_repository_impl.dart';
import 'package:javerage_timer/features/timer/domain/entities/ticker.dart';
import 'package:javerage_timer/features/timer/presentation/widgets/timer_view.dart';

/// The main screen for the timer feature.
///
/// Its primary responsibility is to provide the [TimerBloc] to the widget tree
/// so that descendant widgets, like [TimerView], can access it.
class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimerBloc(
        // Here we compose the dependencies:
        // The BLoC needs a repository, and the repository needs a ticker.
        timerRepository: TimerRepositoryImpl(const Ticker()),
      ),
      child: const TimerView(),
    );
  }
}
