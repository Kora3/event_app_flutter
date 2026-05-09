import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

class DateHandler {

  final locale = 'fr';

  String myDate(DateTime dateTime) {
    initializeDateFormatting(locale);

    if(dateTime.isToday()) {
      return messageDate(dateTime);
    } else {
      DateFormat format = DateFormat.yMMMd(locale);
      return format.format(dateTime).toString();
    }
  }

  String messageDate(DateTime dateTime) {
    initializeDateFormatting(locale);
    return DateFormat.Hm(locale).format(dateTime);
  }

  String finalDate(DateTime dateTime) {
    initializeDateFormatting(locale);
    return DateFormat('d MMM yyyy HH:mm', locale).format(dateTime);
  }
}

extension DateHelpers on DateTime {
  bool isSameDate(DateTime other) {
    return year == other.year && month == other.month
        && day == other.day;
  }

  bool isToday() {
    final now = DateTime.now();
    return now.day == day &&
        now.month == month &&
        now.year == year;
  }

  bool isYesterday() {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return yesterday.day == day &&
        yesterday.month == month &&
        yesterday.year == year;
  }
}
