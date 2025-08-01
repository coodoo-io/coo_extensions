/// Extension on the DateTime class providing additional functionality related to date and time.
extension DateTimeExtension on DateTime {
  /// Indicates whether the DateTime object represents today's date.
  bool get isToday {
    final now = DateTime.now();
    return now.day == day && now.month == month && now.year == year;
  }

  /// Indicates whether the DateTime object represents yesterday's date.
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return yesterday.day == day &&
        yesterday.month == month &&
        yesterday.year == year;
  }

  /// Indicates whether the DateTime object belongs to the same year as the current date and time.
  bool get isThisYear {
    return DateTime.now().year == year;
  }

  /// Indicates whether two DateTime objects are in the same year.
  bool isSameYear(DateTime date) {
    return year == date.year;
  }

  /// Indicates whether two DateTime objects are in the same month.
  bool isSameMonth(DateTime date) {
    return year == date.year && month == date.month;
  }

  /// Indicates whether two DateTime objects are on the same day.
  bool isSameDay(DateTime date) {
    return year == date.year && month == date.month && day == date.day;
  }

  /// Checks if the current DateTime instance is after or equal to the given [dateTime].
  /// Returns `true` if it is, `false` otherwise.
  bool isAfterOrEqual(DateTime dateTime) {
    final isAtSameMomentAs = dateTime.isAtSameMomentAs(this);
    return isAtSameMomentAs | isAfter(dateTime);
  }

  /// Checks if the current DateTime instance is before or equal to the given [dateTime].
  /// Returns `true` if it is, `false` otherwise.
  bool isBeforeOrEqual(DateTime dateTime) {
    final isAtSameMomentAs = dateTime.isAtSameMomentAs(this);
    return isAtSameMomentAs | isBefore(dateTime);
  }

  /// Checks if the current DateTime instance falls between the provided [fromDateTime] and [toDateTime].
  ///
  /// Returns `true` if the current DateTime instance is after or equal to [fromDateTime]
  /// and before or equal to [toDateTime], otherwise returns `false`.
  ///
  /// This method internally uses [isAfterOrEqual] and [isBeforeOrEqual] methods to determine
  /// if the current DateTime instance is within the specified range.
  bool isBetween(
    DateTime fromDateTime,
    DateTime toDateTime,
  ) {
    final isAfter = isAfterOrEqual(fromDateTime);
    final isBefore = isBeforeOrEqual(toDateTime);
    return isAfter && isBefore;
  }

  ///
  /// Returns the calendar week of the year for this date.
  ///
  int calendarWeek() {
    // Add 3 to always compare with January 4th, which is always in week 1
    // Add 7 to index weeks starting with 1 instead of 0
    final weekOfYear = ((ordinalDate - weekday + 10) ~/ 7);

    // If the week number equals zero, it means that the given date belongs to the preceding (week-based) year.
    if (weekOfYear == 0) {
      // The 28th of December is always in the last week of the year
      return DateTime(year - 1, 12, 28).calendarWeek();
    }

    // If the week number equals 53, one must check that the date is not actually in week 1 of the following year
    if (weekOfYear == 53 &&
        DateTime(year, 1, 1).weekday != DateTime.thursday &&
        DateTime(year, 12, 31).weekday != DateTime.thursday) {
      return 1;
    }

    return weekOfYear;
  }

  /// The ordinal date, the number of days since December 31st the previous year.
  ///
  /// January 1st has the ordinal date 1
  ///
  /// December 31st has the ordinal date 365, or 366 in leap years
  int get ordinalDate {
    const offsets = [0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334];
    return offsets[month - 1] + day + (isLeapYear && month > 2 ? 1 : 0);
  }

  /// True if this date is on a leap year.
  bool get isLeapYear {
    return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
  }
}
