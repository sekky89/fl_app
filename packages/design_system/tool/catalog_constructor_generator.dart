import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';

/// Generates Widgetbook playgrounds for every public StatelessWidget.
final class CatalogConstructorGenerator {
  CatalogConstructorGenerator({
    required this.sourceDirectory,
    required this.outputFile,
    this.manualCatalogFile,
    this.packageImport = 'package:design_system/design_system.dart',
  });

  final Directory sourceDirectory;
  final File outputFile;
  final File? manualCatalogFile;
  final String packageImport;

  String generate() {
    final sourceFiles =
        sourceDirectory
            .listSync(recursive: true)
            .whereType<File>()
            .where((file) => file.path.endsWith('.dart'))
            .toList()
          ..sort((left, right) => left.path.compareTo(right.path));
    final units = [
      for (final file in sourceFiles) parseFile(path: file.path, featureSet: FeatureSet.latestLanguageVersion()).unit,
    ];
    final enumNames = <String>{
      for (final unit in units)
        for (final declaration in unit.declarations.whereType<EnumDeclaration>()) declaration.namePart.typeName.lexeme,
    };
    final manualUseCaseTypes = _manualUseCaseTypes(manualCatalogFile);
    final widgets = [
      for (final unit in units)
        for (final declaration in unit.declarations.whereType<ClassDeclaration>())
          if (_isPublicStatelessWidget(declaration) &&
              !manualUseCaseTypes.contains(declaration.namePart.typeName.lexeme))
            _readWidget(declaration),
    ]..sort((left, right) => left.className.compareTo(right.className));

    final buffer = StringBuffer()
      ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
      ..writeln()
      ..writeln("import '$packageImport';")
      ..writeln("import 'package:flutter/material.dart';")
      ..writeln("import 'package:widgetbook/widgetbook.dart';")
      ..writeln(
        "import 'package:widgetbook_annotation/widgetbook_annotation.dart' "
        'as widgetbook;',
      )
      ..writeln();
    for (final widget in widgets) {
      _writeWidget(buffer, widget, enumNames);
    }
    return buffer.toString();
  }

  void write() {
    final generated = generate();
    outputFile.parent.createSync(recursive: true);
    outputFile.writeAsStringSync(generated);
  }
}

Set<String> _manualUseCaseTypes(File? manualCatalogFile) {
  if (manualCatalogFile == null || !manualCatalogFile.existsSync()) {
    return const {};
  }
  final unit = parseFile(path: manualCatalogFile.path, featureSet: FeatureSet.latestLanguageVersion()).unit;
  final result = <String>{};
  for (final declaration in unit.declarations.whereType<FunctionDeclaration>()) {
    for (final annotation in declaration.metadata) {
      if (annotation.name.toSource().split('.').last != 'UseCase') continue;
      for (final argument in annotation.arguments?.arguments ?? const <Expression>[]) {
        if (argument is NamedExpression && argument.name.label.name == 'type') {
          result.add(argument.expression.toSource());
        }
      }
    }
  }
  return result;
}

bool _isPublicStatelessWidget(ClassDeclaration declaration) =>
    !declaration.namePart.typeName.lexeme.startsWith('_') &&
    declaration.extendsClause?.superclass.toSource() == 'StatelessWidget';

_CatalogWidget _readWidget(ClassDeclaration declaration) {
  ConstructorDeclaration? selected;
  for (final constructor in declaration.body.members.whereType<ConstructorDeclaration>()) {
    if (constructor.name == null) {
      selected = constructor;
      break;
    }
  }
  if (selected == null) {
    throw FormatException(
      'No unnamed constructor was found for '
      '${declaration.namePart.typeName.lexeme}.',
    );
  }
  if (selected.initializers.any((initializer) => initializer is AssertInitializer)) {
    throw FormatException(
      '${declaration.namePart.typeName.lexeme} has constructor invariants; '
      'add a manual @UseCase for that type.',
    );
  }
  final fieldTypes = <String, String>{
    for (final field in declaration.body.members.whereType<FieldDeclaration>())
      for (final variable in field.fields.variables)
        if (field.fields.type case final type?) variable.name.lexeme: type.toSource(),
  };

  return _CatalogWidget(
    className: declaration.namePart.typeName.lexeme,
    parameters: [for (final parameter in selected.parameters.parameters) ?_readParameter(parameter, fieldTypes)],
  );
}

_CatalogParameter? _readParameter(FormalParameter parameter, Map<String, String> fieldTypes) {
  final defaultParameter = parameter is DefaultFormalParameter ? parameter : null;
  final normalParameter = defaultParameter?.parameter ?? parameter;
  if (normalParameter is SuperFormalParameter) return null;

  final String? name;
  final String? type;
  if (normalParameter is FieldFormalParameter) {
    name = normalParameter.name.lexeme;
    type = normalParameter.type?.toSource() ?? fieldTypes[name];
  } else if (normalParameter is SimpleFormalParameter) {
    name = normalParameter.name?.lexeme;
    type = normalParameter.type?.toSource();
  } else {
    return null;
  }
  if (name == null || type == null) return null;

  return _CatalogParameter(
    name: name,
    type: type,
    defaultValue: defaultParameter?.defaultValue?.toSource(),
    isRequired: normalParameter.requiredKeyword != null || parameter is! DefaultFormalParameter,
  );
}

