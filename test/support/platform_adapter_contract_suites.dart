import 'package:fl_app/domain/feedback/user_feedback.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_recognition/image_recognition.dart';

typedef InventoryRepositoryContractFactory = InventoryRepository Function();
typedef ImageRecognitionSessionContractFactory = ImageRecognitionSession Function();
typedef HapticFeedbackContractFactory = HapticFeedbackService Function();

void inventoryRepositoryContract(String adapterName, InventoryRepositoryContractFactory create) {
  group('$adapterName InventoryRepository contract', () {
    test('returns immutable reads and an empty unknown child collection', () async {
      final repository = create();

      final shelves = await repository.loadShelves();
      final products = await repository.loadProducts(shelves.first.id);
      final unknown = await repository.loadProducts('missing-shelf');

      expect(shelves, isNotEmpty);
      expect(products, isNotEmpty);
      expect(unknown, isEmpty);
      expect(() => shelves.add(shelves.first), throwsUnsupportedError);
      expect(() => products.add(products.first), throwsUnsupportedError);
    });

    test('normalizes pre-request cancellation', () async {
      final cancellation = InventoryRequestCancellation()..cancel();

      await expectLater(
        create().loadShelves(cancellation: cancellation),
        throwsA(
          isA<InventoryRepositoryException>().having(
            (error) => error.kind,
            'kind',
            InventoryRepositoryFailureKind.cancelled,
          ),
        ),
      );
    });
  });
}

void imageRecognitionSessionContract(String adapterName, ImageRecognitionSessionContractFactory create) {
  group('$adapterName ImageRecognitionSession contract', () {
    test('supports idempotent lifecycle and exposes the current typed state', () async {
      final session = create();
      final states = <RecognitionSessionState>[];
      final subscription = session.states.listen(states.add);

      expect(await session.requestPermission(), RecognitionPermissionState.granted);
      await session.start();
      await session.start();
      await session.pause();
      await session.resume();
      await session.stop();
      await session.stop();
      await session.dispose();
      await session.dispose();

      expect(session.state, RecognitionSessionState.disposed);
      expect(states, [
        RecognitionSessionState.running,
        RecognitionSessionState.paused,
        RecognitionSessionState.running,
        RecognitionSessionState.stopped,
        RecognitionSessionState.disposed,
      ]);
      await subscription.cancel();
      await expectLater(session.start(), throwsStateError);
    });
  });
}

void hapticFeedbackContract(String adapterName, HapticFeedbackContractFactory create) {
  group('$adapterName HapticFeedbackService contract', () {
    test('accepts every semantic cue without leaking platform values', () async {
      final service = create();

      for (final cue in HapticFeedbackCue.values) {
        await service.perform(cue);
      }
    });
  });
}
