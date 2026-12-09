import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/core/theme/app_theme_extension.dart';
import 'package:notice_board/features/notices/domain/providers/notice_domain_providers.dart';

class NoticeDebugSheet extends ConsumerStatefulWidget {
  const NoticeDebugSheet({super.key});

  @override
  ConsumerState<NoticeDebugSheet> createState() => _NoticeDebugSheetState();
}

class _NoticeDebugSheetState extends ConsumerState<NoticeDebugSheet> {
  @override
  Widget build(BuildContext context) {
    final debugControls = ref.watch(noticeDebugControlsProvider);
    final theme = Theme.of(context);
    final spacing = context.spacing;
    final currentLocale = context.locale;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(spacing.lg, spacing.md, spacing.lg, spacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(color: theme.colorScheme.outline, borderRadius: BorderRadius.circular(spacing.radiusPill)),
              ),
            ),
            SizedBox(height: spacing.lg),
            Text('debug.title'.tr(), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            SizedBox(height: spacing.sm),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text('debug.fail_next_load'.tr()),
              subtitle: Text('debug.fail_next_load_hint'.tr()),
              value: debugControls.failNextLoad,
              onChanged: (value) {
                setState(() {
                  debugControls.failNextLoad = value;
                });
              },
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text('debug.fail_next_save'.tr()),
              subtitle: Text('debug.fail_next_save_hint'.tr()),
              value: debugControls.failNextSave,
              onChanged: (value) {
                setState(() {
                  debugControls.failNextSave = value;
                });
              },
            ),
            SizedBox(height: spacing.md),
            Text('debug.language'.tr(), style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: spacing.sm),
            Row(
              children: [
                ChoiceChip(label: Text('debug.english'.tr()), selected: currentLocale.languageCode == 'en', onSelected: (_) => context.setLocale(const Locale('en'))),
                SizedBox(width: spacing.sm),
                ChoiceChip(label: Text('debug.bangla'.tr()), selected: currentLocale.languageCode == 'bn', onSelected: (_) => context.setLocale(const Locale('bn'))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
