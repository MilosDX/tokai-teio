part of 'timer_bloc.dart';

/// Base class for all timer states, containing the current duration.
/// Using a sealed class ensures that the UI handles every possible state.
sealed class TimerState extends Equatable {
  final int duration;

  const TimerState(this.duration);

  @override
  List<Object> get props => [duration];
}

/// The initial state before the timer has started.
final class TimerInitial extends TimerState {
  const TimerInitial(super.duration);

  @override
  String toString() => 'TimerInitial { duration: $duration }';
}

/// The state while the timer is actively ticking down.
final class TimerTicking extends TimerState {
  const TimerTicking(super.duration);

  @override
  String toString() => 'TimerTicking { duration: $duration }';
}

/// The state when the timer is paused.
final class TimerPausedState extends TimerState {
  const TimerPausedState(super.duration);

  @override
  String toString() => 'TimerPausedState { duration: $duration }';
}

/// The state when the timer has completed its countdown.
final class TimerFinished extends TimerState {
  const TimerFinished() : super(0);
}
