import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_config_provider.g.dart';

/// Returns startup configuration, failing while configuration is unavailable.
@Riverpod(keepAlive: true)
AppConfig appConfig(Ref ref) {
  final configuration = ref.watch(sessionViewProvider).appConfig;
  if (configuration == null) throw StateError('AppConfig is unavailable before startup completes');
  return configuration;
}
