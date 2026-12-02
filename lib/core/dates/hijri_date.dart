import 'package:hijri/hijri_calendar.dart';

import '../../shared/widgets/app_widgets.dart';

String arabicHijriDate(DateTime date) {
  const months = [
    'محرم',
    'صفر',
    'ربيع الأول',
    'ربيع الآخر',
    'جمادى الأولى',
    'جمادى الآخرة',
    'رجب',
    'شعبان',
    'رمضان',
    'شوال',
    'ذو القعدة',
    'ذو الحجة',
  ];
  final h = HijriCalendar.fromDate(date);
  return '${arabicNumber(h.hDay)} ${months[h.hMonth - 1]} ${arabicNumber(h.hYear)} هـ';
}
