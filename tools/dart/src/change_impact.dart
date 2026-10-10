import 'dart:convert';
import 'dart:io';

const _generatedSuffixes = <String>['.g.dart', '.freezed.dart', '.mocks.dart', '.gen.dart', '.gr.dart'];

const _centralPaths = <String>{
  'analysis_options.yaml',
  'config/flavors.json',
  'lib/app/bootstrap.dart',
  'lib/routing/app_router.dart',
  'mise.toml',
  'packages/design_system/lib/src/foundations/app_tokens.dart',
  'pubspec.lock',
  'pubspec.yaml',
};

final class ChangeImpactAnalyzer {
  ChangeImpactAnalyzer(this.repositoryRoot);

  final Directory repositoryRoot;

  ChangeImpactReport analyze(Iterable<String> changedPaths) {
    final changed = changedPaths.map(_repositoryPath).where((path) => path.isNotEmpty).toSet().toList()..sort();
    final dartFiles = _findDartFiles();
    final packageRoots = _findPackageRoots();
    final reverseDependencies = <String, Set<String>>{};

    for (final path in dartFiles) {
      final resolved = _resolveDependencies(path, packageRoots, dartFiles);
      for (final dependency in resolved) {
        reverseDependencies.putIfAbsent(dependency, () => <String>{}).add(path);
      }
    }

    final changedDart = changed.where(dartFiles.contains).toSet();
    final downstream = <String>{};
    final pending = [...changedDart];
    while (pending.isNotEmpty) {
      final dependency = pending.removeLast();
      for (final consumer in reverseDependencies[dependency] ?? const <String>{}) {
        if (!changedDart.contains(consumer) && downstream.add(consumer)) {
          pending.add(consumer);
        }
      }
    }

    final changedGenerated = changed.where(isGeneratedPath).toList()..sort();
    final changedHandwritten = changed.where((path) => !isGeneratedPath(path)).toList()..sort();
    final unresolvedChangedDart = changed.where((path) => path.endsWith('.dart') && !dartFiles.contains(path)).toList()
      ..sort();
    final impactedFiles = {...changed, ...downstream};
    final impactedModules = impactedFiles.map(moduleForPath).toSet().toList()..sort();
    final impactedPackages = impactedFiles.map(packageForPath).toSet().toList()..sort();
    final impactedTests = {...changed.where(_isTestFile), ...downstream.where(_isTestFile)}.toList()..sort();
    final centralTouches = changed.where(isCentralPath).toList()..sort();

    return ChangeImpactReport(
      changedHandwrittenFiles: changedHandwritten,
      changedGeneratedFiles: changedGenerated,
      unresolvedChangedDartFiles: unresolvedChangedDart,
      downstreamDartFiles: downstream.toList()..sort(),
      impactedModules: impactedModules,
      impactedPackages: impactedPackages,
      impactedTestFiles: impactedTests,
      centralFileTouches: centralTouches,
      recommendedTasks: _recommendedTasks(
        changed: changed,
        impactedPackages: impactedPackages,
        impactedTests: impactedTests,
        centralTouches: centralTouches,
      ),
    );
  }

  Set<String> _findDartFiles() {
    final result = <String>{};
    for (final entity in repositoryRoot.listSync(recursive: true, followLinks: false)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      final path = _repositoryPath(entity.path);
      if (_isExcludedPath(path)) continue;
      result.add(path);
    }
    return result;
  }

  Map<String, String> _findPackageRoots() {
    final result = <String, String>{};
    for (final entity in repositoryRoot.listSync(recursive: true, followLinks: false)) {
      if (entity is! File || !entity.path.endsWith('pubspec.yaml')) continue;
      final path = _repositoryPath(entity.path);
      if (_isExcludedPath(path)) continue;
      final match = RegExp(r'^name:\s*([A-Za-z0-9_]+)\s*$', multiLine: true).firstMatch(entity.readAsStringSync());
      if (match == null) continue;
      final parent = path == 'pubspec.yaml' ? '' : path.substring(0, path.length - '/pubspec.yaml'.length);
      result[match.group(1)!] = parent;
    }
    return result;
  }

  Set<String> _resolveDependencies(String source, Map<String, String> packageRoots, Set<String> dartFiles) {
    final file = File.fromUri(repositoryRoot.uri.resolve(source));
    final contents = file.readAsStringSync();
    final directives = RegExp(
      r'''^\s*(?:import|export|part)\s+(.+?);''',
      multiLine: true,
      dotAll: true,
    ).allMatches(contents);
    final result = <String>{};
    for (final directive in directives) {
      for (final match in RegExp('''["']([^"']+)["']''').allMatches(directive.group(1)!)) {
        final uri = match.group(1)!;
        String? resolved;
        if (uri.startsWith('package:')) {
          final segments = uri.substring('package:'.length).split('/');
          final packageRoot = packageRoots[segments.first];
          if (packageRoot != null) {
            resolved = [if (packageRoot.isNotEmpty) packageRoot, 'lib', ...segments.skip(1)].join('/');
          }
        } else if (!uri.contains(':')) {
          resolved = _repositoryPath(file.parent.uri.resolve(uri).toFilePath());
        }
        if (resolved != null && dartFiles.contains(resolved)) result.add(resolved);
      }
    }
    return result;
  }

