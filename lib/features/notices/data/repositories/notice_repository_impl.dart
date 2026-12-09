import 'package:dio/dio.dart';
import 'package:notice_board/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_board/features/notices/data/models/notice_dto.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({required this.dio, required this.localStorage});

  final Dio dio;
  final NoticeLocalStorage localStorage;

  List<String> _knownIds = const [];

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    try {
      final response = await dio.get<Map<String, dynamic>>('/notices', queryParameters: unreadOnly ? {'filter': 'unread'} : null);
      final data = response.data;
      if (data == null || data['notices'] is! List) {
        throw const NoticeException(NoticeFailureKind.loadFailed);
      }

      final overrides = await localStorage.loadReadOverrides();
      final rawList = (data['notices'] as List<dynamic>).cast<Map<String, dynamic>>();
      final notices = rawList.map((json) {
        final dto = NoticeDto.fromJson(json);
        final entity = dto.toDomain();
        final persisted = overrides[entity.id];
        return persisted == null ? entity : entity.copyWith(isRead: persisted);
      }).toList();

      if (!unreadOnly) {
        _knownIds = notices.map((n) => n.id).toList();
      }
      return notices;
    } on DioException catch (error) {
      final statusCode = error.response?.statusCode;
      if (statusCode == 503 || error.type == DioExceptionType.connectionError) {
        throw const NoticeException(NoticeFailureKind.offline);
      }
      throw const NoticeException(NoticeFailureKind.loadFailed);
    } on NoticeException {
      rethrow;
    } catch (_) {
      throw const NoticeException(NoticeFailureKind.loadFailed);
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await dio.post<Map<String, dynamic>>('/notices/$id/read');
      await localStorage.saveReadOverride(id, true);
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) {
        throw const NoticeException(NoticeFailureKind.notFound);
      }
      throw const NoticeException(NoticeFailureKind.saveFailed);
    } catch (_) {
      throw const NoticeException(NoticeFailureKind.saveFailed);
    }
  }

  @override
  Future<void> markAsUnread(String id) async {
    try {
      await dio.post<Map<String, dynamic>>('/notices/$id/unread');
      await localStorage.saveReadOverride(id, false);
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) {
        throw const NoticeException(NoticeFailureKind.notFound);
      }
      throw const NoticeException(NoticeFailureKind.saveFailed);
    } catch (_) {
      throw const NoticeException(NoticeFailureKind.saveFailed);
    }
  }

  @override
  Future<int> markAllAsRead() async {
    try {
      final response = await dio.post<Map<String, dynamic>>('/notices/read-all');
      final updated = (response.data?['updated'] as num?)?.toInt() ?? 0;
      if (_knownIds.isNotEmpty) {
        await localStorage.saveReadOverrides({for (final id in _knownIds) id: true});
      }
      return updated;
    } on DioException {
      throw const NoticeException(NoticeFailureKind.saveFailed);
    } catch (_) {
      throw const NoticeException(NoticeFailureKind.saveFailed);
    }
  }
}
