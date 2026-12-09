import 'package:material_ui/material_ui.dart';
import 'package:notice_board/core/theme/app_theme_extension.dart';

class AppTheme {
  AppTheme._();

  static const Color _brandCyan = Color(0xFF0891B2);
  static const Color _brandIce = Color(0xFFE6F6FA);
  static const Color _brandInk = Color(0xFF0F2530);
  static const Color _brandRed = Color(0xFFE5484D);

  static const AppSpacing _spacing = AppSpacing();

  static ThemeData get light {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: _brandCyan,
      onPrimary: Colors.white,
      primaryContainer: _brandIce,
      onPrimaryContainer: _brandInk,
      secondary: Color(0xFF0E7490),
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFFD8F0F6),
      onSecondaryContainer: _brandInk,
      error: _brandRed,
      onError: Colors.white,
      errorContainer: Color(0xFFFDECEC),
      onErrorContainer: Color(0xFF7F1D1D),
      surface: Color(0xFFF7FAFC),
      onSurface: _brandInk,
      surfaceContainerHighest: Color(0xFFEBF2F5),
      onSurfaceVariant: Color(0xFF4A6270),
      outline: Color(0xFFD5E4EA),
      outlineVariant: Color(0xFFE6EFF2),
    );

    const noticeColors = NoticeColors(
      unreadCardSurface: Colors.white,
      readCardSurface: Color(0xFFF1F5F8),
      unreadBorder: Color(0xFFA5DAE8),
      readBorder: Color(0xFFE2ECF0),
      unreadTitle: _brandInk,
      readTitle: Color(0xFF566B77),
      unreadMeta: Color(0xFF395564),
      readMeta: Color(0xFF7D909C),
      newBadgeBackground: _brandIce,
      newBadgeForeground: _brandCyan,
      emptyCircleBackground: _brandIce,
      errorCircleBackground: Color(0xFFFDECEC),
      skeletonBase: Color(0xFFE1ECEF),
      skeletonHighlight: Color(0xFFF2F7F9),
      classesIconBackground: _brandIce,
      classesIconForeground: _brandCyan,
      examsIconBackground: Color(0xFFFEF3E2),
      examsIconForeground: Color(0xFFB45309),
      generalIconBackground: Color(0xFFEDF2F7),
      generalIconForeground: Color(0xFF475569),
    );

    return _buildTheme(colorScheme: colorScheme, noticeColors: noticeColors);
  }

  static ThemeData get dark {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF22B8D6),
      onPrimary: Color(0xFF071B24),
      primaryContainer: Color(0xFF133A49),
      onPrimaryContainer: _brandIce,
      secondary: Color(0xFF56CFE6),
      onSecondary: Color(0xFF071B24),
      secondaryContainer: Color(0xFF174354),
      onSecondaryContainer: _brandIce,
      error: Color(0xFFF06469),
      onError: Color(0xFF2B080A),
      errorContainer: Color(0xFF3B1A1E),
      onErrorContainer: Color(0xFFFDD5D7),
      surface: Color(0xFF0B1A22),
      onSurface: Color(0xFFEAF4F8),
      surfaceContainerHighest: Color(0xFF162F3C),
      onSurfaceVariant: Color(0xFF9EB4C0),
      outline: Color(0xFF234252),
      outlineVariant: Color(0xFF18313E),
    );

    const noticeColors = NoticeColors(
      unreadCardSurface: Color(0xFF122834),
      readCardSurface: Color(0xFF0E1F28),
      unreadBorder: Color(0xFF1E5D72),
      readBorder: Color(0xFF193240),
      unreadTitle: Color(0xFFF0F8FB),
      readTitle: Color(0xFF8AA2AF),
      unreadMeta: Color(0xFFA7C1CE),
      readMeta: Color(0xFF69828F),
      newBadgeBackground: Color(0xFF123C4B),
      newBadgeForeground: Color(0xFF38CBE8),
      emptyCircleBackground: Color(0xFF133A49),
      errorCircleBackground: Color(0xFF3B1A1E),
      skeletonBase: Color(0xFF16303D),
      skeletonHighlight: Color(0xFF1F4051),
      classesIconBackground: Color(0xFF123A4A),
      classesIconForeground: Color(0xFF38CBE8),
      examsIconBackground: Color(0xFF3B2A15),
      examsIconForeground: Color(0xFFF5B553),
      generalIconBackground: Color(0xFF1B313E),
      generalIconForeground: Color(0xFF9FB4C0),
    );

    return _buildTheme(colorScheme: colorScheme, noticeColors: noticeColors);
  }

  static ThemeData _buildTheme({required ColorScheme colorScheme, required NoticeColors noticeColors}) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      extensions: [noticeColors, _spacing],
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(_spacing.radiusMd)),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(_spacing.radiusPill)),
        side: BorderSide(color: colorScheme.outline),
        selectedColor: colorScheme.primaryContainer,
        backgroundColor: colorScheme.surface,
        showCheckmark: false,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(_spacing.radiusMd)),
          padding: EdgeInsets.symmetric(horizontal: _spacing.xl, vertical: _spacing.md),
        ),
      ),
    );
  }
}
