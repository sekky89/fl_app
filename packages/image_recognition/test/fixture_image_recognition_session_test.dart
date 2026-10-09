import 'package:image_recognition/image_recognition.dart';
import 'package:test/test.dart';

void main() {
  late FixtureImageRecognitionSession session;

  setUp(() => session = FixtureImageRecognitionSession());

  tearDown(() => session.dispose());

  test('starts once and reports the running transition', () async {
    final states = <RecognitionSessionState>[];
    final subscription = session.states.listen(states.add);

    await session.start();
    final firstToken = session.activeRunToken;
    await session.start();

    expect(session.state, RecognitionSessionState.running);
    expect(firstToken, isNotNull);
    expect(session.activeRunToken, firstToken);
    expect(states, [RecognitionSessionState.running]);
    await subscription.cancel();
  });

  test('emits immutable results for the active run', () async {
    final sourceValues = [const RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: 'A-001')];
    final result = RecognitionResult(
      id: 'result-1',
      capturedAt: DateTime.parse('2026-07-20T12:00:00+09:00'),
      values: sourceValues,
    );
    final received = <RecognitionResult>[];
    final subscription = session.results.listen(received.add);
    await session.start();

    expect(session.emitResult(result, runToken: session.activeRunToken!), isTrue);
    sourceValues.add(const RecognitionValue(kind: RecognitionValueKind.text, text: 'late mutation'));

    expect(received, [result]);
    expect(result.capturedAt, DateTime.parse('2026-07-20T03:00:00Z'));
    expect(result.values, hasLength(1));
    expect(
      () => result.values.add(const RecognitionValue(kind: RecognitionValueKind.text, text: 'x')),
      throwsUnsupportedError,
    );
    final replacementValues = [const RecognitionValue(kind: RecognitionValueKind.text, text: 'replacement')];
    final copied = result.copyWith(capturedAt: DateTime.parse('2026-07-21T12:00:00+09:00'), values: replacementValues);
    replacementValues.clear();
    expect(copied.capturedAt, DateTime.parse('2026-07-21T03:00:00Z'));
    expect(copied.values, [const RecognitionValue(kind: RecognitionValueKind.text, text: 'replacement')]);
    expect(copied.values.clear, throwsUnsupportedError);
    await subscription.cancel();
  });

  test('stop is idempotent and suppresses results', () async {
    final states = <RecognitionSessionState>[];
    final results = <RecognitionResult>[];
    final stateSubscription = session.states.listen(states.add);
    final resultSubscription = session.results.listen(results.add);
    await session.start();
    final run = session.activeRunToken;

    await session.stop();
    await session.stop();

    expect(session.state, RecognitionSessionState.stopped);
    expect(session.emitResult(_result, runToken: run!), isFalse);
    expect(results, isEmpty);
    expect(states, [RecognitionSessionState.running, RecognitionSessionState.stopped]);
    await stateSubscription.cancel();
    await resultSubscription.cancel();
  });

  test('callbacks from a previous run are suppressed after restart', () async {
    final received = <RecognitionResult>[];
    final subscription = session.results.listen(received.add);
    await session.start();
    final previousRun = session.activeRunToken;
    await session.stop();
    await session.start();

    expect(session.activeRunToken, isNot(previousRun));
    expect(session.emitResult(_result, runToken: previousRun!), isFalse);
    expect(session.emitResult(_result, runToken: session.activeRunToken!), isTrue);
    expect(received, [_result]);
    await subscription.cancel();
  });

  test('pause suppresses old callbacks and resume creates a new run', () async {
    final received = <RecognitionResult>[];
    final subscription = session.results.listen(received.add);
    await session.start();
    final previousRun = session.activeRunToken!;

    await session.pause();
    expect(session.state, RecognitionSessionState.paused);
    expect(session.emitResult(_result, runToken: previousRun), isFalse);

    await session.resume();
    expect(session.state, RecognitionSessionState.running);
    expect(session.activeRunToken, isNot(previousRun));
    expect(session.emitResult(_result, runToken: previousRun), isFalse);
    expect(session.emitResult(_result, runToken: session.activeRunToken!), isTrue);
    expect(received, [_result]);
    await subscription.cancel();
  });

  test('permission states are typed and starting while denied fails', () async {
    final denied = FixtureImageRecognitionSession(initialPermissionState: RecognitionPermissionState.notDetermined);
    addTearDown(denied.dispose);
    final permissions = <RecognitionPermissionState>[];
    final subscription = denied.permissionStates.listen(permissions.add);

    expect(await denied.requestPermission(), RecognitionPermissionState.notDetermined);
    denied.setPermissionState(RecognitionPermissionState.permanentlyDenied);
    await expectLater(
      denied.start(),
      throwsA(
        isA<RecognitionFailure>().having((failure) => failure.kind, 'kind', RecognitionFailureKind.permissionDenied),
      ),
    );

    expect(permissions, [RecognitionPermissionState.permanentlyDenied]);
    await subscription.cancel();
  });

  test('emits typed failures for the active run', () async {
    const failure = RecognitionFailure(
      kind: RecognitionFailureKind.interrupted,
      message: 'Camera was interrupted.',
      isRetryable: true,
    );
    final received = <RecognitionFailure>[];
    final subscription = session.failures.listen(received.add);
    await session.start();

    expect(session.emitFailure(failure, runToken: session.activeRunToken!), isTrue);
    expect(received, [failure]);
    await subscription.cancel();
  });

  test('dispose is idempotent, closes streams, and suppresses late callbacks', () async {
    final states = <RecognitionSessionState>[];
    final subscription = session.states.listen(states.add);
    final streamDone = subscription.asFuture<void>();
    await session.start();
    final run = session.activeRunToken;

    await session.dispose();
    await session.dispose();
    await streamDone;
    await subscription.cancel();

    expect(session.state, RecognitionSessionState.disposed);
    expect(states, [RecognitionSessionState.running, RecognitionSessionState.disposed]);
    expect(session.emitResult(_result, runToken: run!), isFalse);
    expect(session.emitFailure(_failure, runToken: run), isFalse);
    await expectLater(session.start(), throwsStateError);
    await session.stop();
  });
}

final RecognitionResult _result = RecognitionResult(
  id: 'result-1',
  capturedAt: DateTime.utc(2026, 7, 20),
  values: const [RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: 'A-001')],
);

const RecognitionFailure _failure = RecognitionFailure(
  kind: RecognitionFailureKind.processing,
  message: 'Processing failed.',
);
