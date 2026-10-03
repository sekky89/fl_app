/// SDK-neutral camera permission states used by native adapters and fixtures.
enum RecognitionPermissionState {
  /// Camera access has not yet been requested.
  notDetermined,

  /// Camera access is allowed.
  granted,

  /// Camera access was refused.
  denied,

  /// Access requires a settings change rather than another prompt.
  permanentlyDenied,

  /// Platform policy prevents camera access.
  restricted,
}
