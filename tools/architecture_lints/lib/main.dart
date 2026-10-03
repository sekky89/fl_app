import 'package:analysis_server_plugin/plugin.dart';
import 'package:analysis_server_plugin/registry.dart';
import 'package:architecture_lints/src/rules.dart';

/// Entry point loaded by the analysis server.
final plugin = ArchitecturePlugin();

/// Registers the application's resolved architecture diagnostics.
class ArchitecturePlugin extends Plugin {
  @override
  String get name => 'Application architecture';

  @override
  void register(PluginRegistry registry) {
    for (final kind in ArchitectureCheck.values) {
      registry.registerLintRule(ArchitectureRule(kind));
    }
  }
}
