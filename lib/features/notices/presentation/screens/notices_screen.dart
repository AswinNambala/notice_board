import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/core/theme/app_theme_extension.dart';
import 'package:notice_board/core/theme/theme_mode_provider.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/presentation/providers/notices_controller.dart';
import 'package:notice_board/features/notices/presentation/utils/notice_time_formatter.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_language_sheet.dart';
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
          IconButton(
            tooltip: theme.brightness == Brightness.dark ? 'theme.switch_to_light'.tr() : 'theme.switch_to_dark'.tr(),
            icon: Icon(theme.brightness == Brightness.dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
            onPressed: () => ref.read(themeModeControllerProvider.notifier).toggle(theme.brightness),
          ),
          IconButton(tooltip: 'debug.language'.tr(), icon: const Icon(Icons.language_rounded), onPressed: () => _openLanguageSheet(context)),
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
                      return _SwipeableNoticeTile(
                        key: ValueKey(notice.id),
                        notice: notice,
                        isExpanded: state.expandedNoticeId == notice.id,
                        onTap: () => ref.read(noticesControllerProvider.notifier).toggleExpandAndMarkRead(notice.id),
                        onSwipeToggleRead: () => _handleSwipeToggleRead(context, ref, notice),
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

  void _openLanguageSheet(BuildContext context) {
    showModalBottomSheet<void>(context: context, builder: (_) => const NoticeLanguageSheet());
  }

  Future<void> _handleSwipeToggleRead(BuildContext context, WidgetRef ref, Notice notice) async {
    final notifier = ref.read(noticesControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    if (notice.isRead) {
      await notifier.markAsUnread(notice.id);
      if (!context.mounted) return;
      final current = ref.read(noticesControllerProvider).asData?.value;
      final didFlip = current?.notices.any((n) => n.id == notice.id && !n.isRead) ?? false;
      if (didFlip) {
        messenger.showSnackBar(
          SnackBar(
            content: Text('snackbar.marked_unread'.tr()),
            action: SnackBarAction(label: 'snackbar.undo'.tr(), onPressed: () => notifier.markAsRead(notice.id)),
          ),
        );
      }
    } else {
      await notifier.markAsRead(notice.id);
      if (!context.mounted) return;
      final current = ref.read(noticesControllerProvider).asData?.value;
      final didFlip = current?.notices.any((n) => n.id == notice.id && n.isRead) ?? false;
      if (didFlip) {
        messenger.showSnackBar(
          SnackBar(
            content: Text('snackbar.marked_read'.tr()),
            action: SnackBarAction(label: 'snackbar.undo'.tr(), onPressed: () => notifier.markAsUnread(notice.id)),
          ),
        );
      }
    }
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
          SizedBox(width: spacing.sm),
          ChoiceChip(
            label: Text('filters.exams'.tr()),
            selected: selectedFilter == NoticeFilter.exams,
            labelStyle: _chipTextStyle(theme, selectedFilter == NoticeFilter.exams),
            onSelected: enabled ? (_) => onSelect(NoticeFilter.exams) : null,
          ),
          SizedBox(width: spacing.sm),
          ChoiceChip(
            label: Text('filters.classes'.tr()),
            selected: selectedFilter == NoticeFilter.classes,
            labelStyle: _chipTextStyle(theme, selectedFilter == NoticeFilter.classes),
            onSelected: enabled ? (_) => onSelect(NoticeFilter.classes) : null,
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

class _SwipeableNoticeTile extends StatelessWidget {
  const _SwipeableNoticeTile({super.key, required this.notice, required this.isExpanded, required this.onTap, required this.onSwipeToggleRead});

  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;
  final Future<void> Function() onSwipeToggleRead;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = context.spacing;
    final label = notice.isRead ? 'swipe.mark_unread'.tr() : 'swipe.mark_read'.tr();
    final icon = notice.isRead ? Icons.mark_email_unread_outlined : Icons.mark_email_read_outlined;

    return Dismissible(
      key: ValueKey('dismiss_${notice.id}'),
      direction: DismissDirection.horizontal,
      confirmDismiss: (_) async {
        await onSwipeToggleRead();
        return false;
      },
      background: _buildSwipeBackground(theme, spacing, icon, label, Alignment.centerLeft),
      secondaryBackground: _buildSwipeBackground(theme, spacing, icon, label, Alignment.centerRight),
      child: NoticeCard(notice: notice, isExpanded: isExpanded, onTap: onTap),
    );
  }

  Widget _buildSwipeBackground(ThemeData theme, AppSpacing spacing, IconData icon, String label, Alignment alignment) {
    final isLeft = alignment == Alignment.centerLeft;
    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: spacing.xl),
      decoration: BoxDecoration(color: theme.colorScheme.primaryContainer, borderRadius: BorderRadius.circular(spacing.radiusLg)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isLeft) ...[Icon(icon, color: theme.colorScheme.primary, size: 20), SizedBox(width: spacing.sm)],
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w700),
          ),
          if (!isLeft) ...[SizedBox(width: spacing.sm), Icon(icon, color: theme.colorScheme.primary, size: 20)],
        ],
      ),
    );
  }
}
