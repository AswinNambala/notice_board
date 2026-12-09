import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_board/features/notices/presentation/providers/notices_controller.dart';

class _FakeNoticeRepository implements NoticeRepository {
  _FakeNoticeRepository(this._notices);

  List<Notice> _notices;
  bool shouldFailLoad = false;
  bool shouldFailSave = false;
  Completer<void>? markReadCompleter;
  Completer<void>? markAllReadCompleter;
  int markReadCalls = 0;
  int markAllReadCalls = 0;

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    if (shouldFailLoad) {
      throw const NoticeException(NoticeFailureKind.offline);
    }
    if (unreadOnly) {
      return _notices.where((n) => !n.isRead).toList();
    }
    return List<Notice>.from(_notices);
  }

  @override
  Future<void> markAsRead(String id) async {
    markReadCalls++;
    if (markReadCompleter != null) {
      await markReadCompleter!.future;
    }
    if (shouldFailSave) {
      throw const NoticeException(NoticeFailureKind.saveFailed);
    }
    _notices = [for (final n in _notices) n.id == id ? n.copyWith(isRead: true) : n];
  }

  @override
  Future<void> markAsUnread(String id) async {
    if (shouldFailSave) {
      throw const NoticeException(NoticeFailureKind.saveFailed);
    }
    _notices = [for (final n in _notices) n.id == id ? n.copyWith(isRead: false) : n];
  }

  @override
  Future<int> markAllAsRead() async {
    markAllReadCalls++;
    if (markAllReadCompleter != null) {
      await markAllReadCompleter!.future;
    }
    if (shouldFailSave) {
      throw const NoticeException(NoticeFailureKind.saveFailed);
    }
    final count = _notices.where((n) => !n.isRead).length;
    _notices = [for (final n in _notices) n.copyWith(isRead: true)];
    return count;
  }
}

List<Notice> _seedNotices() {
  return const [
    Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: "Tomorrow's Math class moves from 4 PM to 5 PM.",
      bodyBn: 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
      publishedAt: '09:45:00',
      isRead: false,
    ),
    Notice(
      id: 'n_002',
      category: NoticeCategory.general,
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Classes will be off on Monday for the national holiday.',
      bodyBn: 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
      publishedAt: '11:59:59',
      isRead: true,
    ),
    Notice(
      id: 'n_003',
      category: NoticeCategory.exams,
      titleEn: 'Exam reminder',
      titleBn: 'পরীক্ষার অনুস্মারক',
      bodyEn: 'Model Test 2 starts tomorrow at 10 AM. Be ready 10 minutes early.',
      bodyBn: 'মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে। ১০ মিনিট আগে প্রস্তুত থাকুন।',
      publishedAt: '16:00:01',
      isRead: false,
    ),
  ];
}

