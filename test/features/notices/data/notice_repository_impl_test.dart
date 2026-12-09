import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/features/notices/data/datasources/connectivity_checker.dart';
import 'package:notice_board/features/notices/data/datasources/mock_notice_dio_adapter.dart';
import 'package:notice_board/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_board/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeConnectivityChecker implements ConnectivityChecker {
  bool online = true;

  @override
  Future<bool> hasConnection() async => online;
}

String _sampleJson() {
  return jsonEncode({
    'notices': [
      {
        'id': 'n_001',
        'category': 'classes',
        'title_en': 'Class rescheduled',
        'title_bn': 'ক্লাসের সময় পরিবর্তন',
        'body_en': "Tomorrow's Math class moves from 4 PM to 5 PM.",
        'body_bn': 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
        'published_at': '09:45:00',
        'is_read': false,
      },
      {
        'id': 'n_002',
        'category': 'general',
        'title_en': 'Holiday notice',
        'title_bn': 'ছুটির বিজ্ঞপ্তি',
        'body_en': 'Classes will be off on Monday for the national holiday.',
        'body_bn': 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
        'published_at': '11:59:59',
        'is_read': true,
      },
      {
        'id': 'n_003',
        'category': 'exams',
        'title_en': 'Exam reminder',
        'title_bn': 'পরীক্ষার অনুস্মারক',
        'body_en': 'Model Test 2 starts tomorrow at 10 AM. Be ready 10 minutes early.',
        'body_bn': 'মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে। ১০ মিনিট আগে প্রস্তুত থাকুন।',
        'published_at': '16:00:01',
        'is_read': false,
      },
    ],
  });
}

void main() {
  late _FakeConnectivityChecker connectivity;
  late SharedPreferences prefs;
  late SharedPrefsNoticeLocalStorage localStorage;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    localStorage = SharedPrefsNoticeLocalStorage(prefs);
    connectivity = _FakeConnectivityChecker();
  });

  NoticeRepositoryImpl buildRepository(MockNoticeDioAdapter adapter) {
    final dio = Dio()..httpClientAdapter = adapter;
    return NoticeRepositoryImpl(dio: dio, localStorage: localStorage);
  }

  group('NoticeRepositoryImpl & persistence', () {
    test('getNotices returns mapped domain entities', () async {
      final adapter = MockNoticeDioAdapter(connectivityChecker: connectivity, loadRawJson: () async => _sampleJson(), delay: Duration.zero);
      final repository = buildRepository(adapter);

      final notices = await repository.getNotices();

      expect(notices.length, 3);
      expect(notices.first.id, 'n_001');
      expect(notices.first.category, NoticeCategory.classes);
      expect(notices.first.titleForLocale('en'), 'Class rescheduled');
      expect(notices.first.titleForLocale('bn'), 'ক্লাসের সময় পরিবর্তন');
      expect(notices.first.isRead, isFalse);
    });

    test('markAsRead persists read state across repository restart', () async {
      final firstAdapter = MockNoticeDioAdapter(connectivityChecker: connectivity, loadRawJson: () async => _sampleJson(), delay: Duration.zero);
      final firstRepo = buildRepository(firstAdapter);

      await firstRepo.getNotices();
      await firstRepo.markAsRead('n_001');

      // Simulate app restart with a fresh adapter hydrated from SharedPreferences.
      final persistedOverrides = await localStorage.loadReadOverrides();
      final restartedAdapter = MockNoticeDioAdapter(
        connectivityChecker: connectivity,
        loadRawJson: () async => _sampleJson(),
        delay: Duration.zero,
        initialReadOverrides: persistedOverrides,
      );
      final restartedRepo = buildRepository(restartedAdapter);

      final noticesAfterRestart = await restartedRepo.getNotices();
      final n001 = noticesAfterRestart.firstWhere((n) => n.id == 'n_001');
      expect(n001.isRead, isTrue);
    });

    test('markAllAsRead updates all notices and persists read flags', () async {
      final adapter = MockNoticeDioAdapter(connectivityChecker: connectivity, loadRawJson: () async => _sampleJson(), delay: Duration.zero);
      final repository = buildRepository(adapter);

      await repository.getNotices();
      final updated = await repository.markAllAsRead();
      expect(updated, 2);

      final overrides = await localStorage.loadReadOverrides();
      expect(overrides['n_001'], isTrue);
      expect(overrides['n_003'], isTrue);
    });

    test('failed markAsRead throws NoticeException.saveFailed and does not persist', () async {
      final adapter = MockNoticeDioAdapter(connectivityChecker: connectivity, loadRawJson: () async => _sampleJson(), delay: Duration.zero)..failNextSave = true;
      final repository = buildRepository(adapter);

      await expectLater(repository.markAsRead('n_001'), throwsA(isA<NoticeException>().having((e) => e.kind, 'kind', NoticeFailureKind.saveFailed)));

      final overrides = await localStorage.loadReadOverrides();
      expect(overrides.containsKey('n_001'), isFalse);
    });

    test('offline getNotices throws NoticeException.offline and recovers after reconnect', () async {
      connectivity.online = false;
      final adapter = MockNoticeDioAdapter(connectivityChecker: connectivity, loadRawJson: () async => _sampleJson(), delay: Duration.zero);
      final repository = buildRepository(adapter);

      await expectLater(repository.getNotices(), throwsA(isA<NoticeException>().having((e) => e.kind, 'kind', NoticeFailureKind.offline)));

      connectivity.online = true;
      final notices = await repository.getNotices();
      expect(notices.length, 3);
    });
  });
}
