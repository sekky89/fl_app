import 'package:analyzer_testing/analysis_rule/analysis_rule.dart';
import 'package:architecture_lints/src/rules.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(RepositoryTest);
    defineReflectiveTests(ContainerTest);
    defineReflectiveTests(ImportTest);
    defineReflectiveTests(ScreenTest);
  });
}

const _riverpod = '''
class ProviderContainer { ProviderContainer(); ProviderContainer.named(); }
abstract class ProviderListenable<T> {
  ProviderListenable<R> select<R>(R Function(T) selector) => Provider<R>();
  ProviderListenable<Future<R>> selectAsync<R>(R Function(T) selector) => Provider<Future<R>>();
}
class Provider<T> implements ProviderListenable<T> {}
class AsyncValue<T> {}
class FutureProvider<T> implements ProviderListenable<AsyncValue<T>> {
  Provider<Future<T>> get future => Provider<Future<T>>();
}
class NotifierProvider<T> implements ProviderListenable<T> {
  Provider<Object> get notifier => Provider<Object>();
}
class Ref {
  T read<T>(ProviderListenable<T> provider) => throw UnimplementedError();
  T watch<T>(ProviderListenable<T> provider) => throw UnimplementedError();
  void listen<T>(ProviderListenable<T> provider, void Function(T?, T) listener) {}
}
class WidgetRef extends Ref {}
''';

abstract class _RuleTest extends AnalysisRuleTest {
  Future<void> noDiagnosticsAt(String path, String content) async {
    newFile(path, content);
    await assertNoDiagnosticsInFile(path);
  }

  ArchitectureCheck get kind;
  @override
  void setUp() {
    rule = ArchitectureRule(kind);
    newPackage('riverpod').addFile('lib/riverpod.dart', _riverpod);
    super.setUp();
  }

  Future<void> expectMarkers(String source, List<String> markers) async {
    await assertDiagnostics(source, [for (final marker in markers) lint(source.lastIndexOf(marker), marker.length)]);
  }
}

@reflectiveTest
class RepositoryTest extends _RuleTest {
  @override
  ArchitectureCheck get kind => ArchitectureCheck.mutableRepository;
  Future<void> test_reanalysisReportsAgain() async {
    const source = 'class ExampleRepository { int count = 0; }';
    await expectMarkers(source, ['count = 0']);
    await expectMarkers(source.replaceFirst('0', '1'), ['count = 1']);
  }

  Future<void> test_mutableFormsAndInheritedInterface() async {
    await expectMarkers(
      '''
abstract interface class ExampleRepository {}
abstract class Base implements ExampleRepository {}
class Adapter extends Base {
  int publicCount = 0, secondCount = 1;
  late int uninitialized;
  final int dependency = 1;
  late final int initializedOnce;
  static int shared = 0;
}
''',
      ['publicCount = 0', 'secondCount = 1', 'uninitialized', 'shared = 0'],
    );
  }

  Future<void> test_nonRepositoryAndFinal() async {
    await assertNoDiagnostics('''
class Store { int count = 0; }
class StatelessRepository { final Object dependency = Object(); }
''');
  }

  Future<void> test_generatedHeader() async {
    await assertNoDiagnostics('// GENERATED CODE - DO NOT MODIFY BY HAND\nclass ExampleRepository { int count = 0; }');
  }

  Future<void> test_generatedSuffix() async {
    await noDiagnosticsAt('$testPackageLibPath/example.g.dart', 'class ExampleRepository { int count = 0; }');
  }

  Future<void> test_testDirectory() async {
    await noDiagnosticsAt('$testPackageRootPath/test/example.dart', 'class ExampleRepository { int count = 0; }');
  }
}

@reflectiveTest
class ContainerTest extends _RuleTest {
  @override
  ArchitectureCheck get kind => ArchitectureCheck.container;
  Future<void> test_aliasedNamedConstructor() async {
    await expectMarkers("import 'package:riverpod/riverpod.dart' as r;\nfinal graph = r.ProviderContainer.named();", [
      'r.ProviderContainer.named()',
    ]);
  }

