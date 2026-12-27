import '../managers/app_constants.dart';

class GreetingUtil {
  GreetingUtil._();

  static String get greeting {
    final hour = DateTime.now().hour;
    if (hour < AppConstants.morningEndHour) {
      return AppConstants.goodMorning;
    } else if (hour < AppConstants.afternoonEndHour) {
      return AppConstants.goodAfternoon;
    } else {
      return AppConstants.goodEvening;
    }
  }
}