void main() {
  late _FakeNoticeRepository repository;
  late ProviderContainer container;

  setUp(() {
    repository = _FakeNoticeRepository(_seedNotices());
    container = ProviderContainer(overrides: [noticeRepositoryProvider.overrideWithValue(repository)]);
  });

  tearDown(() {
    container.dispose();
  });

  group('NoticesController', () {
    test('loads notices, computes unread count, and filters All vs Unread', () async {
      final state = await container.read(noticesControllerProvider.future);

      expect(state.notices.length, 3);
      expect(state.unreadCount, 2);
      expect(state.filteredNotices.length, 3);

      container.read(noticesControllerProvider.notifier).selectFilter(NoticeFilter.unread);
      final unreadState = container.read(noticesControllerProvider).requireValue;
      expect(unreadState.filteredNotices.map((n) => n.id), ['n_001', 'n_003']);

      container.read(noticesControllerProvider.notifier).selectFilter(NoticeFilter.all);
      final allState = container.read(noticesControllerProvider).requireValue;
      expect(allState.filteredNotices.length, 3);
    });

    test('optimistically marks notice read on expand and decrements unread count immediately', () async {
      await container.read(noticesControllerProvider.future);
      repository.markReadCompleter = Completer<void>();

      final future = container.read(noticesControllerProvider.notifier).toggleExpandAndMarkRead('n_001');

      final optimistic = container.read(noticesControllerProvider).requireValue;
      expect(optimistic.expandedNoticeId, 'n_001');
      expect(optimistic.unreadCount, 1);
      expect(optimistic.notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);

      repository.markReadCompleter!.complete();
      await future;

      final settled = container.read(noticesControllerProvider).requireValue;
      expect(settled.inFlightNoticeIds, isEmpty);
      expect(settled.unreadCount, 1);
    });

    test('rolls back single mark-as-read and emits feedback when save fails', () async {
      await container.read(noticesControllerProvider.future);
      repository.shouldFailSave = true;

      await container.read(noticesControllerProvider.notifier).toggleExpandAndMarkRead('n_001');

      final rolledBack = container.read(noticesControllerProvider).requireValue;
      expect(rolledBack.notices.firstWhere((n) => n.id == 'n_001').isRead, isFalse);
      expect(rolledBack.unreadCount, 2);
      expect(rolledBack.feedback?.kind, NoticeFeedbackKind.markReadFailed);
      expect(rolledBack.feedback?.noticeId, 'n_001');
    });

    test('optimistically marks all read and rolls back only previously unread items on failure', () async {
      await container.read(noticesControllerProvider.future);
      repository.markAllReadCompleter = Completer<void>();
      repository.shouldFailSave = true;

      final future = container.read(noticesControllerProvider.notifier).markAllAsRead();

      final optimistic = container.read(noticesControllerProvider).requireValue;
      expect(optimistic.unreadCount, 0);
      expect(optimistic.isMarkingAllRead, isTrue);

      repository.markAllReadCompleter!.complete();
      await future;

      final rolledBack = container.read(noticesControllerProvider).requireValue;
      expect(rolledBack.isMarkingAllRead, isFalse);
      expect(rolledBack.unreadCount, 2);
      expect(rolledBack.notices.firstWhere((n) => n.id == 'n_001').isRead, isFalse);
      expect(rolledBack.notices.firstWhere((n) => n.id == 'n_002').isRead, isTrue);
      expect(rolledBack.notices.firstWhere((n) => n.id == 'n_003').isRead, isFalse);
      expect(rolledBack.feedback?.kind, NoticeFeedbackKind.markAllReadFailed);
    });

    test('protects against double taps on mark-as-read and mark-all-read', () async {
      await container.read(noticesControllerProvider.future);
      repository.markReadCompleter = Completer<void>();

      final firstTap = container.read(noticesControllerProvider.notifier).toggleExpandAndMarkRead('n_001');
      final secondTap = container.read(noticesControllerProvider.notifier).markAsRead('n_001');

      repository.markReadCompleter!.complete();
      await Future.wait([firstTap, secondTap]);
      expect(repository.markReadCalls, 1);

      repository.markAllReadCompleter = Completer<void>();
      final firstMarkAll = container.read(noticesControllerProvider.notifier).markAllAsRead();
      final secondMarkAll = container.read(noticesControllerProvider.notifier).markAllAsRead();

      repository.markAllReadCompleter!.complete();
      await Future.wait([firstMarkAll, secondMarkAll]);
      expect(repository.markAllReadCalls, 1);
    });

    test('exposes error state on failed load and recovers on reload', () async {
      repository.shouldFailLoad = true;
      container.listen(noticesControllerProvider, (_, _) {});
      await expectLater(container.read(noticesControllerProvider.future), throwsA(isA<NoticeException>()));
      expect(container.read(noticesControllerProvider).hasError, isTrue);

      repository.shouldFailLoad = false;
      await container.read(noticesControllerProvider.notifier).reload();
      expect(container.read(noticesControllerProvider).requireValue.notices.length, 3);
    });

    test('filters notices by Exams and Classes categories', () async {
      await container.read(noticesControllerProvider.future);

      container.read(noticesControllerProvider.notifier).selectFilter(NoticeFilter.exams);
      expect(container.read(noticesControllerProvider).requireValue.filteredNotices.map((n) => n.id), ['n_003']);

      container.read(noticesControllerProvider.notifier).selectFilter(NoticeFilter.classes);
      expect(container.read(noticesControllerProvider).requireValue.filteredNotices.map((n) => n.id), ['n_001']);
    });

    test('optimistically marks read notice unread and rolls back on failure', () async {
      await container.read(noticesControllerProvider.future);

      await container.read(noticesControllerProvider.notifier).markAsUnread('n_002');
      expect(container.read(noticesControllerProvider).requireValue.notices.firstWhere((n) => n.id == 'n_002').isRead, isFalse);
      expect(container.read(noticesControllerProvider).requireValue.unreadCount, 3);

      await container.read(noticesControllerProvider.notifier).markAsRead('n_002');
      repository.shouldFailSave = true;
      await container.read(noticesControllerProvider.notifier).markAsUnread('n_002');

      final rolledBack = container.read(noticesControllerProvider).requireValue;
      expect(rolledBack.notices.firstWhere((n) => n.id == 'n_002').isRead, isTrue);
      expect(rolledBack.feedback?.kind, NoticeFeedbackKind.markUnreadFailed);
    });
  });
}
