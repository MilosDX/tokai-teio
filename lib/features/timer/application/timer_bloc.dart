import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:javerage_timer/features/timer/domain/repositories/timer_repository.dart';

part 'timer_event.dart';
part 'timer_state.dart';

/// The core business logic component for the timer feature.
///
/// It handles user actions (events), communicates with the data layer ([TimerRepository]),
/// and emits states that the UI can react to.
class TimerBloc extends Bloc<TimerEvent, TimerState> {
  final TimerRepository _timerRepository;
  StreamSubscription<int>? _tickerSubscription;

  // The default duration for the timer (e.g., 60 seconds).
  static const int _duration = 60;
  int _initialDuration = _duration;

  TimerBloc({required TimerRepository timerRepository})
      : _timerRepository = timerRepository,
        super(const TimerInitial(_duration)) {
    // Register event handlers
    on<TimerStarted>(_onStarted);
    on<TimerTicked>(_onTicked);
    on<TimerPaused>(_onPaused);
    on<TimerResumed>(_onResumed);
    on<TimerReset>(_onReset);
    on<TimerDurationChanged>(_onDurationChanged);
  }

  /// Handles the TimerStarted event: cancels any existing timer,
  /// subscribes to the ticker stream using the stored initial duration,
  /// and emits the first ticking state.
  void _onStarted(TimerStarted event, Emitter<TimerState> emit) {
    final duration = state.duration;
    emit(TimerTicking(duration));
    _tickerSubscription?.cancel();
    _tickerSubscription = _timerRepository
        .ticker()
        .listen((ticks) => add(TimerTicked(duration: duration - ticks)));
  }

  /// Handles the TimerTicked event: emits a new ticking state with the
  /// updated duration. If duration reaches zero, it emits TimerFinished.
  void _onTicked(TimerTicked event, Emitter<TimerState> emit) {
    emit(
      event.duration > 0 ? TimerTicking(event.duration) : const TimerFinished(),
    );
  }

  /// Handles the TimerPaused event: pauses the ticker subscription
  /// and emits a paused state.
  void _onPaused(TimerPaused event, Emitter<TimerState> emit) {
    if (state is TimerTicking) {
      _tickerSubscription?.pause();
      emit(TimerPausedState(state.duration));
    }
  }

  /// Handles the TimerResumed event: resumes the ticker subscription
  /// and emits a ticking state.
  void _onResumed(TimerResumed event, Emitter<TimerState> emit) {
    if (state is TimerPausedState) {
      _tickerSubscription?.resume();
      emit(TimerTicking(state.duration));
    }
  }

  /// Handles the TimerReset event: cancels the ticker subscription
  /// and resets the state to the last known initial duration.
  void _onReset(TimerReset event, Emitter<TimerState> emit) {
    _tickerSubscription?.cancel();
    emit(TimerInitial(_initialDuration));
  }

  /// Handles the TimerDurationChanged event: updates the initial duration.
  void _onDurationChanged(TimerDurationChanged event, Emitter<TimerState> emit) {
    _initialDuration = event.duration;
    emit(TimerInitial(event.duration));
  }

  /// Overridden to cancel the subscription when the BLoC is closed,
  /// preventing memory leaks.
  @override
  Future<void> close() {
    _tickerSubscription?.cancel();
    return super.close();
  }
}
