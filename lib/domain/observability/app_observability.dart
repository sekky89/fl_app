import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_observability.freezed.dart';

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
  authenticationAdapterFailed('auth.native_adapter.failed'),

  /// A logistics action raised an unexpected adapter or programming failure.
  logisticsOperationUnexpected('logistics.operation.unexpected');

  const AppLogEvent(this.id);

  /// Stable event identifier used in diagnostic output.
  final String id;
}

/// Non-empty correlation identifier for one application operation.
@freezed
abstract class LogOperationId with _$LogOperationId {
  /// Creates an operation identifier, asserting it is non-empty.
  @Assert("value != ''", 'Operation identifiers must not be empty.')
  const factory LogOperationId(String value) = _LogOperationId;
}

/// Immutable diagnostic metadata accompanying an application event.
@freezed
abstract class AppLogContext with _$AppLogContext {
  /// Copies caller metadata so later mutations cannot change this context.
  factory AppLogContext({LogOperationId? operationId, @Default({}) Map<String, String> attributes}) = _AppLogContext;

  AppLogContext._({required Map<String, String> attributes}) : attributes = Map.unmodifiable(attributes);

  /// Optional correlation identifier for the owning operation.
  /// Unmodifiable diagnostic attributes supplied by the caller.
  final Map<String, String> attributes;
}

/// Application diagnostics boundary independent of logging backends.
abstract interface class AppLogger {
  /// Records a development diagnostic event.
  void debug(AppLogEvent event, {AppLogContext? context});

  /// Records an informational application event.
  void info(AppLogEvent event, {AppLogContext? context});

  /// Records a recoverable application warning.
  void warning(AppLogEvent event, {AppLogContext? context});

  /// Records a failure with its diagnostic error and stack trace.
  void error(AppLogEvent event, Object error, StackTrace stackTrace, {AppLogContext? context});
}
