import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth0_configuration.freezed.dart';

@freezed
abstract class Auth0Configuration with _$Auth0Configuration {
  Auth0Configuration._({required Set<String> scopes}) : scopes = Set.unmodifiable(scopes);

  factory Auth0Configuration({
    required String domain,
    required String clientId,
    String? audience,
    String? webRedirectUrl,
    String? webReturnToUrl,
    @Default(true) bool useHttpsCallback,
    @Default({'openid', 'profile', 'email', 'offline_access'}) Set<String> scopes,
  }) = _Auth0Configuration;

  final Set<String> scopes;

  bool get isValid => domain.trim().isNotEmpty && clientId.trim().isNotEmpty;
}
