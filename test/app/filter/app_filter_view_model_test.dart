import 'package:fl_app/app/filter/app_filter_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const filterId = AppFilterId('global-catalog');

  test('app filter remains alive without listeners for the root container lifetime', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final provider = appFilterViewModelProvider(filterId);

    container.read(provider.notifier)
      ..setQuery('open')
      ..setSelected('priority', selected: true);
    await container.pump();

    expect(container.read(provider), const AppFilterState(query: 'open', selectedValues: {'priority'}));
  });

  test('a new root container does not restore app filter values', () {
    final first = ProviderContainer();
    first.read(appFilterViewModelProvider(filterId).notifier).setQuery('temporary');
    first.dispose();

    final restarted = ProviderContainer();
    addTearDown(restarted.dispose);

    expect(restarted.read(appFilterViewModelProvider(filterId)), const AppFilterState());
  });

  test('different app filter IDs do not share state', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    container.read(appFilterViewModelProvider(filterId).notifier).setQuery('first');

    expect(container.read(appFilterViewModelProvider(filterId)).query, 'first');
    expect(container.read(appFilterViewModelProvider(const AppFilterId('another'))), const AppFilterState());
  });
}
