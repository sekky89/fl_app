/// Identifies one authenticated login-session lifetime.
final class LoginSessionId {
  const LoginSessionId(this.value) : assert(value != '');

  final String value;

  @override
  bool operator ==(Object other) => other is LoginSessionId && other.value == value;

  @override
  int get hashCode => value.hashCode;
}
