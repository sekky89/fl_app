import 'package:fl_app/ui/devtools/large_list/pages/large_list_lab/large_list_lab_page_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('loads 100000 records while materializing records only by index', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final subscription = container.listen(largeListLabPageControllerProvider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(largeListLabPageControllerProvider.notifier);

    viewModel.selectRecordCount(100000);
    await viewModel.loadSelected();

    final state = container.read(largeListLabPageControllerProvider);
    expect(state.phase, LargeListLoadPhase.ready);
    expect(state.loadedRecordCount, 100000);
    expect(state.reachedEnd, isFalse);
    expect(viewModel.recordAt(0).id, 'record-000001');
    expect(viewModel.recordAt(99999).id, 'record-100000');
    expect(() => viewModel.recordAt(100000), throwsRangeError);

    viewModel.markEndReached();
    expect(container.read(largeListLabPageControllerProvider).reachedEnd, isTrue);
  });

  test('rejects unsupported counts and duplicate load while loading', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final subscription = container.listen(largeListLabPageControllerProvider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(largeListLabPageControllerProvider.notifier);

    viewModel.selectRecordCount(99999);
    expect(container.read(largeListLabPageControllerProvider).selectedRecordCount, 3000);

    final firstLoad = viewModel.loadSelected();
    final duplicateLoad = viewModel.loadSelected();
    await Future.wait([firstLoad, duplicateLoad]);
    expect(container.read(largeListLabPageControllerProvider).loadedRecordCount, 3000);
  });
}
