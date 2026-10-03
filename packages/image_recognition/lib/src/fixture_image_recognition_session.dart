import 'dart:async';

import 'package:image_recognition/src/image_recognition_session.dart';
import 'package:image_recognition/src/recognition_failure.dart';
import 'package:image_recognition/src/recognition_permission_state.dart';
import 'package:image_recognition/src/recognition_result.dart';
import 'package:image_recognition/src/recognition_session_state.dart';

import 'package:meta/meta.dart';

/// Identifies one active run so callbacks from an older native run can be dropped.
@immutable
final class RecognitionRunToken {
  const RecognitionRunToken._(this.value);

  /// Monotonically increasing generation within the owning fixture session.
  final int value;

  @override
  bool operator ==(Object other) => other is RecognitionRunToken && other.value == value;

  @override
  int get hashCode => value.hashCode;
}

/// Deterministic session for Web, unit tests, previews, and contract fixtures.
///
/// Native adapters should apply the same run-token rule: callbacks are accepted
/// only while running and only for the run that registered the callback.
final class FixtureImageRecognitionSession implements ImageRecognitionSession {
  /// Creates a fixture with a configurable initial permission outcome.
  FixtureImageRecognitionSession({
    RecognitionPermissionState initialPermissionState = RecognitionPermissionState.granted,
  }) : _permissionState = initialPermissionState;

  final StreamController<RecognitionSessionState> _states = StreamController.broadcast(sync: true);
  final StreamController<RecognitionResult> _results = StreamController.broadcast(sync: true);
  final StreamController<RecognitionFailure> _failures = StreamController.broadcast(sync: true);
  final StreamController<RecognitionPermissionState> _permissionStates = StreamController.broadcast(sync: true);

  RecognitionSessionState _state = RecognitionSessionState.idle;
  RecognitionPermissionState _permissionState;
  RecognitionRunToken? _activeRunToken;
  int _nextRun = 0;

  @override
  RecognitionSessionState get state => _state;

  @override
  RecognitionPermissionState get permissionState => _permissionState;

  /// Current callback generation, or null while capture is not running.
  RecognitionRunToken? get activeRunToken => _activeRunToken;

  @override
  Stream<RecognitionSessionState> get states => _states.stream;

  @override
  Stream<RecognitionPermissionState> get permissionStates => _permissionStates.stream;

  @override
  Stream<RecognitionResult> get results => _results.stream;

  @override
  Stream<RecognitionFailure> get failures => _failures.stream;

  @override
  Future<void> start() async {
    if (_state == RecognitionSessionState.disposed) {
      throw StateError('Cannot start a disposed image recognition session.');
    }
    if (_state == RecognitionSessionState.running) {
      return;
    }
    if (_permissionState != RecognitionPermissionState.granted) {
      throw const RecognitionFailure(
        kind: RecognitionFailureKind.permissionDenied,
        message: 'Camera permission is not granted.',
      );
    }
    _activeRunToken = RecognitionRunToken._(++_nextRun);
    _transitionTo(RecognitionSessionState.running);
  }

  @override
  Future<RecognitionPermissionState> requestPermission() async => _permissionState;

  /// Emits a changed permission state; updates after disposal are ignored.
  void setPermissionState(RecognitionPermissionState next) {
    if (_state == RecognitionSessionState.disposed) return;
    if (_permissionState == next) return;
    _permissionState = next;
    _permissionStates.add(next);
  }

  @override
  Future<void> pause() async {
    if (_state != RecognitionSessionState.running) return;
    _activeRunToken = null;
    _transitionTo(RecognitionSessionState.paused);
  }

  @override
  Future<void> resume() async {
    if (_state != RecognitionSessionState.paused) return;
    if (_permissionState != RecognitionPermissionState.granted) {
      throw const RecognitionFailure(
        kind: RecognitionFailureKind.permissionDenied,
        message: 'Camera permission is not granted.',
      );
    }
    _activeRunToken = RecognitionRunToken._(++_nextRun);
    _transitionTo(RecognitionSessionState.running);
  }

  @override
  Future<void> stop() async {
    if (_state != RecognitionSessionState.running && _state != RecognitionSessionState.paused) {
      return;
    }
    _activeRunToken = null;
    _transitionTo(RecognitionSessionState.stopped);
  }

  /// Emits a result when [runToken] still identifies the active run.
  ///
  /// Returns false when stopped, disposed, or called by a superseded run.
  bool emitResult(RecognitionResult result, {required RecognitionRunToken runToken}) {
    if (!_accepts(runToken)) {
      return false;
    }
    _results.add(result);
    return true;
  }

  /// Emits a failure when [runToken] still identifies the active run.
  bool emitFailure(RecognitionFailure failure, {required RecognitionRunToken runToken}) {
    if (!_accepts(runToken)) {
      return false;
    }
    _failures.add(failure);
    return true;
  }

  bool _accepts(RecognitionRunToken runToken) {
    final active = _activeRunToken;
    return _state == RecognitionSessionState.running && active != null && runToken == active;
  }

  void _transitionTo(RecognitionSessionState next) {
    _state = next;
    _states.add(next);
  }

  @override
  Future<void> dispose() async {
    if (_state == RecognitionSessionState.disposed) {
      return;
    }
    _activeRunToken = null;
    _transitionTo(RecognitionSessionState.disposed);
    await Future.wait([_states.close(), _results.close(), _failures.close(), _permissionStates.close()]);
  }
}
