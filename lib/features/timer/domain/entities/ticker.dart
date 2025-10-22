class Ticker {
  const Ticker();

  /// Emits a tick every second.
  /// The stream emits integers from 1 up to the requested number of ticks.
  Stream<int> tick() {
    return Stream.periodic(const Duration(seconds: 1), (x) => x + 1);
  }
}
