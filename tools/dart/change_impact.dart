import 'dart:io';

import 'src/change_impact.dart';

void main(List<String> arguments) {
  final options = _Options.parse(arguments);
  final root = _findRepositoryRoot(Directory.current);
  final changedPaths = options.changedPaths.isNotEmpty
      ? options.changedPaths
      : _changedPathsFromGit(root, options.fromRevision);
  final report = ChangeImpactAnalyzer(root).analyze(changedPaths);
  final output = options.format == 'json' ? report.toPrettyJson() : report.toMarkdown();

  if (options.outputPath == null) {
    stdout.write(output);
  } else {
    final file = File.fromUri(root.uri.resolve(options.outputPath!));
    file.parent.createSync(recursive: true);
    file.writeAsStringSync(output);
    stdout.writeln(file.path);
  }
}

List<String> _changedPathsFromGit(Directory root, String revision) {
  final result = Process.runSync('git', ['diff', '--name-only', '-z', revision, '--'], workingDirectory: root.path);
  if (result.exitCode != 0) {
    stderr.write(result.stderr);
    throw ProcessException('git', const ['diff'], 'Unable to read the changed paths.', result.exitCode);
  }
  final untracked = Process.runSync('git', [
    'ls-files',
    '--others',
    '--exclude-standard',
    '-z',
  ], workingDirectory: root.path);
  if (untracked.exitCode != 0) {
    stderr.write(untracked.stderr);
    throw ProcessException('git', const ['ls-files'], 'Unable to read untracked paths.', untracked.exitCode);
  }
  return {..._nulSeparatedPaths(result.stdout as String), ..._nulSeparatedPaths(untracked.stdout as String)}.toList();
}

List<String> _nulSeparatedPaths(String output) => output.split('\u0000').where((path) => path.isNotEmpty).toList();

Directory _findRepositoryRoot(Directory start) {
  var current = start.absolute;
  while (true) {
    if (File.fromUri(current.uri.resolve('mise.toml')).existsSync() &&
        File.fromUri(current.uri.resolve('pubspec.yaml')).existsSync()) {
      return current;
    }
    if (current.parent.path == current.path) {
      throw StateError('Could not find repository root from ${start.path}.');
    }
    current = current.parent;
  }
}

final class _Options {
  const _Options({required this.changedPaths, required this.fromRevision, required this.format, this.outputPath});

  factory _Options.parse(List<String> arguments) {
    final changed = <String>[];
    var from = 'HEAD';
    var format = 'markdown';
    String? output;
    for (var index = 0; index < arguments.length; index += 1) {
      final argument = arguments[index];
      if (argument == '--from') {
        from = arguments[++index];
      } else if (argument.startsWith('--from=')) {
        from = argument.substring('--from='.length);
      } else if (argument == '--format') {
        format = arguments[++index];
      } else if (argument.startsWith('--format=')) {
        format = argument.substring('--format='.length);
      } else if (argument == '--output') {
        output = arguments[++index];
      } else if (argument.startsWith('--output=')) {
        output = argument.substring('--output='.length);
      } else if (argument.startsWith('-')) {
        throw FormatException('Unknown option: $argument');
      } else {
        changed.add(argument);
      }
    }
    if (format != 'json' && format != 'markdown') {
      throw const FormatException('--format must be json or markdown.');
    }
    return _Options(changedPaths: changed, fromRevision: from, format: format, outputPath: output);
  }

  final List<String> changedPaths;
  final String fromRevision;
  final String format;
  final String? outputPath;
}
