import 'package:fl_app/routing/fixed_routes.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('generated fixed routes expose stable typed locations', () {
    expect(const SplashRoute().location, '/splash');
    expect(const LoginRoute().location, '/login');
    expect(const SessionLoadingRoute().location, '/session-loading');
    expect(const ConfigurationErrorRoute().location, '/configuration-error');
    expect(const MenuRoute().location, '/menu');
  });

  test('generated app routes contain only the fixed route graph', () {
    expect($appRoutes, hasLength(5));
  });
}
