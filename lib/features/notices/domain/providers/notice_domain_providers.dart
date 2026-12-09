import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_domain_providers.g.dart';

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError('noticeRepositoryProvider must be overridden at the app root');
}

@Riverpod(keepAlive: true)
NoticeDebugControls noticeDebugControls(Ref ref) {
  throw UnimplementedError('noticeDebugControlsProvider must be overridden at the app root');
}
