abstract interface class ExampleRepository {}

final class StatefulExampleRepository implements ExampleRepository {
  // ruleid: no-mutable-field-in-repository
  int _count = 0;

  // ok: no-mutable-field-in-repository
  final Object dependency = Object();
}

final class StatelessExampleRepository implements ExampleRepository {
  const StatelessExampleRepository(this.dependency);

  final Object dependency;
}
