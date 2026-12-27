import '../managers/app_constants.dart';

class WeekDayItem {
  final String dayName;
  final String dayNumber;
  final bool isToday;

  const WeekDayItem({
    required this.dayName,
    required this.dayNumber,
    required this.isToday,
  });
}

class DateUtil {
  DateUtil._();

  static List<WeekDayItem> getCurrentWeekDays() {
    final now = DateTime.now();

    return List.generate(AppConstants.weekStripDaysCount, (index) {
      final date = now.add(
        Duration(days: index - AppConstants.weekStripCenterOffset),
      );
      final isToday =
          date.day == now.day &&
          date.month == now.month &&
          date.year == now.year;

      return WeekDayItem(
        dayName: AppConstants.shortDayNames[date.weekday - 1],
        dayNumber: date.day.toString().padLeft(
          AppConstants.timePadWidth,
          AppConstants.padCharZero,
        ),
        isToday: isToday,
      );
    });
  }

  static String formatCurrentTime([DateTime? dateTime]) {
    final now = dateTime ?? DateTime.now();
    final hour = now.hour;
    final minute = now.minute.toString().padLeft(
      AppConstants.timePadWidth,
      AppConstants.padCharZero,
    );
    final period = hour >= AppConstants.hoursInHalfDay
        ? AppConstants.pmPeriod
        : AppConstants.amPeriod;
    final formattedHour = hour == 0
        ? AppConstants.hoursInHalfDay
        : (hour > AppConstants.hoursInHalfDay
              ? hour - AppConstants.hoursInHalfDay
              : hour);
    return '$formattedHour:$minute $period';
  }
}
