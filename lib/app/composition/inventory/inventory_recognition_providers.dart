import 'package:fl_app/infrastructure/inventory/fixture_inventory_recognition_control.dart';
import 'package:fl_app/infrastructure/inventory/image_recognition_inventory_adapter.dart';
import 'package:fl_app/domain/inventory/inventory_recognition.dart';
import 'package:fl_app/domain/inventory/inventory_recognition_fixture_control.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:image_recognition/image_recognition.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_recognition_providers.g.dart';

@riverpod
FixtureImageRecognitionSession _fixtureInventoryRecognitionSession(Ref ref, FlowInstanceId flowInstanceId) =>
    FixtureImageRecognitionSession();

/// SDK-neutral recognition session selected by the app composition root.
@riverpod
ImageRecognitionSession inventoryRecognitionSession(Ref ref, FlowInstanceId flowInstanceId) =>
    ref.watch(_fixtureInventoryRecognitionSessionProvider(flowInstanceId));

@riverpod
InventoryRecognitionAdapter inventoryRecognitionAdapter(Ref ref, FlowInstanceId flowInstanceId) =>
    ImageRecognitionInventoryAdapter();

/// Optional deterministic controls available only for validation fixtures.
@riverpod
InventoryRecognitionFixtureControl? inventoryRecognitionFixtureControl(Ref ref, FlowInstanceId flowInstanceId) {
  final session = ref.watch(inventoryRecognitionSessionProvider(flowInstanceId));
  return session is FixtureImageRecognitionSession ? FixtureInventoryRecognitionControl(session) : null;
}
