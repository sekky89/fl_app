import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:analyzer/error/error.dart';

/// Architecture contracts registered as independent diagnostics.
enum ArchitectureCheck {
  /// Disallows Riverpod dependencies in domain and infrastructure.
  riverpodImport('no_riverpod_import_in_model', 'Domain and infrastructure must not depend on Riverpod.'),

  /// Keeps container creation at the bootstrap boundary.
  container(
    'no_provider_container_in_production',
    'ProviderScope owns the production container; do not create another state graph.',
  ),

  /// Keeps Repository implementations stateless.
  mutableRepository(
    'no_mutable_field_in_repository',
    'Repositories are stateless; move mutable state into its Store or ViewModel.',
  ),

  /// Keeps Repository access in ViewModels and Stores rather than Widgets.
  screenRepository(
    'no_direct_repository_provider_read_in_screen',
    'Widgets must access data through a ViewModel or Store interface, not a Repository.',
  );

  const ArchitectureCheck(this.ruleName, this.message);

  /// Stable diagnostic identifier.
  final String ruleName;

  /// Actionable diagnostic explanation.
  final String message;
}

bool _isHandwrittenProduction(String path, String content) {
  final normalized = path.replaceAll(r'\', '/');
  final allSegments = normalized.split('/');
  final libIndex = allSegments.lastIndexOf('lib');
  if (libIndex < 0) {
    return false;
  }
  final segments = allSegments.skip(libIndex + 1).toList();
  if (segments.contains('test') ||
      segments.contains('integration_test') ||
      segments.contains('generated') ||
      segments.contains('build')) {
    return false;
  }
  if (RegExp(r'\.(g|freezed|gen|drift|mocks|gr)\.dart$').hasMatch(normalized) ||
      RegExp(r'/l10n/app_localizations[^/]*\.dart$').hasMatch(normalized)) {
    return false;
  }
  return !content.split('\n').take(10).any((line) => line.contains('GENERATED CODE'));
}

/// A resolved rule enforcing one architecture contract.
class ArchitectureRule extends AnalysisRule {
  /// Creates the diagnostic for [kind].
  ArchitectureRule(this.kind) : super(name: kind.ruleName, description: kind.message);

  /// Contract selected for this rule instance.
  final ArchitectureCheck kind;
  @override
  DiagnosticCode get diagnosticCode =>
      LintCode(kind.ruleName, kind.message, uniqueName: 'architecture_lints.${kind.ruleName}');
  @override
  void registerNodeProcessors(RuleVisitorRegistry registry, RuleContext context) {
    // analysis_server_plugin 0.3.18 walks its shared visitor registry once per
    // active plugin. Restrict reports to one per node in this analysis pass.
    // This set must remain local: later analyses need to report again.
    final reportedNodes = Set<AstNode>.identity();
    final visitor = _ArchitectureVisitor(
      kind,
      (node) {
        if (reportedNodes.add(node)) {
          reportAtNode(node);
        }
      },
      () {
        final unit = context.currentUnit ?? context.definingUnit;
        return (path: unit.file.path, content: unit.content);
      },
    );
    switch (kind) {
      case ArchitectureCheck.riverpodImport:
        registry.addImportDirective(this, visitor);
      case ArchitectureCheck.container:
        registry.addInstanceCreationExpression(this, visitor);
      case ArchitectureCheck.mutableRepository:
        registry.addFieldDeclaration(this, visitor);
      case ArchitectureCheck.screenRepository:
        registry.addMethodInvocation(this, visitor);
    }
  }
}

class _ArchitectureVisitor extends SimpleAstVisitor<void> {
  _ArchitectureVisitor(this.kind, this.report, this.source);
  final ArchitectureCheck kind;
  final void Function(AstNode) report;
  final ({String path, String content}) Function() source;
  bool get active => _isHandwrittenProduction(source().path, source().content);
  List<String> get segments {
    final parts = source().path.replaceAll(r'\', '/').split('/');
    return parts.skip(parts.lastIndexOf('lib') + 1).toList();
  }

  @override
  void visitImportDirective(ImportDirective node) {
    if (kind == ArchitectureCheck.riverpodImport &&
        active &&
        (segments.contains('domain') || segments.contains('infrastructure'))) {
      final uris = [node.uri.stringValue, ...node.configurations.map((configuration) => configuration.uri.stringValue)];
      if (uris.any(
        (uri) => uri != null && RegExp('^package:(flutter_riverpod|riverpod|riverpod_annotation)/').hasMatch(uri),
      )) {
        report(node);
      }
    }
    super.visitImportDirective(node);
  }

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final element = node.constructorName.element?.enclosingElement;
    if (kind == ArchitectureCheck.container &&
        active &&
        !segments.contains('bootstrap') &&
        element is InterfaceElement &&
        element.name == 'ProviderContainer' &&
        _riverpod(element)) {
      report(node);
    }
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitFieldDeclaration(FieldDeclaration node) {
    final owner = node.thisOrAncestorOfType<ClassDeclaration>();
    if (kind == ArchitectureCheck.mutableRepository &&
        active &&
        owner is ClassDeclaration &&
        _repository(owner.declaredFragment?.element.thisType) &&
        !node.fields.isFinal &&
        !node.fields.isConst) {
      node.fields.variables.forEach(report);
    }
    super.visitFieldDeclaration(node);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if (kind == ArchitectureCheck.screenRepository && active && segments.contains('ui') && _isViewAccess(node)) {
      final target = node.realTarget;
      if (target != null && _repository(target.staticType)) {
        report(target);
      }
      if (!const ['read', 'watch', 'listen'].contains(node.methodName.name) || node.argumentList.arguments.isEmpty) {
        return;
      }
      final owner = node.methodName.element?.enclosingElement;
      if (owner is InterfaceElement && const ['Ref', 'WidgetRef'].contains(owner.name) && _riverpod(owner)) {
        final argument = node.argumentList.arguments.first;
        if (_repositoryProviderExpression(argument.argumentExpression)) {
          report(argument);
        }
      }
    }
    super.visitMethodInvocation(node);
  }
}

bool _riverpod(InterfaceElement element) => const [
  'riverpod',
  'flutter_riverpod',
].contains(element.library.uri.scheme == 'package' ? element.library.uri.pathSegments.first : '');
bool _repository(DartType? type) {
  if (type is! InterfaceType) return false;
  return [type, ...type.allSupertypes].any((candidate) => candidate.element.name?.endsWith('Repository') ?? false);
}

bool _providerRepository(DartType? type) {
  if (type is! InterfaceType) return false;
  for (final candidate in [type, ...type.allSupertypes]) {
    if (!_riverpod(candidate.element)) continue;
    if (candidate.element.name == 'ProviderListenable' && candidate.typeArguments.any(_containsRepository)) return true;
  }
  return false;
}

bool _containsRepository(DartType type) {
  if (_repository(type)) return true;
  if (type is! InterfaceType) return false;
  final uri = type.element.library.uri;
  if ((uri.toString() == 'dart:async' && type.element.name == 'Future') ||
      (_riverpod(type.element) && type.element.name == 'AsyncValue')) {
    return type.typeArguments.any(_containsRepository);
  }
  return false;
}

bool _repositoryProviderExpression(Expression expression) {
  if (_providerRepository(expression.staticType)) return true;
  if (expression is MethodInvocation && const ['select', 'selectAsync'].contains(expression.methodName.name)) {
    final uri = expression.methodName.element?.library?.uri;
    if (uri?.scheme == 'package' && const ['riverpod', 'flutter_riverpod'].contains(uri!.pathSegments.first)) {
      final target = expression.realTarget;
      return target != null && _repositoryProviderExpression(target);
    }
  }
  if (expression is PropertyAccess && const ['future', 'notifier'].contains(expression.propertyName.name)) {
    final uri = expression.propertyName.element?.library?.uri;
    if (uri?.scheme == 'package' && const ['riverpod', 'flutter_riverpod'].contains(uri!.pathSegments.first)) {
      return _repositoryProviderExpression(expression.realTarget);
    }
  }
  if (expression is PrefixedIdentifier && const ['future', 'notifier'].contains(expression.identifier.name)) {
    final uri = expression.identifier.element?.library?.uri;
    if (uri?.scheme == 'package' && const ['riverpod', 'flutter_riverpod'].contains(uri!.pathSegments.first)) {
      return _repositoryProviderExpression(expression.prefix);
    }
  }
  return false;
}

bool _isViewAccess(MethodInvocation node) {
  final receiver = node.realTarget?.staticType;
  if (receiver is InterfaceType &&
      [
        receiver,
        ...receiver.allSupertypes,
      ].any((type) => type.element.name == 'WidgetRef' && _riverpod(type.element))) {
    return true;
  }
  final owner = node.thisOrAncestorOfType<ClassDeclaration>()?.declaredFragment?.element.thisType;
  return owner != null &&
      [owner, ...owner.allSupertypes].any((type) {
        final uri = type.element.library.uri;
        return uri.scheme == 'package' &&
            uri.pathSegments.first == 'flutter' &&
            const ['Widget', 'State'].contains(type.element.name);
      });
}
