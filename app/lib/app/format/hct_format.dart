import 'package:intl/intl.dart';

/// Every number and date in the app goes through here. Latin digits,
/// always, whatever the locale says.
abstract final class HctFormat {
  static final _int = NumberFormat.decimalPattern('en');
  static final _money = NumberFormat.decimalPattern('en');
  static final _dayMonth = DateFormat('d MMMM y', 'ar');
  static final _short = DateFormat('dd/MM/yyyy', 'en');
  static final _time = DateFormat('h:mm a', 'ar');
  static final _weekday = DateFormat('EEEE d MMMM y', 'ar');
  static final _month = DateFormat('MMMM', 'ar');

  static String integer(num value) => _int.format(value);

  static String money(num value) => '${_money.format(value)} ج.م';

  static String date(DateTime date) => _toLatin(_dayMonth.format(date));

  static String dateLong(DateTime date) =>
      _toLatin(_weekday.format(date));

  static String dateShort(DateTime date) => _short.format(date);

  /// The month on its own, for a caption that scopes a count.
  static String monthName(DateTime date) => _toLatin(_month.format(date));

  static String timeOfDay(DateTime date) => _toLatin(_time.format(date));

  /// Wrap a bare number or code so it cannot be reordered inside an
  /// Arabic sentence.
  static String isolated(String value) => '\u2066$value\u2069';

  static String _toLatin(String input) {
    const arabic = '٠١٢٣٤٥٦٧٨٩';
    const persian = '۰۱۲۳۴۵۶۷۸۹';
    final out = StringBuffer();
    for (final rune in input.runes) {
      final c = String.fromCharCode(rune);
      final i = arabic.indexOf(c);
      final j = persian.indexOf(c);
      if (i >= 0) {
        out.write(i);
      } else if (j >= 0) {
        out.write(j);
      } else {
        out.write(c);
      }
    }
    return out.toString();
  }
}
