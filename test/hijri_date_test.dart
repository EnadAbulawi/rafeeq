import 'package:flutter_test/flutter_test.dart';
import 'package:rafeeq/core/dates/hijri_date.dart';

void main() {
  test('formats the published Umm al-Qura example in Arabic', () {
    expect(arabicHijriDate(DateTime(2018, 11, 12)), '٤ ربيع الأول ١٤٤٠ هـ');
  });
  test('uses the local calendar day and updates after midnight', () {
    expect(
      arabicHijriDate(DateTime(2018, 11, 12, 23, 59)),
      '٤ ربيع الأول ١٤٤٠ هـ',
    );
    expect(arabicHijriDate(DateTime(2018, 11, 13)), '٥ ربيع الأول ١٤٤٠ هـ');
  });
}
