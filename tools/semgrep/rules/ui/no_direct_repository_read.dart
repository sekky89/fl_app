void examples(dynamic ref) {
  // ruleid: no-direct-repository-provider-read-in-screen
  ref.watch(inventoryRepositoryProvider);

  // ruleid: no-direct-repository-provider-read-in-screen
  ref.read(inventoryRepositoryProvider.future);

  // ok: no-direct-repository-provider-read-in-screen
  ref.watch(inventoryViewModelProvider);
}
