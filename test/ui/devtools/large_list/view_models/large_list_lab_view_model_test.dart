import 'package:fl_app/ui/devtools/large_list/view_models/large_list_lab_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('loads 100000 records while materializing records only by index', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final subscription = container.listen(largeListLabViewModelProvider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(largeListLabViewModelProvider.notifier);

    viewModel.selectRecordCount(100000);
    await viewModel.loadSelected();

    final state = container.read(largeListLabViewModelProvider);
    expect(state.phase, LargeListLoadPhase.ready);
    expect(state.loadedRecordCount, 100000);
    expect(state.reachedEnd, isFalse);
    expect(viewModel.recordAt(0).id, 'record-000001');
    expect(viewModel.recordAt(99999).id, 'record-100000');
    expect(() => viewModel.recordAt(100000), throwsRangeError);

    viewModel.markEndReached();
    expect(container.read(largeListLabViewModelProvider).reachedEnd, isTrue);
  });

  test('rejects unsupported counts and duplicate load while loading', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final subscription = container.listen(largeListLabViewModelProvider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(largeListLabViewModelProvider.notifier);

    viewModel.selectRecordCount(99999);
    expect(container.read(largeListLabViewModelProvider).selectedRecordCount, 3000);

    final firstLoad = viewModel.loadSelected();
    final duplicateLoad = viewModel.loadSelected();
    await Future.wait([firstLoad, duplicateLoad]);
    expect(container.read(largeListLabViewModelProvider).loadedRecordCount, 3000);
  });
}
