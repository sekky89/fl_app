import 'package:fl_app/infrastructure/auth/auth0_configuration.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('equivalent configurations have stable value equality', () {
    final first = Auth0Configuration(domain: 'example.auth0.com', clientId: 'client');
    final second = Auth0Configuration(domain: 'example.auth0.com', clientId: 'client');

    expect(first, second);
    expect(first.hashCode, second.hashCode);
  });

  test('scope input cannot change a configuration after construction', () {
    final scopes = <String>{'openid'};
    final configuration = Auth0Configuration(domain: 'example.auth0.com', clientId: 'client', scopes: scopes);

    scopes.add('profile');

    expect(configuration.scopes, {'openid'});
    expect(() => configuration.scopes.add('email'), throwsUnsupportedError);
  });
}
