// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Salama';

  @override
  String get retry => 'Retry';

  @override
  String get noInternet => 'No internet connection.';

  @override
  String get somethingWentWrong => 'Something went wrong. Please try again.';
}
