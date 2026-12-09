import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/core/theme/app_theme_extension.dart';

class NoticeEmptyView extends StatelessWidget {
  const NoticeEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final theme = Theme.of(context);
    return _CenteredStateLayout(
      circleColor: colors.emptyCircleBackground,
      icon: Icons.notifications_none_rounded,
      iconColor: theme.colorScheme.primary,
      title: 'empty.title'.tr(),
      subtitle: 'empty.subtitle'.tr(),
    );
  }
}

class NoticeUnreadEmptyView extends StatelessWidget {
  const NoticeUnreadEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final theme = Theme.of(context);
    return _CenteredStateLayout(
      circleColor: colors.emptyCircleBackground,
      icon: Icons.done_all_rounded,
      iconColor: theme.colorScheme.primary,
      title: 'empty.unread_title'.tr(),
      subtitle: 'empty.unread_subtitle'.tr(),
    );
  }
}

class NoticeCategoryEmptyView extends StatelessWidget {
  const NoticeCategoryEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final theme = Theme.of(context);
    return _CenteredStateLayout(
      circleColor: colors.emptyCircleBackground,
      icon: Icons.filter_list_off_rounded,
      iconColor: theme.colorScheme.primary,
      title: 'empty.category_title'.tr(),
      subtitle: 'empty.subtitle'.tr(),
    );
  }
}

class NoticeErrorView extends StatelessWidget {
  const NoticeErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final theme = Theme.of(context);
    return _CenteredStateLayout(
      circleColor: colors.errorCircleBackground,
      icon: Icons.warning_amber_rounded,
      iconColor: theme.colorScheme.error,
      title: 'error.title'.tr(),
      subtitle: 'error.subtitle'.tr(),
      action: FilledButton(onPressed: onRetry, child: Text('error.retry'.tr())),
    );
  }
}

class _CenteredStateLayout extends StatelessWidget {
  const _CenteredStateLayout({required this.circleColor, required this.icon, required this.iconColor, required this.title, required this.subtitle, this.action});

  final Color circleColor;
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = context.spacing;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(spacing.xxl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(color: circleColor, shape: BoxShape.circle),
                      child: Icon(icon, size: 36, color: iconColor),
                    ),
                    SizedBox(height: spacing.lg),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    SizedBox(height: spacing.sm),
                    Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                    ),
                    if (action != null) ...[SizedBox(height: spacing.xl), action!],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
