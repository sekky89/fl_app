void examples(dynamic ref) {
  // ruleid: no-direct-repository-provider-read-outside-composition
  ref.watch(inventoryRepositoryProvider);

  // ruleid: no-direct-repository-provider-read-outside-composition
  ref.read(inventoryRepositoryProvider.future);

  // ok: no-direct-repository-provider-read-outside-composition
  ref.watch(inventoryViewModelProvider);
}
