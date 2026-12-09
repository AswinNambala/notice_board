import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/core/theme/app_theme_extension.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/presentation/utils/notice_time_formatter.dart';
import 'package:url_launcher/url_launcher.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({super.key, required this.notice, required this.isExpanded, required this.onTap});

  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.noticeColors;
    final spacing = context.spacing;
    final languageCode = context.locale.languageCode;
    final isUnread = !notice.isRead;

    final cardBackground = isUnread ? colors.unreadCardSurface : colors.readCardSurface;
    final cardBorder = isUnread ? colors.unreadBorder : colors.readBorder;
    final titleColor = isUnread ? colors.unreadTitle : colors.readTitle;
    final metaColor = isUnread ? colors.unreadMeta : colors.readMeta;

    final categoryLabel = _categoryLabelKey(notice.category).tr();
    final timeLabel = formatNoticePublishedTime(notice.publishedAt, languageCode);
    final metaText = '$timeLabel · $categoryLabel';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: cardBackground,
        borderRadius: BorderRadius.circular(spacing.radiusLg),
        border: Border.all(color: cardBorder),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(spacing.radiusLg),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(spacing.radiusLg),
          child: Padding(
            padding: EdgeInsets.all(spacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _CategoryIcon(category: notice.category, isUnread: isUnread),
                    SizedBox(width: spacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  notice.titleForLocale(languageCode),
                                  style: theme.textTheme.titleMedium?.copyWith(color: titleColor, fontWeight: isUnread ? FontWeight.w700 : FontWeight.w500, height: 1.3),
                                ),
                              ),
                              if (isUnread) ...[SizedBox(width: spacing.sm), const _NewBadge()],
                            ],
                          ),
                          SizedBox(height: spacing.xs),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  metaText,
                                  style: theme.textTheme.bodySmall?.copyWith(color: metaColor, fontWeight: isUnread ? FontWeight.w500 : FontWeight.w400),
                                ),
                              ),
                              AnimatedRotation(
                                turns: isExpanded ? 0.5 : 0,
                                duration: const Duration(milliseconds: 200),
                                child: Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: metaColor),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: isExpanded
                      ? Padding(
                          padding: EdgeInsets.only(top: spacing.md),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Divider(height: 1, color: cardBorder),
                              SizedBox(height: spacing.md),
                              Text(notice.bodyForLocale(languageCode), style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface, height: 1.5)),
                              if (notice.attachmentUrl != null) ...[
                                SizedBox(height: spacing.md),
                                ActionChip(
                                  avatar: Icon(Icons.attach_file_rounded, size: 18, color: theme.colorScheme.primary),
                                  label: Text(
                                    'attachment.open'.tr(),
                                    style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w600),
                                  ),
                                  backgroundColor: theme.colorScheme.primaryContainer,
                                  side: BorderSide.none,
                                  onPressed: () => _openAttachment(context, notice.attachmentUrl!),
                                ),
                              ],
                            ],
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openAttachment(BuildContext context, String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) return;
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('attachment.open_failed'.tr())));
    }
  }

  String _categoryLabelKey(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.classes => 'categories.classes',
      NoticeCategory.exams => 'categories.exams',
      NoticeCategory.general => 'categories.general',
    };
  }
}

class _CategoryIcon extends StatelessWidget {
  const _CategoryIcon({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final spacing = context.spacing;

    final (icon, bg, fg) = switch (category) {
      NoticeCategory.classes => (Icons.school_outlined, colors.classesIconBackground, colors.classesIconForeground),
      NoticeCategory.exams => (Icons.assignment_outlined, colors.examsIconBackground, colors.examsIconForeground),
      NoticeCategory.general => (Icons.campaign_outlined, colors.generalIconBackground, colors.generalIconForeground),
    };

    return Opacity(
      opacity: isUnread ? 1.0 : 0.65,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(spacing.radiusMd)),
        child: Icon(icon, color: fg, size: 22),
      ),
    );
  }
}

class _NewBadge extends StatelessWidget {
  const _NewBadge();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.noticeColors;
    final spacing = context.spacing;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: spacing.sm, vertical: spacing.xs / 2),
      decoration: BoxDecoration(color: colors.newBadgeBackground, borderRadius: BorderRadius.circular(spacing.radiusPill)),
      child: Text(
        'notices.new_badge'.tr(),
        style: theme.textTheme.labelSmall?.copyWith(color: colors.newBadgeForeground, fontWeight: FontWeight.w700),
      ),
    );
  }
}
