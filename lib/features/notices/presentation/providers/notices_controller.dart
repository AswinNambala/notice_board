import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_controller.freezed.dart';
part 'notices_controller.g.dart';

enum NoticeFeedbackKind { markReadFailed, markAllReadFailed, markUnreadFailed }

@freezed
abstract class NoticeFeedback with _$NoticeFeedback {
  const factory NoticeFeedback({required int id, required NoticeFeedbackKind kind, String? noticeId}) = _NoticeFeedback;
}

@freezed
abstract class NoticesState with _$NoticesState {
  const NoticesState._();

  const factory NoticesState({
    required List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter selectedFilter,
    String? expandedNoticeId,
    @Default(<String>{}) Set<String> inFlightNoticeIds,
    @Default(false) bool isMarkingAllRead,
    NoticeFeedback? feedback,
  }) = _NoticesState;

  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  List<Notice> get filteredNotices {
    return switch (selectedFilter) {
      NoticeFilter.all => notices,
      NoticeFilter.unread => notices.where((notice) => !notice.isRead || notice.id == expandedNoticeId).toList(),
      NoticeFilter.exams => notices.where((notice) => notice.category == NoticeCategory.exams).toList(),
      NoticeFilter.classes => notices.where((notice) => notice.category == NoticeCategory.classes).toList(),
    };
  }
}

Duration? _noAutoRetry(int retryCount, Object error) => null;

@Riverpod(retry: _noAutoRetry)
class NoticesController extends _$NoticesController {
  int _feedbackCounter = 0;

  @override
  Future<NoticesState> build() async {
    final repository = ref.watch(noticeRepositoryProvider);
    final notices = await repository.getNotices();
    return NoticesState(notices: notices);
  }

  Future<void> reload() async {
    final previousFilter = state.asData?.value.selectedFilter ?? NoticeFilter.all;
    state = const AsyncLoading();
    final repository = ref.read(noticeRepositoryProvider);
    state = await AsyncValue.guard(() async {
      final notices = await repository.getNotices();
      return NoticesState(notices: notices, selectedFilter: previousFilter);
    });
  }

  Future<void> refresh() async {
    final previousFilter = state.asData?.value.selectedFilter ?? NoticeFilter.all;
    final repository = ref.read(noticeRepositoryProvider);
    state = await AsyncValue.guard(() async {
      final notices = await repository.getNotices();
      return NoticesState(notices: notices, selectedFilter: previousFilter);
    });
  }

  void selectFilter(NoticeFilter filter) {
    final current = state.asData?.value;
    if (current == null || current.selectedFilter == filter) {
      return;
    }
    state = AsyncData(current.copyWith(selectedFilter: filter, expandedNoticeId: null));
  }

  Future<void> toggleExpandAndMarkRead(String noticeId) async {
    final current = state.asData?.value;
    if (current == null) return;

    final targetIndex = current.notices.indexWhere((n) => n.id == noticeId);
    if (targetIndex == -1) return;

    final isAlreadyExpanded = current.expandedNoticeId == noticeId;
    final nextExpandedId = isAlreadyExpanded ? null : noticeId;
    final target = current.notices[targetIndex];

    if (target.isRead || isAlreadyExpanded) {
      state = AsyncData(current.copyWith(expandedNoticeId: nextExpandedId));
      return;
    }

    if (current.inFlightNoticeIds.contains(noticeId) || current.isMarkingAllRead) {
      state = AsyncData(current.copyWith(expandedNoticeId: nextExpandedId));
      return;
    }

    final updatedNotices = _updateNoticeReadFlag(current.notices, noticeId, isRead: true);
    state = AsyncData(current.copyWith(notices: updatedNotices, expandedNoticeId: nextExpandedId, inFlightNoticeIds: {...current.inFlightNoticeIds, noticeId}));

    await _persistMarkAsRead(noticeId);
  }

  Future<void> markAsRead(String noticeId) async {
    final current = state.asData?.value;
    if (current == null) return;
    if (current.inFlightNoticeIds.contains(noticeId) || current.isMarkingAllRead) {
      return;
    }

    final index = current.notices.indexWhere((n) => n.id == noticeId);
    if (index == -1 || current.notices[index].isRead) return;

    final updatedNotices = _updateNoticeReadFlag(current.notices, noticeId, isRead: true);
    state = AsyncData(current.copyWith(notices: updatedNotices, inFlightNoticeIds: {...current.inFlightNoticeIds, noticeId}));

    await _persistMarkAsRead(noticeId);
  }

