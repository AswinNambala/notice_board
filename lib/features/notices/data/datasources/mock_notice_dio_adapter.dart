import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:notice_board/features/notices/data/datasources/connectivity_checker.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';

/// Single delay constant for the mock API (default 5 seconds per brief).
const Duration kMockApiDelay = Duration(seconds: 5);

class MockNoticeDioAdapter implements HttpClientAdapter, NoticeDebugControls {
  MockNoticeDioAdapter({
    required this.connectivityChecker,
    Future<String> Function()? loadRawJson,
    this.delay = kMockApiDelay,
    DateTime Function()? clock,
    Map<String, bool> initialReadOverrides = const {},
  }) : _loadRawJson = loadRawJson ?? (() => rootBundle.loadString('assets/data/notices.json')),
       _clock = clock ?? DateTime.now,
       _initialReadOverrides = Map<String, bool>.from(initialReadOverrides);

  final ConnectivityChecker connectivityChecker;
  final Future<String> Function() _loadRawJson;
  final Duration delay;
  final DateTime Function() _clock;
  final Map<String, bool> _initialReadOverrides;

  List<Map<String, dynamic>>? _inMemoryNotices;

  @override
  bool failNextLoad = false;

  @override
  bool failNextSave = false;

  Future<List<Map<String, dynamic>>> _ensureLoaded() async {
    if (_inMemoryNotices != null) {
      return _inMemoryNotices!;
    }
    final raw = await _loadRawJson();
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = (decoded['notices'] as List<dynamic>).cast<Map<String, dynamic>>();
    _inMemoryNotices = list.map((item) {
      final copy = Map<String, dynamic>.from(item);
      final id = copy['id'] as String;
      if (_initialReadOverrides.containsKey(id)) {
        copy['is_read'] = _initialReadOverrides[id];
      }
      return copy;
    }).toList();
    return _inMemoryNotices!;
  }

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }

    final path = options.path;
    final method = options.method.toUpperCase();

    if (method == 'GET' && path == '/notices') {
      return _handleGetNotices(options);
    }

    if (method == 'POST' && path == '/notices/read-all') {
      return _handleMarkAllRead();
    }

    final singleReadMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
    if (method == 'POST' && singleReadMatch != null) {
      return _handleSetRead(singleReadMatch.group(1)!, isRead: true);
    }

    final singleUnreadMatch = RegExp(r'^/notices/([^/]+)/unread$').firstMatch(path);
    if (method == 'POST' && singleUnreadMatch != null) {
      return _handleSetRead(singleUnreadMatch.group(1)!, isRead: false);
    }

    return _jsonResponse({'error': 'not_found'}, statusCode: 404);
  }

  Future<ResponseBody> _handleGetNotices(RequestOptions options) async {
    final isOnline = await connectivityChecker.hasConnection();
    if (!isOnline) {
      return _jsonResponse({'error': 'offline'}, statusCode: 503);
    }

    if (failNextLoad) {
      failNextLoad = false;
      return _jsonResponse({'error': 'simulated_load_failure'}, statusCode: 500);
    }

    final notices = await _ensureLoaded();
    final filter = options.queryParameters['filter'];
    final filtered = filter == 'unread' ? notices.where((item) => item['is_read'] == false).toList() : notices;

    // To verify the Empty state, comment out the line below and uncomment the empty list line.
    final payloadNotices = filtered.map((item) => Map<String, dynamic>.from(item)).toList();
    // final payloadNotices = <Map<String, dynamic>>[];

    return _jsonResponse({'server_time': _clock().toIso8601String(), 'notices': payloadNotices});
  }

  Future<ResponseBody> _handleSetRead(String id, {required bool isRead}) async {
    if (failNextSave) {
      failNextSave = false;
      return _jsonResponse({'error': 'simulated_save_failure'}, statusCode: 500);
    }

    final notices = await _ensureLoaded();
    final index = notices.indexWhere((item) => item['id'] == id);
    if (index == -1) {
      return _jsonResponse({'error': 'not_found'}, statusCode: 404);
    }

    notices[index]['is_read'] = isRead;
    return _jsonResponse({'id': id, 'is_read': isRead});
  }

  Future<ResponseBody> _handleMarkAllRead() async {
    if (failNextSave) {
      failNextSave = false;
      return _jsonResponse({'error': 'simulated_save_failure'}, statusCode: 500);
    }

    final notices = await _ensureLoaded();
    var updated = 0;
    for (final notice in notices) {
      if (notice['is_read'] == false) {
        notice['is_read'] = true;
        updated++;
      }
    }
    return _jsonResponse({'updated': updated});
  }

  ResponseBody _jsonResponse(Map<String, dynamic> body, {int statusCode = 200}) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