  String _repositoryPath(String path) {
    final absolutePath = File(path).isAbsolute
        ? File(path).absolute.path
        : File.fromUri(repositoryRoot.uri.resolve(path)).absolute.path;
    final rootPath = repositoryRoot.absolute.path;
    final rootPrefix = rootPath.endsWith(Platform.pathSeparator) ? rootPath : '$rootPath${Platform.pathSeparator}';
    if (!absolutePath.startsWith(rootPrefix)) return '';
    return absolutePath.substring(rootPrefix.length).replaceAll(r'\', '/');
  }
}

final class ChangeImpactReport {
  const ChangeImpactReport({
    required this.changedHandwrittenFiles,
    required this.changedGeneratedFiles,
    required this.unresolvedChangedDartFiles,
    required this.downstreamDartFiles,
    required this.impactedModules,
    required this.impactedPackages,
    required this.impactedTestFiles,
    required this.centralFileTouches,
    required this.recommendedTasks,
  });

  final List<String> changedHandwrittenFiles;
  final List<String> changedGeneratedFiles;

  /// Changed Dart paths absent from the working tree, normally deleted files.
  ///
  /// Their former reverse dependencies cannot be inferred from the current
  /// graph, so callers should treat this as an explicit confidence warning.
  final List<String> unresolvedChangedDartFiles;
  final List<String> downstreamDartFiles;
  final List<String> impactedModules;
  final List<String> impactedPackages;
  final List<String> impactedTestFiles;
  final List<String> centralFileTouches;
  final List<String> recommendedTasks;

  Map<String, Object> toJson() {
    final changedDartCount = [
      ...changedHandwrittenFiles,
      ...changedGeneratedFiles,
    ].where((path) => path.endsWith('.dart')).length;
    return {
      'summary': {
        'changedFiles': changedHandwrittenFiles.length + changedGeneratedFiles.length,
        'changedDart': changedDartCount,
        'changedHandwritten': changedHandwrittenFiles.length,
        'changedGenerated': changedGeneratedFiles.length,
        'unresolvedChangedDart': unresolvedChangedDartFiles.length,
        'downstreamDart': downstreamDartFiles.length,
        'downstreamPerChangedDart': changedDartCount == 0 ? 0.0 : downstreamDartFiles.length / changedDartCount,
        'impactedModules': impactedModules.length,
        'impactedPackages': impactedPackages.length,
        'impactedTests': impactedTestFiles.length,
        'centralFileTouches': centralFileTouches.length,
        'recommendedTasks': recommendedTasks.length,
      },
      'changedHandwrittenFiles': changedHandwrittenFiles,
      'changedGeneratedFiles': changedGeneratedFiles,
      'unresolvedChangedDartFiles': unresolvedChangedDartFiles,
      'downstreamDartFiles': downstreamDartFiles,
      'impactedModules': impactedModules,
      'impactedPackages': impactedPackages,
      'impactedTestFiles': impactedTestFiles,
      'centralFileTouches': centralFileTouches,
      'recommendedTasks': recommendedTasks,
    };
  }

  String toPrettyJson() => const JsonEncoder.withIndent('  ').convert(toJson());

