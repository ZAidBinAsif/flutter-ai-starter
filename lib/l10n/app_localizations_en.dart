// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Flutter AI Starter';

  @override
  String get homeTitle => 'Agent-native Flutter';

  @override
  String get homeDescription =>
      'A qualified base app where architecture rules, tests, and agent workflows are wired together.';

  @override
  String get homeLoadButton => 'Load proof feature';

  @override
  String get homeRetryButton => 'Try again';

  @override
  String get homeLoading => 'Loading the proof feature';

  @override
  String homeLoadedCount(int count) {
    return 'Loaded $count architecture checks';
  }

  @override
  String get homeError => 'The proof feature could not load.';
}
