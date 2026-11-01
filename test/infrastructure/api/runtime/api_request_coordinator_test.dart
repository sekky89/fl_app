import 'dart:async';
import 'dart:typed_data';

import 'package:fl_app/infrastructure/api/api_runtime.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const identity = ApiRequestIdentity(authenticationGeneration: 1, logicalRequestId: 'operation');
  ApiRequestSnapshot snapshot(Object? body) =>
      ApiRequestSnapshot(method: 'POST', target: Uri.parse('https://example.invalid/update'), body: body);

  test('shares simultaneous execution and frees completed entries', () async {
    final coordinator = InMemoryApiRequestCoordinator();
    addTearDown(coordinator.dispose);
    final pending = Completer<int>();
    var sends = 0;
    Future<int> send(ApiRequestCancellation _) {
      sends++;
      return pending.future;
    }

    final first = coordinator.execute(identity: identity, snapshot: snapshot({'value': 1}), send: send);
    final second = coordinator.execute(identity: identity, snapshot: snapshot({'value': 1}), send: send);
    expect(sends, 1);
    pending.complete(42);
    expect(await Future.wait([first, second]), [42, 42]);
    expect(await coordinator.execute(identity: identity, snapshot: snapshot({'value': 1}), send: (_) async => 43), 43);
  });

  test('rejects differing content but does not prevent another identity or generation', () async {
    final coordinator = InMemoryApiRequestCoordinator();
    addTearDown(coordinator.dispose);
    final pending = Completer<int>();
    final first = coordinator.execute(identity: identity, snapshot: snapshot(1), send: (_) => pending.future);
    await expectLater(
      coordinator.execute(identity: identity, snapshot: snapshot(2), send: (_) async => fail('must not send')),
      throwsA(_failure(ApiTransportFailureKind.requestIdentityConflict)),
    );
    final second = await coordinator.execute(
      identity: const ApiRequestIdentity(authenticationGeneration: 2, logicalRequestId: 'operation'),
      snapshot: snapshot(2),
      send: (_) async => 2,
    );
    expect(second, 2);
    pending.complete(1);
    expect(await first, 1);
  });

  test('cancelled first waiter cannot cancel another waiter or shared execution', () async {
    final coordinator = InMemoryApiRequestCoordinator();
    addTearDown(coordinator.dispose);
    final waiter = ApiRequestCancellationScope();
    addTearDown(waiter.dispose);
    final pending = Completer<int>();
    late ApiRequestCancellation shared;
    final first = coordinator.execute(
      identity: identity,
      snapshot: snapshot(1),
      waiterCancellation: waiter.cancellation,
      send: (cancellation) {
        shared = cancellation;
        return pending.future;
      },
    );
    final firstExpectation = expectLater(first, throwsA(_failure(ApiTransportFailureKind.cancelled)));
    final second = coordinator.execute(identity: identity, snapshot: snapshot(1), send: (_) async => 999);
    waiter.cancel();
    await firstExpectation;
    expect(shared.isCancelled, isFalse);
    pending.complete(9);
    expect(await second, 9);
  });

  test('owner cancellation and authentication teardown cancel shared work', () async {
    for (final byGeneration in [false, true]) {
      final coordinator = InMemoryApiRequestCoordinator();
      final owner = ApiRequestCancellationScope();
      final pending = Completer<int>();
      final first = coordinator.execute(
        identity: identity,
        snapshot: snapshot(1),
        ownerCancellation: owner.cancellation,
        send: (_) => pending.future,
      );
      final second = coordinator.execute(identity: identity, snapshot: snapshot(1), send: (_) async => 999);
      final expectations = Future.wait([
        expectLater(first, throwsA(_failure(ApiTransportFailureKind.cancelled))),
        expectLater(second, throwsA(_failure(ApiTransportFailureKind.cancelled))),
      ]);
      if (byGeneration) {
        coordinator.cancelGeneration(1);
      } else {
        owner.cancel();
      }
      await expectations;
      pending.complete(1);
      owner.dispose();
      coordinator.dispose();
    }
  });

  test('already cancelled owner never starts an update and failed entries are released', () async {
    final coordinator = InMemoryApiRequestCoordinator();
    addTearDown(coordinator.dispose);
    final owner = ApiRequestCancellationScope()..cancel();
    addTearDown(owner.dispose);
    await expectLater(
      coordinator.execute(
        identity: identity,
        snapshot: snapshot(1),
        ownerCancellation: owner.cancellation,
        send: (_) async => fail('cancelled owner must not send'),
      ),
      throwsA(_failure(ApiTransportFailureKind.cancelled)),
    );
    expect(await coordinator.execute(identity: identity, snapshot: snapshot(2), send: (_) async => 2), 2);
  });

  test('snapshot detaches input and compares canonical content without token or tracing differences', () {
    final input = {
      'nested': <Object?>[
        1,
        Uint8List.fromList([2]),
      ],
    };
    final captured = snapshot(input);
    input['nested']![0] = 99;
    expect((captured.body! as Map)['nested'], [
      1,
      [2],
    ]);
    final exposed = ((captured.body! as Map)['nested'] as List)[1] as Uint8List;
    exposed[0] = 88;
    expect((captured.body! as Map)['nested'], [
      1,
      [2],
    ]);
    ApiRequestSnapshot build(Map<String, Object?> headers) => ApiRequestSnapshot(
      method: 'POST',
      target: Uri.parse('https://example.invalid/update?b=2&a=1'),
      body: {'a': 1, 'b': 2},
      headers: headers,
    );
    final first = build({'Authorization': 'old', 'traceparent': 'first', 'X-Csv-Encoding': 'utf-8'});
    final second = build({'Authorization': 'new', 'traceparent': 'second', 'X-Csv-Encoding': 'utf-8'});
    expect(first.fingerprint, second.fingerprint);
    expect(build({'X-Csv-Encoding': 'shift_jis'}).fingerprint, isNot(first.fingerprint));
    expect(
      () => snapshot(const Stream<int>.empty()),
      throwsA(_failure(ApiTransportFailureKind.requestSnapshotUnsupported)),
    );
  });
}

Matcher _failure(ApiTransportFailureKind kind) =>
    isA<ApiTransportException>().having((error) => error.kind, 'kind', kind);
