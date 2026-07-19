// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'FieldFlow';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginDescription => 'Sign in to load the workflows available to you.';

  @override
  String get loginAction => 'Sign in';

  @override
  String get loadingSession => 'Loading your workspace';

  @override
  String get menuTitle => 'Work menu';

  @override
  String menuGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get menuDescription => 'Choose a workflow to begin.';

  @override
  String get logout => 'Sign out';

  @override
  String get retry => 'Try again';

  @override
  String get configurationError => 'Could not load the work configuration.';

  @override
  String get stepOneCaption => 'Step 1 of 2';

  @override
  String get stepTwoCaption => 'Step 2 of 2';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get emptyList => 'There are no items to display.';

  @override
  String get loadError => 'The list could not be loaded.';

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get previewAction => 'Preview action';

  @override
  String get previewMessage => 'Action execution will be connected after its API contract is finalized.';
}
