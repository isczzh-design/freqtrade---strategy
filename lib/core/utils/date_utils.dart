import 'package:intl/intl.dart';

class AppDateUtils {
  static final DateFormat _dateFormat = DateFormat('yyyy-MM-dd');

  static String toDateKey(DateTime date) => _dateFormat.format(date);

  static DateTime fromDateKey(String value) => _dateFormat.parse(value);

  static DateTime dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

  static bool isOnOrBefore(String dueDate, DateTime target) {
    return !fromDateKey(dueDate).isAfter(dateOnly(target));
  }
}
