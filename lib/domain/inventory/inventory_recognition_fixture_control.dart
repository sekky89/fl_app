/// Optional development-only control exposed by a recognition fixture.
///
/// Production recognition sessions do not implement this contract. Keeping the
/// contract SDK-neutral lets the validation UI exercise deterministic events
/// without importing a concrete fixture implementation.
abstract interface class InventoryRecognitionFixtureControl {
  /// Emits a product recognition event when a fixture run is active.
  bool replayProduct({required String eventId, required String productCode, required DateTime capturedAt});

  /// Emits a retryable interruption when a fixture run is active.
  bool replayInterruption();
}
