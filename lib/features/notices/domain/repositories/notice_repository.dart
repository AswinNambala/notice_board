import 'package:notice_board/features/notices/domain/entities/notice.dart';

enum NoticeFailureKind { offline, loadFailed, saveFailed, notFound }

class NoticeException implements Exception {
  const NoticeException(this.kind);

  final NoticeFailureKind kind;

  @override
  String toString() => 'NoticeException($kind)';
}

abstract interface class NoticeRepository {
  Future<List<Notice>> getNotices({bool unreadOnly = false});

  Future<void> markAsRead(String id);

  Future<void> markAsUnread(String id);

  Future<int> markAllAsRead();
}

abstract interface class NoticeDebugControls {
  bool get failNextLoad;
  set failNextLoad(bool value);

  bool get failNextSave;
  set failNextSave(bool value);
}
