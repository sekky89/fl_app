import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth0_configuration.freezed.dart';

/// Auth0 connection and callback settings with immutable requested scopes.
@freezed
abstract class Auth0Configuration with _$Auth0Configuration {
  /// Captures Auth0 settings and copies requested scopes into an immutable set.
  factory Auth0Configuration({
    required String domain,
    required String clientId,
    String? audience,
    String? organizationId,
    String? webRedirectUrl,
    String? webReturnToUrl,
    @Default(true) bool useHttpsCallback,
    @Default({'openid', 'profile', 'email', 'offline_access'}) Set<String> scopes,
  }) = _Auth0Configuration;
  Auth0Configuration._({required Set<String> scopes}) : scopes = Set.unmodifiable(scopes);

  /// Unmodifiable OAuth scopes requested during authentication.
  final Set<String> scopes;

  /// Whether the required Auth0 domain and client identifier are non-empty.
  bool get isValid => domain.trim().isNotEmpty && clientId.trim().isNotEmpty;
}
