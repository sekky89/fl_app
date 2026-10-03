/// Lifecycle state of an image recognition session.
enum RecognitionSessionState {
  /// The session has not started capture.
  idle,

  /// Capture is active and current-run callbacks are accepted.
  running,

  /// Capture is suspended and earlier callbacks are invalidated.
  paused,

  /// Capture ended but the session may start a new run.
  stopped,

  /// Resources are released and the session cannot start again.
  disposed,
}
