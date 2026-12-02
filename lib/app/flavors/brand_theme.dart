import 'package:aafiya_salama/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

@immutable
class BrandColors extends ThemeExtension<BrandColors> {
  const BrandColors({
    required this.primary,
    required this.primaryAccent,
    required this.accent,
    required this.tealAccent,
    required this.onPrimary,
    required this.scaffoldBg,
    required this.canvasBg,
    required this.cardBg,
    required this.subtleSurface,
    required this.disabledSurface,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.border,
    required this.cardBorder,
    required this.paleTeal,
    required this.error,
    required this.shadowColor,
  });

  final Color primary;
  final Color primaryAccent;
  final Color accent;
  final Color tealAccent;
  final Color onPrimary;
  final Color scaffoldBg;
  final Color canvasBg;
  final Color cardBg;
  final Color subtleSurface;
  final Color disabledSurface;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color border;
  final Color cardBorder;
  final Color paleTeal;
  final Color error;
  final Color shadowColor;

  static const BrandColors base = BrandColors(
    primary: Color(0xFF033F40),
    primaryAccent: Color(0xFF05696B),
    accent: Color(0xFFF7C513),
    tealAccent: Color(0xFF5FBEBB),
    onPrimary: Color(0xFFFFFFFF),
    scaffoldBg: Color(0xFFFFFFFF),
    canvasBg: Color(0xFFF7F7F7),
    cardBg: Color(0xFFFFFFFF),
    subtleSurface: Color(0xFFF3F8F7),
    disabledSurface: Color(0xFFE8EDEE),
    textPrimary: Color(0xFF033F40),
    textSecondary: Color(0xFF466463),
    textMuted: Color(0xFF6A8583),
    border: Color(0xFFBFD8D5),
    cardBorder: Color(0xFFE9E9E9),
    paleTeal: Color(0xFFBFD8D5),
    error: AppColors.red,
    shadowColor: Color(0xFF002629),
  );

  @override
  BrandColors copyWith({
    Color? primary,
    Color? primaryAccent,
    Color? accent,
    Color? tealAccent,
    Color? onPrimary,
    Color? scaffoldBg,
    Color? canvasBg,
    Color? cardBg,
    Color? subtleSurface,
    Color? disabledSurface,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? border,
    Color? cardBorder,
    Color? paleTeal,
    Color? error,
    Color? shadowColor,
  }) {
    return BrandColors(
      primary: primary ?? this.primary,
      primaryAccent: primaryAccent ?? this.primaryAccent,
      accent: accent ?? this.accent,
      tealAccent: tealAccent ?? this.tealAccent,
      onPrimary: onPrimary ?? this.onPrimary,
      scaffoldBg: scaffoldBg ?? this.scaffoldBg,
      canvasBg: canvasBg ?? this.canvasBg,
      cardBg: cardBg ?? this.cardBg,
      subtleSurface: subtleSurface ?? this.subtleSurface,
      disabledSurface: disabledSurface ?? this.disabledSurface,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      border: border ?? this.border,
      cardBorder: cardBorder ?? this.cardBorder,
      paleTeal: paleTeal ?? this.paleTeal,
      error: error ?? this.error,
      shadowColor: shadowColor ?? this.shadowColor,
    );
  }

  @override
  BrandColors lerp(covariant ThemeExtension<BrandColors>? other, double t) {
    if (other is! BrandColors) return this;
    return BrandColors(
      primary: Color.lerp(primary, other.primary, t)!,
      primaryAccent: Color.lerp(primaryAccent, other.primaryAccent, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      tealAccent: Color.lerp(tealAccent, other.tealAccent, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      scaffoldBg: Color.lerp(scaffoldBg, other.scaffoldBg, t)!,
      canvasBg: Color.lerp(canvasBg, other.canvasBg, t)!,
      cardBg: Color.lerp(cardBg, other.cardBg, t)!,
      subtleSurface: Color.lerp(subtleSurface, other.subtleSurface, t)!,
      disabledSurface: Color.lerp(disabledSurface, other.disabledSurface, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      paleTeal: Color.lerp(paleTeal, other.paleTeal, t)!,
      error: Color.lerp(error, other.error, t)!,
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t)!,
    );
  }
}

extension BrandColorsContext on BuildContext {
  BrandColors get brandColors {
    final ext = Theme.of(this).extension<BrandColors>();
    assert(
      ext != null,
      'BrandColors ThemeExtension is not registered in ThemeData.',
    );
    return ext ?? BrandColors.base;
  }
}
