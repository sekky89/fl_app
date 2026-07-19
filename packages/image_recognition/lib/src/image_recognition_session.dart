import 'recognition_failure.dart';
import 'recognition_permission_state.dart';
import 'recognition_result.dart';
import 'recognition_session_state.dart';

/// Owns one image-recognition lifecycle without exposing native SDK types.
abstract interface class ImageRecognitionSession {
  RecognitionSessionState get state;

  RecognitionPermissionState get permissionState;

  /// State transitions after subscription. Read [state] for the current value.
  Stream<RecognitionSessionState> get states;

  Stream<RecognitionPermissionState> get permissionStates;

  Stream<RecognitionResult> get results;

  Stream<RecognitionFailure> get failures;

  /// Starts recognition. Calling while already running is a no-op.
  ///
  /// Starting a disposed session throws [StateError].
  Future<void> start();

  Future<RecognitionPermissionState> requestPermission();

  /// Suspends capture and invalidates callbacks from the previous native run.
  Future<void> pause();

  /// Resumes a paused session with a new callback generation.
  Future<void> resume();

  /// Stops recognition. Calling while stopped, idle, or disposed is a no-op.
  Future<void> stop();

  /// Permanently releases the session. Calling more than once is a no-op.
  Future<void> dispose();
}
