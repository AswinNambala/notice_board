import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/core/theme/app_theme_extension.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/presentation/providers/notices_controller.dart';
import 'package:notice_board/features/notices/presentation/utils/notice_time_formatter.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_debug_sheet.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_state_views.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AsyncValue<NoticesState>>(noticesControllerProvider, (previous, next) {
      final feedback = next.asData?.value.feedback;
      final previousFeedback = previous?.asData?.value.feedback;
      if (feedback != null && feedback.id != previousFeedback?.id) {
        _showRollbackSnackBar(context, ref, feedback);
        ref.read(noticesControllerProvider.notifier).clearFeedback();
      }
    });

    final noticesAsync = ref.watch(noticesControllerProvider);
    final data = noticesAsync.asData?.value;
    final unreadCount = data?.unreadCount ?? 0;
    final canMarkAllRead = data != null && unreadCount > 0 && !data.isMarkingAllRead;
    final spacing = context.spacing;
    final theme = Theme.of(context);
    final languageCode = context.locale.languageCode;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: spacing.lg,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('notices.title'.tr(), style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
            if (unreadCount > 0) ...[
              SizedBox(width: spacing.sm),
              Container(
                padding: EdgeInsets.symmetric(horizontal: spacing.sm, vertical: spacing.xs / 2),
                decoration: BoxDecoration(color: theme.colorScheme.primaryContainer, borderRadius: BorderRadius.circular(spacing.radiusPill)),
                child: Text(
                  formatLocalizedNumber(unreadCount, languageCode),
                  style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(onPressed: canMarkAllRead ? () => ref.read(noticesControllerProvider.notifier).markAllAsRead() : null, child: Text('notices.mark_all_read'.tr())),
          IconButton(tooltip: 'debug.tooltip'.tr(), icon: const Icon(Icons.tune_rounded), onPressed: () => _openDebugSheet(context)),
          SizedBox(width: spacing.xs),
        ],
      ),
      body: Column(
        children: [
          _FilterChipRow(
            selectedFilter: data?.selectedFilter ?? NoticeFilter.all,
            unreadCount: unreadCount,
            enabled: data != null,
            onSelect: (filter) => ref.read(noticesControllerProvider.notifier).selectFilter(filter),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.read(noticesControllerProvider.notifier).refresh(),
              child: noticesAsync.when(
                loading: () => const NoticeSkeletonList(),
                error: (_, _) => NoticeErrorView(onRetry: () => ref.read(noticesControllerProvider.notifier).reload()),
                data: (state) {
                  if (state.notices.isEmpty) {
                    return const NoticeEmptyView();
                  }
                  final items = state.filteredNotices;
                  if (items.isEmpty) {
                    if (state.selectedFilter == NoticeFilter.unread) {
                      return const NoticeUnreadEmptyView();
                    }
                    return const NoticeCategoryEmptyView();
                  }

                  return ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(spacing.lg, spacing.sm, spacing.lg, spacing.xl),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => SizedBox(height: spacing.md),
                    itemBuilder: (context, index) {
                      final notice = items[index];
                      return NoticeCard(
                        key: ValueKey(notice.id),
                        notice: notice,
                        isExpanded: state.expandedNoticeId == notice.id,
                        onTap: () => ref.read(noticesControllerProvider.notifier).toggleExpandAndMarkRead(notice.id),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openDebugSheet(BuildContext context) {
    showModalBottomSheet<void>(context: context, builder: (_) => const NoticeDebugSheet());
  }

  void _showRollbackSnackBar(BuildContext context, WidgetRef ref, NoticeFeedback feedback) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    final (messageKey, onRetry) = switch (feedback.kind) {
      NoticeFeedbackKind.markReadFailed => (
        'snackbar.mark_read_failed',
        feedback.noticeId != null ? () => ref.read(noticesControllerProvider.notifier).markAsRead(feedback.noticeId!) : null,
      ),
      NoticeFeedbackKind.markAllReadFailed => ('snackbar.mark_all_read_failed', () => ref.read(noticesControllerProvider.notifier).markAllAsRead()),
      NoticeFeedbackKind.markUnreadFailed => (
        'snackbar.mark_unread_failed',
        feedback.noticeId != null ? () => ref.read(noticesControllerProvider.notifier).markAsUnread(feedback.noticeId!) : null,
      ),
    };

    messenger.showSnackBar(
      SnackBar(
        content: Text(messageKey.tr()),
        action: onRetry == null ? null : SnackBarAction(label: 'snackbar.retry'.tr(), onPressed: onRetry),
      ),
    );
  }
}

class _FilterChipRow extends StatelessWidget {
  const _FilterChipRow({required this.selectedFilter, required this.unreadCount, required this.enabled, required this.onSelect});

  final NoticeFilter selectedFilter;
  final int unreadCount;
  final bool enabled;
  final ValueChanged<NoticeFilter> onSelect;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final theme = Theme.of(context);
    final languageCode = context.locale.languageCode;

    final unreadLabel = unreadCount > 0 ? '${'filters.unread'.tr()} (${formatLocalizedNumber(unreadCount, languageCode)})' : 'filters.unread'.tr();

    return SizedBox(
      height: 52,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: spacing.lg, vertical: spacing.sm),
        children: [
          ChoiceChip(
            label: Text('filters.all'.tr()),
            selected: selectedFilter == NoticeFilter.all,
            labelStyle: _chipTextStyle(theme, selectedFilter == NoticeFilter.all),
            onSelected: enabled ? (_) => onSelect(NoticeFilter.all) : null,
          ),
          SizedBox(width: spacing.sm),
          ChoiceChip(
            label: Text(unreadLabel),
            selected: selectedFilter == NoticeFilter.unread,
            labelStyle: _chipTextStyle(theme, selectedFilter == NoticeFilter.unread),
            onSelected: enabled ? (_) => onSelect(NoticeFilter.unread) : null,
          ),
        ],
      ),
    );
  }

  TextStyle? _chipTextStyle(ThemeData theme, bool isSelected) {
    return theme.textTheme.labelLarge?.copyWith(
      color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
    );
  }
}
