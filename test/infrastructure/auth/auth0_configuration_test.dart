import 'package:fl_app/app/composition/auth/auth0_composition_providers.dart';
import 'package:fl_app/infrastructure/auth/auth0_configuration.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('equivalent configurations identify the same authentication provider', () {
    final first = Auth0Configuration(domain: 'example.auth0.com', clientId: 'client');
    final second = Auth0Configuration(domain: 'example.auth0.com', clientId: 'client');

    expect(first, second);
    expect(first.hashCode, second.hashCode);
    expect(auth0AuthenticationServiceProvider(first), auth0AuthenticationServiceProvider(second));
    expect(
      auth0AuthenticationServiceProvider(first),
      isNot(auth0AuthenticationServiceProvider(second.copyWith(clientId: 'other'))),
    );
  });

  test('scope input cannot change a configuration after construction', () {
    final scopes = <String>{'openid'};
    final configuration = Auth0Configuration(domain: 'example.auth0.com', clientId: 'client', scopes: scopes);

    scopes.add('profile');

    expect(configuration.scopes, {'openid'});
    expect(() => configuration.scopes.add('email'), throwsUnsupportedError);
  });
}
