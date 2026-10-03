import 'package:image_recognition/src/recognition_failure.dart';
import 'package:image_recognition/src/recognition_permission_state.dart';
import 'package:image_recognition/src/recognition_result.dart';
import 'package:image_recognition/src/recognition_session_state.dart';

/// Owns one image-recognition lifecycle without exposing native SDK types.
abstract interface class ImageRecognitionSession {
  /// Current lifecycle state, including before any stream subscription.
  RecognitionSessionState get state;

  /// Last known camera permission outcome.
  RecognitionPermissionState get permissionState;

  /// State transitions after subscription. Read [state] for the current value.
  Stream<RecognitionSessionState> get states;

  /// Permission changes after subscription; read [permissionState] initially.
  Stream<RecognitionPermissionState> get permissionStates;

  /// Results accepted from the current run, without replaying older frames.
  Stream<RecognitionResult> get results;

  /// Asynchronous failures translated from the adapter into typed categories.
  Stream<RecognitionFailure> get failures;

  /// Starts recognition. Calling while already running is a no-op.
  ///
  /// Starting a disposed session throws [StateError].
  Future<void> start();

  /// Requests camera access and returns the resulting permission state.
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
