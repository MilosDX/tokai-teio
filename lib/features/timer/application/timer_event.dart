part of 'timer_bloc.dart';

/// Base class for all timer-related events.
/// Using a sealed class allows the compiler to ensure all event subtypes are handled.
sealed class TimerEvent extends Equatable {
  const TimerEvent();

  @override
  List<Object> get props => [];
}

/// Event dispatched when the timer is started.
final class TimerStarted extends TimerEvent {
  const TimerStarted();
}

/// Internal event dispatched by the ticker stream on each tick.
final class TimerTicked extends TimerEvent {
  final int duration;

  const TimerTicked({required this.duration});

  @override
  List<Object> get props => [duration];
}

/// Event dispatched when the timer is paused.
final class TimerPaused extends TimerEvent {
  const TimerPaused();
}

/// Event dispatched when the timer is resumed from a paused state.
final class TimerResumed extends TimerEvent {
  const TimerResumed();
}

/// Event dispatched when the timer is reset to its initial state.
final class TimerReset extends TimerEvent {
  const TimerReset();
}

/// Event dispatched when the user changes the initial duration.
final class TimerDurationChanged extends TimerEvent {
  final int duration;

  const TimerDurationChanged({required this.duration});
}
