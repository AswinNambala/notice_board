import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/core/theme/app_theme_extension.dart';

class NoticeLanguageSheet extends StatelessWidget {
  const NoticeLanguageSheet({super.key});

  @override
  Widget build(BuildContext context) {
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
            Text('debug.language'.tr(), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            SizedBox(height: spacing.md),
            Row(
              children: [
                ChoiceChip(
                  label: Text('debug.english'.tr()),
                  selected: currentLocale.languageCode == 'en',
                  onSelected: (_) {
                    context.setLocale(const Locale('en'));
                    Navigator.of(context).pop();
                  },
                ),
                SizedBox(width: spacing.sm),
                ChoiceChip(
                  label: Text('debug.bangla'.tr()),
                  selected: currentLocale.languageCode == 'bn',
                  onSelected: (_) {
                    context.setLocale(const Locale('bn'));
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
