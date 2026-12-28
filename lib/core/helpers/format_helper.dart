import 'package:easy_localization/easy_localization.dart';

// Every number and date on the screens passes here, so they all look the same.
// Digits are always 0-9: they line up in the tables and match the invoices.
class FormatHelper {
  static final NumberFormat _money = NumberFormat('#,##0.##', 'en');
  static final NumberFormat _quantity = NumberFormat('#,##0.###', 'en');

  static String number(num? value) => _money.format(value ?? 0);
  static String money(num? value) => '${number(value)} ${'EGP'.tr()}';
  static String quantity(num? value) => _quantity.format(value ?? 0);

  // For the text fields: no commas, and empty instead of null
  static String input(num? value) {
    if (value == null) return '';
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toString();
  }

  // Accepts ١٢٫٥ and 12.5 and 1,200
  static double? parse(String? text) {
    if (text == null) return null;
    return double.tryParse(
      englishDigits(text).replaceAll('٫', '.').replaceAll(RegExp('[,٬ ]'), ''),
    );
  }

  static String englishDigits(String text) {
    const arabic = '٠١٢٣٤٥٦٧٨٩';
    return text.split('').map((char) {
      final index = arabic.indexOf(char);
      return index == -1 ? char : '$index';
    }).join();
  }

  // The server's dates are "2026-12-27"
  static String serverDate(DateTime date) =>
      DateFormat('yyyy-MM-dd', 'en').format(date);

  static String date(String? value) {
    final date = DateTime.tryParse(value ?? '');
    return date == null ? '-' : DateFormat('d/M/yyyy', 'en').format(date);
  }

  static String dateTime(String? value) {
    final date = DateTime.tryParse(value ?? '')?.toLocal();
    if (date == null) return '-';
    final time = DateFormat('h:mm', 'en').format(date);
    return '${DateFormat('d/M/yyyy', 'en').format(date)} $time ${(date.hour < 12 ? 'AM' : 'PM').tr()}';
  }

  static String month(String? value) {
    final date = DateTime.tryParse(value ?? '');
    return date == null ? '-' : DateFormat('M/yyyy', 'en').format(date);
  }
}