  Future<void> markAsUnread(String noticeId) async {
    final current = state.asData?.value;
    if (current == null) return;
    if (current.inFlightNoticeIds.contains(noticeId) || current.isMarkingAllRead) {
      return;
    }

    final index = current.notices.indexWhere((n) => n.id == noticeId);
    if (index == -1 || !current.notices[index].isRead) return;

    final updatedNotices = _updateNoticeReadFlag(current.notices, noticeId, isRead: false);
    state = AsyncData(current.copyWith(notices: updatedNotices, inFlightNoticeIds: {...current.inFlightNoticeIds, noticeId}));

    final repository = ref.read(noticeRepositoryProvider);
    try {
      await repository.markAsUnread(noticeId);
      final latest = state.asData?.value;
      if (latest == null) return;
      state = AsyncData(latest.copyWith(inFlightNoticeIds: _withoutId(latest.inFlightNoticeIds, noticeId)));
    } catch (_) {
      final latest = state.asData?.value;
      if (latest == null) return;
      state = AsyncData(
        latest.copyWith(
          notices: _updateNoticeReadFlag(latest.notices, noticeId, isRead: true),
          inFlightNoticeIds: _withoutId(latest.inFlightNoticeIds, noticeId),
          feedback: NoticeFeedback(id: ++_feedbackCounter, kind: NoticeFeedbackKind.markUnreadFailed, noticeId: noticeId),
        ),
      );
    }
  }

  Future<void> markAllAsRead() async {
    final current = state.asData?.value;
    if (current == null || current.isMarkingAllRead || current.unreadCount == 0) {
      return;
    }

    final previousUnreadIds = {
      for (final notice in current.notices)
        if (!notice.isRead) notice.id,
    };
    final optimisticNotices = [for (final notice in current.notices) notice.isRead ? notice : notice.copyWith(isRead: true)];

    state = AsyncData(current.copyWith(notices: optimisticNotices, isMarkingAllRead: true));

    final repository = ref.read(noticeRepositoryProvider);
    try {
      await repository.markAllAsRead();
      final latest = state.asData?.value;
      if (latest == null) return;
      state = AsyncData(latest.copyWith(isMarkingAllRead: false));
    } catch (_) {
      final latest = state.asData?.value;
      if (latest == null) return;
      final rolledBack = [for (final notice in latest.notices) previousUnreadIds.contains(notice.id) ? notice.copyWith(isRead: false) : notice];
      state = AsyncData(
        latest.copyWith(
          notices: rolledBack,
          isMarkingAllRead: false,
          feedback: NoticeFeedback(id: ++_feedbackCounter, kind: NoticeFeedbackKind.markAllReadFailed),
        ),
      );
    }
  }

  void clearFeedback() {
    final current = state.asData?.value;
    if (current == null || current.feedback == null) return;
    state = AsyncData(current.copyWith(feedback: null));
  }

  Future<void> _persistMarkAsRead(String noticeId) async {
    final repository = ref.read(noticeRepositoryProvider);
    try {
      await repository.markAsRead(noticeId);
      final latest = state.asData?.value;
      if (latest == null) return;
      state = AsyncData(latest.copyWith(inFlightNoticeIds: _withoutId(latest.inFlightNoticeIds, noticeId)));
    } catch (_) {
      final latest = state.asData?.value;
      if (latest == null) return;
      state = AsyncData(
        latest.copyWith(
          notices: _updateNoticeReadFlag(latest.notices, noticeId, isRead: false),
          inFlightNoticeIds: _withoutId(latest.inFlightNoticeIds, noticeId),
          feedback: NoticeFeedback(id: ++_feedbackCounter, kind: NoticeFeedbackKind.markReadFailed, noticeId: noticeId),
        ),
      );
    }
  }

  List<Notice> _updateNoticeReadFlag(List<Notice> notices, String id, {required bool isRead}) {
    return [for (final notice in notices) notice.id == id ? notice.copyWith(isRead: isRead) : notice];
  }

  Set<String> _withoutId(Set<String> ids, String id) {
    return {
      for (final existing in ids)
        if (existing != id) existing,
    };
  }
}
