import 'package:build_test/build_test.dart';
import 'package:development_trace_generator/src/development_trace_generator.dart';
import 'package:source_gen/source_gen.dart';
import 'package:test/test.dart';

void main() {
  test('class annotation traces every public method', () async {
    await testBuilder(
      LibraryBuilder(const DevelopmentTraceGenerator(), generatedExtension: '.trace.dart'),
      {
        'example|lib/service.dart': '''
class DevelopmentTrace { const DevelopmentTrace(); }
class DevelopmentTraceRuntime {}

@DevelopmentTrace()
abstract interface class ExampleRepository {
  Future<String> load(String id, {int? limit});
  int count();
}
''',
      },
      outputs: {
        'example|lib/service.trace.dart': decodedMatches(
          allOf(
            contains('final class ExampleRepositoryDevelopmentTraceProxy'),
            contains('implements ExampleRepository'),
            contains("method: 'load'"),
            contains("positionalArguments: [id]"),
            contains("namedArguments: {'limit': limit}"),
            contains("method: 'count'"),
          ),
        ),
      },
    );
  });

  test('method annotation traces only the selected method', () async {
    await testBuilder(
      LibraryBuilder(const DevelopmentTraceGenerator(), generatedExtension: '.trace.dart'),
      {
        'example|lib/service.dart': '''
class DevelopmentTrace { const DevelopmentTrace(); }
class DevelopmentTraceRuntime {}

abstract interface class ExampleUseCase {
  @DevelopmentTrace()
  Future<String> execute(String input);
  Future<void> reset();
}
''',
      },
      outputs: {
        'example|lib/service.trace.dart': decodedMatches(
          allOf(contains("method: 'execute'"), contains('Future<void> reset() => _target.reset();')),
        ),
      },
    );
  });

  test('rejects a concrete implementation target', () async {
    final result =
        await testBuilder(LibraryBuilder(const DevelopmentTraceGenerator(), generatedExtension: '.trace.dart'), {
          'example|lib/service.dart': '''
class DevelopmentTrace { const DevelopmentTrace(); }
class DevelopmentTraceRuntime {}

@DevelopmentTrace()
final class ConcreteRepository {
  Future<String> load() async => 'value';
}
''',
        });

    expect(result.succeeded, isFalse);
    expect(result.errors, contains(contains('@DevelopmentTrace requires an abstract interface')));
  });
}
