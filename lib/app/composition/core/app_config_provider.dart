import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/config/app_config.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_config_provider.g.dart';

@Riverpod(keepAlive: true)
AppConfig appConfig(Ref ref) {
  final configuration = ref.watch(sessionControllerProvider).appConfig;
  if (configuration == null) throw StateError('AppConfig is unavailable before startup completes');
  return configuration;
}
