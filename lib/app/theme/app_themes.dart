import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppThemes {
  const AppThemes._();

  static ThemeData buildLightTheme({
    required BrandConfig brandConfig,
    required Locale locale,
  }) {
    final colors = brandConfig.colors;
    final fontFamily = AppTypography.fontFamilyForLocale(locale);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: fontFamily,
      colorScheme: ColorScheme.light(
        primary: colors.primary,
        onPrimary: colors.onPrimary,
        secondary: colors.primary,
        onSecondary: colors.onPrimary,
        error: const Color(0xFFEF4444),
        onError: colors.onPrimary,
        surface: colors.scaffoldBg,
        onSurface: colors.textPrimary,
      ),
      scaffoldBackgroundColor: colors.scaffoldBg,
      extensions: <ThemeExtension<dynamic>>[colors],
      appBarTheme: AppBarTheme(
        backgroundColor: colors.scaffoldBg,
        elevation: 0,
        iconTheme: IconThemeData(color: colors.textPrimary),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
    );
  }
}
