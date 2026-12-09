import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

enum NoticeCategory {
  classes,
  exams,
  general;

  static NoticeCategory fromWire(String value) {
    return switch (value.toLowerCase()) {
      'classes' => NoticeCategory.classes,
      'exams' => NoticeCategory.exams,
      _ => NoticeCategory.general,
    };
  }
}

enum NoticeFilter { all, unread, exams, classes }

@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
  }) = _Notice;

  String titleForLocale(String languageCode) => languageCode == 'bn' ? titleBn : titleEn;

  String bodyForLocale(String languageCode) => languageCode == 'bn' ? bodyBn : bodyEn;
}
