import 'package:shamsi_date/shamsi_date.dart';

class UiTools {
  static const List<String> gregorianMonthName = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const List<String> persianMonthName = [
    'حمل',
    'ثور',
    'جوزا',
    'سرطان',
    'اسد',
    'سنبله',
    'میزان',
    'عقرب',
    'قوس',
    'جدی',
    'دلو',
    'حوت',
  ];

  static String dateSummarizer(String date, String lang) {
    final parsedDate = DateTime.tryParse(date);
    if (parsedDate == null) return '';

    if (lang == 'fa') {
      final shamsiDate = Jalali.fromDateTime(parsedDate);
      return '${persianMonthName[shamsiDate.month - 1]} ${shamsiDate.day}';
    }

    return '${gregorianMonthName[parsedDate.month - 1]} ${parsedDate.day}';
  }
}
