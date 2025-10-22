/// Defines the contract for timer-related data operations.
///
/// This abstract class serves as a boundary between the domain and data layers,
/// allowing for decoupled and testable architecture.
abstract class TimerRepository {
  /// Provides a stream of ticks.
  Stream<int> ticker();
}
