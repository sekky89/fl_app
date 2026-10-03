/// Stable diagnostic event identifiers shared by application adapters.
enum AppLogEvent {
  /// An unhandled Flutter framework error was observed.
  flutterFrameworkUnhandled('flutter.framework.unhandled'),

  /// An unhandled asynchronous Dart error was observed.
  dartAsyncUnhandled('dart.async.unhandled'),

  /// An application startup step began.
  startupStepStarted('startup.step.started'),

  /// An application startup step completed.
  startupStepCompleted('startup.step.completed'),

  /// An application startup step failed.
  startupStepFailed('startup.step.failed'),

  /// An HTTP response could not be decoded.
  responseDecodeFailed('http.response.decode_failed'),

  /// A route was pushed onto the navigation stack.
  navigationPushed('navigation.route.pushed'),

  /// A route was popped from the navigation stack.
  navigationPopped('navigation.route.popped'),

  /// The current state rejected a back-navigation request.
  navigationBackRejected('navigation.back.rejected'),

  /// A navigation intent failed route validation.
  navigationIntentRejected('navigation.intent.rejected'),

  /// A push request was ignored because that screen was already active.
  navigationDuplicateScreenIgnored('navigation.push.ignored'),

  /// Restoration of SDK-managed authentication began.
  authenticationRestoreStarted('auth.session.restore_started'),

  /// Authentication transitioned to a usable signed-in identity.
  authenticationSignedIn('auth.session.signed_in'),

  /// Authentication transitioned to signed out.
  authenticationSignedOut('auth.session.signed_out'),

  /// Authentication transitioned to expired credentials.
  authenticationExpired('auth.session.expired'),

  /// A platform authentication adapter operation failed.
  authenticationAdapterFailed('auth.native_adapter.failed');

  const AppLogEvent(this.id);

  /// Stable event identifier used in diagnostic output.
  final String id;
}

/// Non-empty correlation identifier for one application operation.
final class LogOperationId {
  /// Creates an operation identifier, asserting it is non-empty.
  const LogOperationId(this.value) : assert(value != '', 'Operation identifiers must not be empty.');

  /// Correlation value for the owning operation.
  final String value;
}

/// Immutable diagnostic metadata accompanying an application event.
final class AppLogContext {
  /// Copies caller metadata so later mutations cannot change this context.
  AppLogContext({this.operationId, Map<String, String> attributes = const {}})
    : attributes = Map.unmodifiable(attributes);

  /// Creates diagnostic context without attributes or operation correlation.
  const AppLogContext.empty() : operationId = null, attributes = const {};

  /// Optional correlation identifier for the owning operation.
  final LogOperationId? operationId;

  /// Unmodifiable diagnostic attributes supplied by the caller.
  final Map<String, String> attributes;
}

/// Application diagnostics boundary independent of logging backends.
abstract interface class AppLogger {
  /// Records a development diagnostic event.
  void debug(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()});

  /// Records an informational application event.
  void info(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()});

  /// Records a recoverable application warning.
  void warning(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()});

  /// Records a failure with its diagnostic error and stack trace.
  void error(
    AppLogEvent event,
    Object error,
    StackTrace stackTrace, {
    AppLogContext context = const AppLogContext.empty(),
  });
}
