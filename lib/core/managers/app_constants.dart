/// Validation, date, greeting, and calculation constants shared across the app.
abstract final class AppConstants {
  // Auth validation
  static const int minNameLength = 2;
  static const int minPasswordLength = 6;
  static const String emailAtSymbol = '@';

  // Tasks & summary
  static const int percentMultiplier = 100;
  static const double emptyProgress = 0.0;

  // Date & time formatting
  static const int weekStripDaysCount = 5;
  static const int weekStripCenterOffset = 2;
  static const int hoursInHalfDay = 12;
  static const int morningEndHour = 12;
  static const int afternoonEndHour = 17;
  static const int timePadWidth = 2;
  static const String padCharZero = '0';
  static const String amPeriod = 'AM';
  static const String pmPeriod = 'PM';
  static const List<String> shortDayNames = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  // Greetings
  static const String goodMorning = 'Good morning';
  static const String goodAfternoon = 'Good afternoon';
  static const String goodEvening = 'Good evening';
}
