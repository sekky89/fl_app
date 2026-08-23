import 'package:analyzer/dart/constant/value.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:build/build.dart';
import 'package:source_gen/source_gen.dart';

final class DevelopmentTraceGenerator extends Generator {
  const DevelopmentTraceGenerator();

  @override
  String generate(LibraryReader library, BuildStep buildStep) =>
      library.classes.map(_generateClass).where((source) => source.isNotEmpty).join('\n\n');

  String _generateClass(ClassElement element) {
    final classTraced = _traceAnnotation(element) != null;
    final methods = element.methods.where((method) => !method.isPrivate && !method.isStatic && !method.isOperator);
    final tracedMethods = methods.where((method) => classTraced || _traceAnnotation(method) != null).toList();
    if (tracedMethods.isEmpty) return '';
    if (!element.isAbstract) {
      throw InvalidGenerationSourceError(
        '@DevelopmentTrace requires an abstract interface so the generated proxy does not depend on implementation details.',
        element: element,
      );
    }
    if (element.typeParameters.isNotEmpty) {
      throw InvalidGenerationSourceError('@DevelopmentTrace does not support generic classes.', element: element);
    }
    final className = element.name;
    if (className == null) return '';
    final layer = className.endsWith('Repository') ? 'repository' : 'useCase';
    final methodSources = methods.map(
      (method) => _generateMethod(
        method,
        layer: layer,
        target: className,
        traced: classTraced || _traceAnnotation(method) != null,
      ),
    );
    return '''
final class ${className}DevelopmentTraceProxy implements $className {
  const ${className}DevelopmentTraceProxy(this._target, this._runtime);

  final $className _target;
  final DevelopmentTraceRuntime _runtime;

${methodSources.join('\n\n')}
}''';
  }

  String _generateMethod(MethodElement method, {required String layer, required String target, required bool traced}) {
    final methodName = method.name;
    if (methodName == null) return '';
    final returnType = method.returnType.getDisplayString();
    final typeParameters = _typeParameters(method.typeParameters);
    final parameters = _parameters(method.formalParameters);
    final invocation =
        '_target.$methodName${_typeArguments(method.typeParameters)}(${_arguments(method.formalParameters)})';
    final directBody = '=> $invocation;';
    final body = traced
        ? '''=> _runtime.${_runtimeMethod(method.returnType)}(
      layer: '$layer',
      target: '$target',
      method: '$methodName',
      positionalArguments: [${_positionalValues(method.formalParameters)}],
      namedArguments: {${_namedValues(method.formalParameters)}},
      invoke: () => $invocation,
    );'''
        : directBody;
    return '''  @override
  $returnType $methodName$typeParameters($parameters) $body''';
  }

  String _runtimeMethod(DartType returnType) =>
      returnType is InterfaceType && returnType.element.name == 'Future' ? 'future' : 'sync';

  String _typeParameters(List<TypeParameterElement> parameters) {
    if (parameters.isEmpty) return '';
    return '<${parameters.map((parameter) {
      final bound = parameter.bound;
      return bound == null ? parameter.name : '${parameter.name} extends ${bound.getDisplayString()}';
    }).join(', ')}>';
  }

  String _typeArguments(List<TypeParameterElement> parameters) =>
      parameters.isEmpty ? '' : '<${parameters.map((parameter) => parameter.name).join(', ')}>';

  String _parameters(List<FormalParameterElement> parameters) {
    final requiredPositional = parameters.where((parameter) => parameter.isRequiredPositional).map(_parameter);
    final optionalPositional = parameters.where((parameter) => parameter.isOptionalPositional).map(_parameter);
    final named = parameters.where((parameter) => parameter.isNamed).map(_parameter);
    return [
      ...requiredPositional,
      if (optionalPositional.isNotEmpty) '[${optionalPositional.join(', ')}]',
      if (named.isNotEmpty) '{${named.join(', ')}}',
    ].join(', ');
  }

  String _parameter(FormalParameterElement parameter) {
    final name = parameter.name;
    final required = parameter.isRequiredNamed ? 'required ' : '';
    final defaultValue = parameter.defaultValueCode;
    return '$required${parameter.type.getDisplayString()} $name${defaultValue == null ? '' : ' = $defaultValue'}';
  }

  String _arguments(List<FormalParameterElement> parameters) => parameters
      .map((parameter) {
        final name = parameter.name;
        return parameter.isNamed ? '$name: $name' : name;
      })
      .join(', ');

  String _positionalValues(List<FormalParameterElement> parameters) =>
      parameters.where((parameter) => parameter.isPositional).map((parameter) => parameter.name).join(', ');

  String _namedValues(List<FormalParameterElement> parameters) => parameters
      .where((parameter) => parameter.isNamed)
      .map((parameter) => "'${parameter.name}': ${parameter.name}")
      .join(', ');

  DartObject? _traceAnnotation(Element element) {
    for (final annotation in element.metadata.annotations) {
      final value = annotation.computeConstantValue();
      final type = value?.type;
      if (type is InterfaceType && type.element.name == 'DevelopmentTrace') return value;
    }
    return null;
  }
}
