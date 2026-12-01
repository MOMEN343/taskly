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
    final dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return List.generate(5, (index) {
      final date = now.add(Duration(days: index - 2));
      final isToday =
          date.day == now.day &&
          date.month == now.month &&
          date.year == now.year;

      return WeekDayItem(
        dayName: dayNames[date.weekday - 1],
        dayNumber: date.day.toString().padLeft(2, '0'),
        isToday: isToday,
      );
    });
  }

  static String formatCurrentTime([DateTime? dateTime]) {
    final now = dateTime ?? DateTime.now();
    final hour = now.hour;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final formattedHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    return '$formattedHour:$minute $period';
  }
}
