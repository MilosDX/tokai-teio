import 'package:javerage_timer/features/timer/domain/entities/ticker.dart';
import 'package:javerage_timer/features/timer/domain/repositories/timer_repository.dart';

/// Concrete implementation of the [TimerRepository].
///
/// This class depends on a [Ticker] instance to provide the stream of ticks,
/// demonstrating dependency injection.
class TimerRepositoryImpl implements TimerRepository {
  final Ticker _ticker;

  const TimerRepositoryImpl(this._ticker);

  @override
  Stream<int> ticker() => _ticker.tick();
}
