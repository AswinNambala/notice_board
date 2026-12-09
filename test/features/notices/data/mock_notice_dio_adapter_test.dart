import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/features/notices/data/datasources/connectivity_checker.dart';
import 'package:notice_board/features/notices/data/datasources/mock_notice_dio_adapter.dart';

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
  late MockNoticeDioAdapter adapter;
  late Dio dio;

  setUp(() {
    connectivity = _FakeConnectivityChecker();
    adapter = MockNoticeDioAdapter(connectivityChecker: connectivity, loadRawJson: () async => _sampleJson(), delay: Duration.zero);
    dio = Dio()..httpClientAdapter = adapter;
  });

  group('MockNoticeDioAdapter', () {
    test('GET /notices returns server_time and all notices', () async {
      final response = await dio.get<Map<String, dynamic>>('/notices');

      expect(response.statusCode, 200);
      expect(response.data?['server_time'], isA<String>());
      final notices = response.data?['notices'] as List<dynamic>;
      expect(notices.length, 3);
    });

    test('GET /notices?filter=unread returns only unread notices', () async {
      final response = await dio.get<Map<String, dynamic>>('/notices', queryParameters: {'filter': 'unread'});

      expect(response.statusCode, 200);
      final notices = (response.data?['notices'] as List<dynamic>).cast<Map<String, dynamic>>();
      expect(notices.length, 2);
      expect(notices.every((n) => n['is_read'] == false), isTrue);
    });

    test('POST /notices/{id}/read updates in-memory state for subsequent GET', () async {
      final postResponse = await dio.post<Map<String, dynamic>>('/notices/n_001/read');
      expect(postResponse.statusCode, 200);
      expect(postResponse.data, {'id': 'n_001', 'is_read': true});

      final unreadResponse = await dio.get<Map<String, dynamic>>('/notices', queryParameters: {'filter': 'unread'});
      final unread = (unreadResponse.data?['notices'] as List<dynamic>).cast<Map<String, dynamic>>();
      expect(unread.map((n) => n['id']), ['n_003']);
    });

    test('POST /notices/read-all marks all unread notices as read and returns updated count', () async {
      final postResponse = await dio.post<Map<String, dynamic>>('/notices/read-all');
      expect(postResponse.statusCode, 200);
      expect(postResponse.data, {'updated': 2});

      final unreadResponse = await dio.get<Map<String, dynamic>>('/notices', queryParameters: {'filter': 'unread'});
      expect(unreadResponse.data?['notices'], isEmpty);
    });

    test('failNextLoad fails exactly once and resets automatically', () async {
      adapter.failNextLoad = true;

      await expectLater(dio.get<Map<String, dynamic>>('/notices'), throwsA(isA<DioException>().having((e) => e.response?.statusCode, 'statusCode', 500)));
      expect(adapter.failNextLoad, isFalse);

      final retryResponse = await dio.get<Map<String, dynamic>>('/notices');
      expect(retryResponse.statusCode, 200);
    });

    test('failNextSave fails exactly once without mutating state and resets automatically', () async {
      adapter.failNextSave = true;

      await expectLater(dio.post<Map<String, dynamic>>('/notices/n_001/read'), throwsA(isA<DioException>().having((e) => e.response?.statusCode, 'statusCode', 500)));
      expect(adapter.failNextSave, isFalse);

      final unreadBeforeRetry = await dio.get<Map<String, dynamic>>('/notices', queryParameters: {'filter': 'unread'});
      final idsBeforeRetry = (unreadBeforeRetry.data?['notices'] as List<dynamic>).map((e) => (e as Map)['id']);
      expect(idsBeforeRetry, contains('n_001'));

      final retryResponse = await dio.post<Map<String, dynamic>>('/notices/n_001/read');
      expect(retryResponse.statusCode, 200);
    });

    test('returns 503 when offline and recovers after reconnecting', () async {
      connectivity.online = false;

      await expectLater(dio.get<Map<String, dynamic>>('/notices'), throwsA(isA<DioException>().having((e) => e.response?.statusCode, 'statusCode', 503)));

      connectivity.online = true;
      final response = await dio.get<Map<String, dynamic>>('/notices');
      expect(response.statusCode, 200);
    });
  });
}
