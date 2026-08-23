void examples(dynamic ref) {
  // ruleid: no-direct-repository-provider-read-from-view
  ref.watch(inventoryRepositoryProvider);

  // ruleid: no-direct-repository-provider-read-from-view
  ref.read(inventoryRepositoryProvider.future);

  // ok: no-direct-repository-provider-read-from-view
  ref.watch(inventoryViewModelProvider);
}
