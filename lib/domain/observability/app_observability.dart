enum AppLogEvent {
  flutterFrameworkUnhandled('flutter.framework.unhandled'),
  dartAsyncUnhandled('dart.async.unhandled'),
  startupStepStarted('startup.step.started'),
  startupStepCompleted('startup.step.completed'),
  startupStepFailed('startup.step.failed'),
  responseDecodeFailed('http.response.decode_failed'),
  navigationPushed('navigation.route.pushed'),
  navigationPopped('navigation.route.popped'),
  navigationBackRejected('navigation.back.rejected'),
  navigationDebugRouteRejected('navigation.debug_route.rejected'),
  navigationIntentRejected('navigation.intent.rejected'),
  navigationDuplicateScreenIgnored('navigation.push.ignored'),
  apiPerformanceProbeStarted('api.performance_probe.started'),
  apiPerformanceProbeCompleted('api.performance_probe.completed'),
  apiPerformanceProbeFailed('api.performance_probe.failed'),
  authenticationRestoreStarted('auth.session.restore_started'),
  authenticationSignedIn('auth.session.signed_in'),
  authenticationSignedOut('auth.session.signed_out'),
  authenticationExpired('auth.session.expired'),
  authenticationAdapterFailed('auth.native_adapter.failed'),
  outboxEnqueueSucceeded('outbox.enqueue.succeeded'),
  outboxEnqueueFailed('outbox.enqueue.failed'),
  outboxSendStarted('outbox.send.started'),
  outboxSendSucceeded('outbox.send.succeeded'),
  outboxSendRetryScheduled('outbox.send.retry_scheduled'),
  outboxSendPermanentlyFailed('outbox.send.permanently_failed'),
  outboxSenderFailed('outbox.sender.failed'),
  developmentTraceStarted('development.trace.started'),
  developmentTraceReturned('development.trace.returned'),
  developmentTraceFailed('development.trace.failed');

  const AppLogEvent(this.id);
  final String id;
}

final class LogOperationId {
  const LogOperationId(this.value) : assert(value != '');
  final String value;
}

final class LogFlowId {
  const LogFlowId(this.value) : assert(value != '');
  final String value;
}

final class AppLogContext {
  AppLogContext({this.operationId, this.flowId, Map<String, String> attributes = const {}})
    : attributes = Map.unmodifiable(attributes);

  const AppLogContext.empty() : operationId = null, flowId = null, attributes = const {};

  final LogOperationId? operationId;
  final LogFlowId? flowId;
  final Map<String, String> attributes;
}

abstract interface class AppLogger {
  void debug(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()});
  void info(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()});
  void warning(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()});
  void error(
    AppLogEvent event,
    Object error,
    StackTrace stackTrace, {
    AppLogContext context = const AppLogContext.empty(),
  });
}

enum AppPerformanceBoundary {
  responseDecode('response.decode'),
  audioStart('audio.start'),
  scannerStart('scanner.start'),
  scannerStop('scanner.stop'),
  scannerFeedback('scanner.feedback'),
  hapticPerform('haptic.perform'),
  outboxSend('outbox.send');

  const AppPerformanceBoundary(this.id);
  final String id;
}

abstract interface class AppPerformanceLogger {
  Future<T> trace<T>(
    AppPerformanceBoundary boundary,
    Future<T> Function() action, {
    AppLogContext context = const AppLogContext.empty(),
  });

  T traceSync<T>(
    AppPerformanceBoundary boundary,
    T Function() action, {
    AppLogContext context = const AppLogContext.empty(),
  });
}