  Future<void> test_sameNameIsNotRiverpod() async {
    await assertNoDiagnostics('class ProviderContainer {}\nfinal value = ProviderContainer();');
  }

  Future<void> test_bootstrapException() async {
    await noDiagnosticsAt(
      '$testPackageLibPath/bootstrap/main.dart',
      "import 'package:riverpod/riverpod.dart';\nfinal graph = ProviderContainer();",
    );
  }
}

@reflectiveTest
class ImportTest extends _RuleTest {
  @override
  ArchitectureCheck get kind => ArchitectureCheck.riverpodImport;
  @override
  String get testFileName => 'domain/example.dart';
  Future<void> test_riverpodAlias() async {
    const content = "import 'package:riverpod/riverpod.dart' as r;\nr.Ref? ref;";
    await expectMarkers(content, ["import 'package:riverpod/riverpod.dart' as r;"]);
  }

  Future<void> test_applicationImportAllowed() async {
    await noDiagnosticsAt(
      '$testPackageLibPath/app/example.dart',
      "import 'package:riverpod/riverpod.dart';\nRef? ref;",
    );
  }
}

@reflectiveTest
class ScreenTest extends _RuleTest {
  @override
  ArchitectureCheck get kind => ArchitectureCheck.screenRepository;
  @override
  String get testFileName => 'ui/screen/example.dart';
  Future<void> test_nestedReadReportsOnce() async {
    await expectMarkers(
      '''
import 'package:riverpod/riverpod.dart';
class ExampleRepository {}
final repository = Provider<ExampleRepository>();
ProviderListenable<int> transform(ExampleRepository value) => Provider<int>();
void run(Ref ref) { ref.watch(transform(ref.read(repository))); }
''',
      ['repository'],
    );
  }

  Future<void> test_notifierProjectionStillReadsRepository() async {
    await expectMarkers(
      '''
import 'package:riverpod/riverpod.dart';
class ExampleRepository {}
final arbitrary = NotifierProvider<ExampleRepository>();
void run(Ref ref) { ref.read(arbitrary.notifier); }
''',
      ['arbitrary.notifier'],
    );
  }

  Future<void> test_selectionStillReadsRepository() async {
    await expectMarkers(
      '''
import 'package:riverpod/riverpod.dart';
class ExampleRepository { int get count => 0; }
final arbitrary = Provider<ExampleRepository>();
void run(Ref ref) {
  ref.watch(arbitrary.select((repository) => repository.count));
  ref.watch(arbitrary.selectAsync((repository) => repository.count));
}
''',
      ['arbitrary.select((repository) => repository.count)', 'arbitrary.selectAsync((repository) => repository.count)'],
    );
  }

  Future<void> test_resolvedProviderIndependentOfName() async {
    await expectMarkers(
      '''
import 'package:riverpod/riverpod.dart';
class ExampleRepository {}
final arbitrary = Provider<ExampleRepository>();
final asyncProvider = FutureProvider<ExampleRepository>();
void run(WidgetRef ref) {
  ref.read(arbitrary);
  ref.watch(asyncProvider.future);
  ref.listen(asyncProvider, (previous, next) {});
}
''',
      ['arbitrary', 'asyncProvider.future', 'asyncProvider'],
    );
  }

  Future<void> test_nonRepositoryAndLookalike() async {
    await assertNoDiagnostics('''
import 'package:riverpod/riverpod.dart';
final misleadingRepositoryProvider = Provider<int>();
class LocalRef { void watch(Object value) {} }
void run(Ref ref, LocalRef local) {
  ref.watch(misleadingRepositoryProvider);
  local.watch(misleadingRepositoryProvider);
}
''');
  }

  Future<void> test_flowException() async {
    await noDiagnosticsAt('$testPackageLibPath/ui/example/flow/store.dart', '''
import 'package:riverpod/riverpod.dart';
class ExampleRepository {}
void run(Ref ref) { ref.read(Provider<ExampleRepository>()); }
''');
  }
}
