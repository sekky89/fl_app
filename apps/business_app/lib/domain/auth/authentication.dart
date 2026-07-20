import 'package:freezed_annotation/freezed_annotation.dart';

part 'authentication.freezed.dart';

@freezed
abstract class AuthenticatedUser with _$AuthenticatedUser {
  const factory AuthenticatedUser({required String userId, required String displayName}) = _AuthenticatedUser;
}

sealed class AuthenticationState {
  const AuthenticationState();
}

@freezed
abstract class AuthenticationSignedOut extends AuthenticationState with _$AuthenticationSignedOut {
  const AuthenticationSignedOut._() : super();

  const factory AuthenticationSignedOut() = _AuthenticationSignedOut;
}

@freezed
abstract class AuthenticationSignedIn extends AuthenticationState with _$AuthenticationSignedIn {
  const AuthenticationSignedIn._() : super();

  const factory AuthenticationSignedIn(AuthenticatedUser user) = _AuthenticationSignedIn;
}

@freezed
abstract class AuthenticationExpired extends AuthenticationState with _$AuthenticationExpired {
  const AuthenticationExpired._() : super();

  const factory AuthenticationExpired() = _AuthenticationExpired;
}

enum AuthenticationFailureKind { cancelled, network, invalidConfiguration, unavailable, unknown }

final class AuthenticationException implements Exception {
  const AuthenticationException(this.kind, {this.code});

  final AuthenticationFailureKind kind;
  final String? code;
}

/// Login-session owner. Implementations hide Auth0 and platform WebView types.
abstract interface class AuthenticationService {
  AuthenticationState get currentState;

  Stream<AuthenticationState> get stateChanges;

  Future<AuthenticationState> restore();

  Future<AuthenticationSignedIn> signIn();

  Future<void> signOut();
}

/// Supplies API credentials without exposing their persistence mechanism.
abstract interface class AccessTokenProvider {
  Future<String?> accessToken({bool forceRefresh = false});
}