  String toMarkdown() {
    final buffer = StringBuffer()
      ..writeln('# Change impact report')
      ..writeln()
      ..writeln('| Metric | Count |')
      ..writeln('| --- | ---: |');
    for (final entry in (toJson()['summary']! as Map<String, Object>).entries) {
      buffer.writeln('| ${entry.key} | ${entry.value} |');
    }
    _writeList(buffer, 'Changed handwritten files', changedHandwrittenFiles);
    _writeList(buffer, 'Changed generated files', changedGeneratedFiles);
    _writeList(buffer, 'Unresolved changed Dart files', unresolvedChangedDartFiles);
    _writeList(buffer, 'Impacted modules', impactedModules);
    _writeList(buffer, 'Impacted packages', impactedPackages);
    _writeList(buffer, 'Downstream Dart files', downstreamDartFiles);
    _writeList(buffer, 'Impacted tests', impactedTestFiles);
    _writeList(buffer, 'Central file touches', centralFileTouches);
    _writeList(buffer, 'Recommended verification', recommendedTasks);
    return buffer.toString();
  }
}

bool isGeneratedPath(String path) =>
    _generatedSuffixes.any(path.endsWith) ||
    path.contains('/lib/src/generated/') ||
    path.startsWith('lib/l10n/app_localizations') ||
    path.endsWith('/GeneratedPluginRegistrant.swift') ||
    path.endsWith('/generated_plugin_registrant.cc') ||
    path.endsWith('/generated_plugins.cmake');

bool isCentralPath(String path) =>
    _centralPaths.contains(path) ||
    path.endsWith('/pubspec.yaml') ||
    path.startsWith('openapi/') ||
    path.startsWith('lib/l10n/') ||
    path.startsWith('config/');

String packageForPath(String path) {
  final segments = path.split('/');
  if (segments.length >= 3 && segments[0] == 'test' && segments[1] == 'tools') {
    return 'tools/${segments[2]}';
  }
  if (segments.length >= 2 && (segments.first == 'packages' || segments.first == 'apps')) {
    return '${segments[0]}/${segments[1]}';
  }
  if (segments.length >= 2 && segments.first == 'tools') {
    return '${segments[0]}/${segments[1]}';
  }
  if (segments.first == 'docs') return 'docs';
  return 'fl_app';
}

String moduleForPath(String path) {
  final segments = path.split('/');
  if (segments.length >= 2 && (segments.first == 'packages' || segments.first == 'apps')) {
    return '${segments[0]}/${segments[1]}';
  }
  if (segments.length >= 2 && const {'lib', 'test', 'integration_test'}.contains(segments.first)) {
    final sourceStart = segments.first == 'test' && segments.length > 2 ? 1 : 1;
    final layer = segments[sourceStart];
    if (segments.length > sourceStart + 1 && const {'application', 'infrastructure', 'domain', 'ui'}.contains(layer)) {
      return '$layer/${segments[sourceStart + 1]}';
    }
    return layer;
  }
  if (segments.length >= 2 && segments.first == 'tools') return '${segments[0]}/${segments[1]}';
  return segments.first;
}

bool _isExcludedPath(String path) {
  final segments = path.split('/');
  return segments.any(const {'.dart_tool', '.git', '.jj', '.pub-cache', 'build', 'coverage'}.contains);
}

bool _isTestFile(String path) =>
    path.endsWith('_test.dart') &&
    (path.startsWith('test/') || path.startsWith('integration_test/') || path.contains('/test/'));

List<String> _recommendedTasks({
  required List<String> changed,
  required List<String> impactedPackages,
  required List<String> impactedTests,
  required List<String> centralTouches,
}) {
  final tasks = <String>{'mise run analyze'};
  if (impactedPackages.contains('tools/architecture_lints')) {
    tasks.add('mise run architecture:lints');
  }
  if (centralTouches.any((path) => path == 'pubspec.yaml' || path == 'pubspec.lock')) {
    tasks.add('mise run test');
  } else {
    for (final package in impactedPackages) {
      final task = switch (package) {
        'apps/widgetbook' => 'mise run test:widgetbook',
        'docs' => null,
        'packages/api_client' => 'mise run api:client:generate:check',
        'packages/design_system' => 'mise run test:design-system',
        'packages/image_recognition' => 'mise run test:image-recognition',
        'tools/architecture_lints' => 'mise run architecture:lints',
        'tools/checks' => 'mise run tools:checks',
        'tools/dart' => 'mise run test:business-app -- test/tools/dart',
        _ => 'mise run test:business-app',
      };
      if (task != null) tasks.add(task);
    }
  }
  if (changed.any((path) => path.endsWith('.arb'))) tasks.add('mise run l10n:validate');
  if (changed.any((path) => path.startsWith('openapi/'))) {
    tasks.addAll(const {
      'mise run api:validate',
      'mise run api:client:generate:check',
      'mise run api:mock:generate:check',
      'mise run test:mock-api',
      'mise run test:mock-api-client',
    });
  }
  if (changed.any(isGeneratedPath)) {
    tasks.add('mise run generate:dart:check');
  }
  if (changed.any(
    (path) =>
        path.startsWith('lib/app/') ||
        path.startsWith('lib/infrastructure/') ||
        path.startsWith('lib/domain/') ||
        path.startsWith('lib/routing/') ||
        path.startsWith('lib/ui/'),
  )) {
    tasks.add('mise run architecture:validate');
  }
  final businessTestPaths = impactedTests.where((path) => !path.startsWith('tools/architecture_lints/')).toList();
  if (businessTestPaths.isNotEmpty && businessTestPaths.length <= 5) {
    tasks.add('mise run test:business-app -- ${businessTestPaths.join(' ')}');
  }
  final result = tasks.toList()..sort();
  return result;
}

void _writeList(StringBuffer buffer, String heading, List<String> values) {
  buffer
    ..writeln()
    ..writeln('## $heading')
    ..writeln();
  if (values.isEmpty) {
    buffer.writeln('_None_');
    return;
  }
  for (final value in values) {
    buffer.writeln('- `$value`');
  }
}
