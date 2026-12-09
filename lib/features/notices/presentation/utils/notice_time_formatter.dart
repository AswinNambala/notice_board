import 'package:easy_localization/easy_localization.dart';

String formatLocalizedNumber(int value, String languageCode) {
  final raw = value.toString();
  if (languageCode != 'bn') return raw;
  return _toBanglaDigits(raw);
}

String formatNoticePublishedTime(String publishedAt, String languageCode, {DateTime? now}) {
  final parts = publishedAt.split(':');
  if (parts.length < 2) {
    return languageCode == 'bn' ? _toBanglaDigits(publishedAt) : publishedAt;
  }

  final hour = int.tryParse(parts[0]);
  final minute = int.tryParse(parts[1]);
  final second = parts.length > 2 ? int.tryParse(parts[2]) ?? 0 : 0;
  if (hour == null || minute == null) {
    return languageCode == 'bn' ? _toBanglaDigits(publishedAt) : publishedAt;
  }

  final current = now ?? DateTime.now();
  final published = DateTime(current.year, current.month, current.day, hour, minute, second);
  final diff = current.difference(published);

  if (diff.inMinutes >= 0 && diff.inMinutes < 1) {
    return 'time.just_now'.tr();
  }
  if (diff.inMinutes >= 1 && diff.inMinutes < 60) {
    return 'time.minutes_ago'.tr(namedArgs: {'count': formatLocalizedNumber(diff.inMinutes, languageCode)});
  }
  if (diff.inHours >= 1 && diff.inHours < 12) {
    return 'time.hours_ago'.tr(namedArgs: {'count': formatLocalizedNumber(diff.inHours, languageCode)});
  }

  final hh = hour.toString().padLeft(2, '0');
  final mm = minute.toString().padLeft(2, '0');
  final formatted = '$hh:$mm';
  return 'time.today_at'.tr(namedArgs: {'time': languageCode == 'bn' ? _toBanglaDigits(formatted) : formatted});
}

String _toBanglaDigits(String input) {
  const map = {'0': '০', '1': '১', '2': '২', '3': '৩', '4': '৪', '5': '৫', '6': '৬', '7': '৭', '8': '৮', '9': '৯'};
  final buffer = StringBuffer();
  for (final codeUnit in input.split('')) {
    buffer.write(map[codeUnit] ?? codeUnit);
  }
  return buffer.toString();
}
