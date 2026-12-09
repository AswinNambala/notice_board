import 'dart:ui';

import 'package:material_ui/material_ui.dart';

@immutable
class NoticeColors extends ThemeExtension<NoticeColors> {
  const NoticeColors({
    required this.unreadCardSurface,
    required this.readCardSurface,
    required this.unreadBorder,
    required this.readBorder,
    required this.unreadTitle,
    required this.readTitle,
    required this.unreadMeta,
    required this.readMeta,
    required this.newBadgeBackground,
    required this.newBadgeForeground,
    required this.emptyCircleBackground,
    required this.errorCircleBackground,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.classesIconBackground,
    required this.classesIconForeground,
    required this.examsIconBackground,
    required this.examsIconForeground,
    required this.generalIconBackground,
    required this.generalIconForeground,
  });

  final Color unreadCardSurface;
  final Color readCardSurface;
  final Color unreadBorder;
  final Color readBorder;
  final Color unreadTitle;
  final Color readTitle;
  final Color unreadMeta;
  final Color readMeta;
  final Color newBadgeBackground;
  final Color newBadgeForeground;
  final Color emptyCircleBackground;
  final Color errorCircleBackground;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color classesIconBackground;
  final Color classesIconForeground;
  final Color examsIconBackground;
  final Color examsIconForeground;
  final Color generalIconBackground;
  final Color generalIconForeground;

  @override
  NoticeColors copyWith({
    Color? unreadCardSurface,
    Color? readCardSurface,
    Color? unreadBorder,
    Color? readBorder,
    Color? unreadTitle,
    Color? readTitle,
    Color? unreadMeta,
    Color? readMeta,
    Color? newBadgeBackground,
    Color? newBadgeForeground,
    Color? emptyCircleBackground,
    Color? errorCircleBackground,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? classesIconBackground,
    Color? classesIconForeground,
    Color? examsIconBackground,
    Color? examsIconForeground,
    Color? generalIconBackground,
    Color? generalIconForeground,
  }) {
    return NoticeColors(
      unreadCardSurface: unreadCardSurface ?? this.unreadCardSurface,
      readCardSurface: readCardSurface ?? this.readCardSurface,
      unreadBorder: unreadBorder ?? this.unreadBorder,
      readBorder: readBorder ?? this.readBorder,
      unreadTitle: unreadTitle ?? this.unreadTitle,
      readTitle: readTitle ?? this.readTitle,
      unreadMeta: unreadMeta ?? this.unreadMeta,
      readMeta: readMeta ?? this.readMeta,
      newBadgeBackground: newBadgeBackground ?? this.newBadgeBackground,
      newBadgeForeground: newBadgeForeground ?? this.newBadgeForeground,
      emptyCircleBackground: emptyCircleBackground ?? this.emptyCircleBackground,
      errorCircleBackground: errorCircleBackground ?? this.errorCircleBackground,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      classesIconBackground: classesIconBackground ?? this.classesIconBackground,
      classesIconForeground: classesIconForeground ?? this.classesIconForeground,
      examsIconBackground: examsIconBackground ?? this.examsIconBackground,
      examsIconForeground: examsIconForeground ?? this.examsIconForeground,
      generalIconBackground: generalIconBackground ?? this.generalIconBackground,
      generalIconForeground: generalIconForeground ?? this.generalIconForeground,
    );
  }

  @override
  NoticeColors lerp(ThemeExtension<NoticeColors>? other, double t) {
    if (other is! NoticeColors) return this;
    return NoticeColors(
      unreadCardSurface: Color.lerp(unreadCardSurface, other.unreadCardSurface, t)!,
      readCardSurface: Color.lerp(readCardSurface, other.readCardSurface, t)!,
      unreadBorder: Color.lerp(unreadBorder, other.unreadBorder, t)!,
      readBorder: Color.lerp(readBorder, other.readBorder, t)!,
      unreadTitle: Color.lerp(unreadTitle, other.unreadTitle, t)!,
      readTitle: Color.lerp(readTitle, other.readTitle, t)!,
      unreadMeta: Color.lerp(unreadMeta, other.unreadMeta, t)!,
      readMeta: Color.lerp(readMeta, other.readMeta, t)!,
      newBadgeBackground: Color.lerp(newBadgeBackground, other.newBadgeBackground, t)!,
      newBadgeForeground: Color.lerp(newBadgeForeground, other.newBadgeForeground, t)!,
      emptyCircleBackground: Color.lerp(emptyCircleBackground, other.emptyCircleBackground, t)!,
      errorCircleBackground: Color.lerp(errorCircleBackground, other.errorCircleBackground, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(skeletonHighlight, other.skeletonHighlight, t)!,
      classesIconBackground: Color.lerp(classesIconBackground, other.classesIconBackground, t)!,
      classesIconForeground: Color.lerp(classesIconForeground, other.classesIconForeground, t)!,
      examsIconBackground: Color.lerp(examsIconBackground, other.examsIconBackground, t)!,
      examsIconForeground: Color.lerp(examsIconForeground, other.examsIconForeground, t)!,
      generalIconBackground: Color.lerp(generalIconBackground, other.generalIconBackground, t)!,
      generalIconForeground: Color.lerp(generalIconForeground, other.generalIconForeground, t)!,
    );
  }
}

@immutable
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({
    this.xs = 4,
    this.sm = 8,
    this.md = 12,
    this.lg = 16,
    this.xl = 24,
    this.xxl = 32,
    this.radiusSm = 8,
    this.radiusMd = 12,
    this.radiusLg = 16,
    this.radiusPill = 999,
  });

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double radiusSm;
  final double radiusMd;
  final double radiusLg;
  final double radiusPill;

  @override
  AppSpacing copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusPill,
  }) {
    return AppSpacing(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
      radiusSm: radiusSm ?? this.radiusSm,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusLg: radiusLg ?? this.radiusLg,
      radiusPill: radiusPill ?? this.radiusPill,
    );
  }

  @override
  AppSpacing lerp(ThemeExtension<AppSpacing>? other, double t) {
    if (other is! AppSpacing) return this;
    return AppSpacing(
      xs: lerpDouble(xs, other.xs, t)!,
      sm: lerpDouble(sm, other.sm, t)!,
      md: lerpDouble(md, other.md, t)!,
      lg: lerpDouble(lg, other.lg, t)!,
      xl: lerpDouble(xl, other.xl, t)!,
      xxl: lerpDouble(xxl, other.xxl, t)!,
      radiusSm: lerpDouble(radiusSm, other.radiusSm, t)!,
      radiusMd: lerpDouble(radiusMd, other.radiusMd, t)!,
      radiusLg: lerpDouble(radiusLg, other.radiusLg, t)!,
      radiusPill: lerpDouble(radiusPill, other.radiusPill, t)!,
    );
  }
}

extension NoticeThemeContext on BuildContext {
  NoticeColors get noticeColors => Theme.of(this).extension<NoticeColors>()!;
  AppSpacing get spacing => Theme.of(this).extension<AppSpacing>()!;
}
