import 'package:fl_app/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Localization delegates for the Material UI application shell.
///
/// The generated `AppLocalizations` delegates provide application strings only.
/// Material components require the delegates from `material_ui` so that
/// framework-provided labels and date formats use the active locale.
const List<LocalizationsDelegate<dynamic>> appLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
];
