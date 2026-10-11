import 'package:freezed_annotation/freezed_annotation.dart';

part 'authentication.freezed.dart';

/// Identity returned by authentication without retaining SDK credentials.
@freezed
abstract class AuthenticatedUser with _$AuthenticatedUser {
  /// Creates the identity exposed by an authenticated session.
  const factory AuthenticatedUser({required String userId, required String displayName}) = _AuthenticatedUser;
}

/// Authentication lifecycle state exposed independently of the SDK.
sealed class AuthenticationState {
  const AuthenticationState();
}

/// No usable login session is currently available.
@freezed
abstract class AuthenticationSignedOut extends AuthenticationState with _$AuthenticationSignedOut {
  /// Creates a state with no authenticated identity.
  const factory AuthenticationSignedOut() = _AuthenticationSignedOut;
  const AuthenticationSignedOut._() : super();
}

/// A usable login session and its authenticated identity.
@freezed
abstract class AuthenticationSignedIn extends AuthenticationState with _$AuthenticationSignedIn {
  /// Creates a signed-in state for the supplied identity.
  const factory AuthenticationSignedIn(AuthenticatedUser user) = _AuthenticationSignedIn;
  const AuthenticationSignedIn._() : super();
}

/// Previously available credentials can no longer authorize a session.
@freezed
abstract class AuthenticationExpired extends AuthenticationState with _$AuthenticationExpired {
  /// Creates a state requiring renewed authentication.
  const factory AuthenticationExpired() = _AuthenticationExpired;
  const AuthenticationExpired._() : super();
}

/// Normalized authentication failures available to application state owners.
enum AuthenticationFailureKind {
  /// The operation was cancelled before completion.
  cancelled,

  /// The operation failed because network access was unavailable.
  network,

  /// Authentication settings are missing or invalid.
  invalidConfiguration,

  /// The required platform authentication adapter is unavailable.
  unavailable,

  /// Credentials no longer authorize a usable session.
  expired,

  /// The failure could not be classified more precisely.
  unknown,
}

/// Authentication failure with a typed category and optional adapter code.
final class AuthenticationException implements Exception {
  /// Captures the typed failure and its available diagnostic details.
  const AuthenticationException(this.kind, {this.code});

  /// Typed failure category consumed by the owning application state.
  final AuthenticationFailureKind kind;

  /// Optional stable adapter or server failure code.
  final String? code;
}

/// Login-session owner. Implementations hide Auth0 and platform WebView types.
abstract interface class AuthenticationService {
  /// Restores usable SDK-managed credentials or returns an unauthenticated state.
  Future<AuthenticationState> restore();

  /// Starts interactive authentication and returns the signed-in identity.
  Future<AuthenticationSignedIn> signIn();

  /// Ends authentication through the SDK and releases the current login session.
  Future<void> signOut();

  /// Reads the SDK-managed token without retaining it in app state.
  Future<String?> accessToken();

  /// Forces one SDK-managed token renewal after a backend authentication rejection.
  Future<String?> refreshAccessToken();

  /// Removes SDK-stored credentials after backend authentication rejection.
  Future<void> clearCredentials();
}
