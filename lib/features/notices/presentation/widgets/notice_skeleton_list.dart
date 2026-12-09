import 'package:material_ui/material_ui.dart';
import 'package:notice_board/core/theme/app_theme_extension.dart';

class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100))..repeat(reverse: true);
    _pulse = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.noticeColors;

    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, _) {
        final blockColor = Color.lerp(colors.skeletonBase, colors.skeletonHighlight, _pulse.value)!;
        return ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: spacing.lg, vertical: spacing.sm),
          itemCount: widget.itemCount,
          separatorBuilder: (_, _) => SizedBox(height: spacing.md),
          itemBuilder: (context, _) {
            return Container(
              padding: EdgeInsets.all(spacing.lg),
              decoration: BoxDecoration(
                color: colors.unreadCardSurface,
                borderRadius: BorderRadius.circular(spacing.radiusLg),
                border: Border.all(color: colors.readBorder),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(color: blockColor, borderRadius: BorderRadius.circular(spacing.radiusMd)),
                  ),
                  SizedBox(width: spacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 16,
                          width: double.infinity,
                          decoration: BoxDecoration(color: blockColor, borderRadius: BorderRadius.circular(spacing.radiusSm)),
                        ),
                        SizedBox(height: spacing.sm),
                        FractionallySizedBox(
                          widthFactor: 0.55,
                          child: Container(
                            height: 12,
                            decoration: BoxDecoration(color: blockColor, borderRadius: BorderRadius.circular(spacing.radiusSm)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