void _writeWidget(StringBuffer buffer, _CatalogWidget widget, Set<String> enumNames) {
  final functionName = '${_lowerCamel(widget.className)}Playground';
  buffer
    ..writeln("@widgetbook.UseCase(name: 'Playground', type: ${widget.className})")
    ..writeln('Widget $functionName(BuildContext context) {')
    ..writeln('  return ${widget.className}(');
  for (final parameter in widget.parameters) {
    buffer.writeln(
      '    ${parameter.name}: '
      '${_parameterExpression(parameter, widget.className, enumNames)},',
    );
  }
  buffer
    ..writeln('  );')
    ..writeln('}')
    ..writeln();
}

String _parameterExpression(_CatalogParameter parameter, String className, Set<String> enumNames) {
  final nullable = parameter.type.endsWith('?');
  final baseType = nullable ? parameter.type.substring(0, parameter.type.length - 1) : parameter.type;
  final initial = parameter.defaultValue;
  final label = _humanize(parameter.name);
  if (baseType == 'String') {
    if (nullable) {
      return "context.knobs.stringOrNull(label: '${_escape(label)}', "
          '${initial == null ? 'defaultToNull: true' : 'initialValue: $initial'})';
    }
    return "context.knobs.string(label: '${_escape(label)}', "
        "initialValue: ${initial ?? "'${_escape(label)}'"})";
  }
  if (baseType == 'bool') {
    if (nullable) {
      return "context.knobs.booleanOrNull(label: '${_escape(label)}', "
          '${initial == null ? 'defaultToNull: true' : 'initialValue: $initial'})';
    }
    return "context.knobs.boolean(label: '${_escape(label)}', "
        'initialValue: ${initial ?? 'false'})';
  }
  if (enumNames.contains(baseType)) {
    final builder = nullable ? 'objectOrNull' : 'object';
    final defaultConfiguration = initial == null
        ? (nullable ? 'defaultToNull: true' : 'initialOption: $baseType.values.first')
        : 'initialOption: $initial';
    return "context.knobs.$builder.dropdown<$baseType>("
        "label: '${_escape(label)}', options: $baseType.values, "
        '$defaultConfiguration)';
  }
  if (baseType == 'AutomationId') {
    if (nullable && !parameter.isRequired && initial == null) return 'null';
    return initial ??
        "const AutomationId('catalog.${_kebab(className)}."
            "${_kebab(parameter.name)}')";
  }
  if (baseType == 'VoidCallback') {
    if (nullable) {
      final initiallyEnabled = parameter.isRequired || (initial != null && initial != 'null');
      return "context.knobs.boolean(label: '${_escape(label)} enabled', "
          'initialValue: $initiallyEnabled) ? () {} : null';
    }
    return initial ?? '() {}';
  }
  if (baseType == 'Widget') {
    if (nullable) {
      if (initial != null) return initial;
      return "context.knobs.boolean(label: '${_escape(label)}', "
          'initialValue: false) ? const Icon(Icons.widgets_outlined) : null';
    }
    return initial ?? 'const Icon(Icons.widgets_outlined)';
  }
  if (nullable) return initial ?? 'null';
  if (initial != null) return initial;

  throw FormatException(
    'Cannot generate ${parameter.type} ${parameter.name}; add a manual '
    'Widgetbook use case or extend the constructor generator.',
  );
}

String _lowerCamel(String value) => value.isEmpty ? value : '${value[0].toLowerCase()}${value.substring(1)}';

String _humanize(String value) {
  final spaced = value.replaceAllMapped(RegExp(r'(?<=[a-z0-9])(?=[A-Z])'), (_) => ' ');
  return '${spaced[0].toUpperCase()}${spaced.substring(1)}';
}

String _kebab(String value) =>
    value.replaceAllMapped(RegExp(r'(?<=[a-z0-9])(?=[A-Z])'), (_) => '-').replaceAll('_', '-').toLowerCase();

String _escape(String value) => value.replaceAll(r'\', r'\\').replaceAll("'", r"\'");

final class _CatalogWidget {
  const _CatalogWidget({required this.className, required this.parameters});

  final String className;
  final List<_CatalogParameter> parameters;
}

final class _CatalogParameter {
  const _CatalogParameter({
    required this.name,
    required this.type,
    required this.defaultValue,
    required this.isRequired,
  });

  final String name;
  final String type;
  final String? defaultValue;
  final bool isRequired;
}
