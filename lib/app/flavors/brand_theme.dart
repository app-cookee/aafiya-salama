import 'package:aafiya_salama/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

@immutable
class BrandColors extends ThemeExtension<BrandColors> {
  const BrandColors({
    required this.primary,
    required this.primaryAccent,
    required this.onPrimary,
    required this.scaffoldBg,
    required this.canvasBg,
    required this.cardBg,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.border,
    required this.paleTeal,
    required this.error,
    required this.shadowColor,
  });

  final Color primary;
  final Color primaryAccent;
  final Color onPrimary;
  final Color scaffoldBg;
  final Color canvasBg;
  final Color cardBg;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color border;
  final Color paleTeal;
  final Color error;
  final Color shadowColor;

  static const BrandColors base = BrandColors(
    primary: Color(0xFF033F40),
    primaryAccent: Color(0xFF05696B),
    onPrimary: Color(0xFFFFFFFF),
    scaffoldBg: Color(0xFFFFFFFF),
    canvasBg: Color(0xFFF7F7F7),
    cardBg: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF033F40),
    textSecondary: Color(0xFF466463),
    textMuted: Color(0xFF6A8583),
    border: Color(0xFFBFD8D5),
    paleTeal: Color(0xFFBFD8D5),
    error: AppColors.red,
    shadowColor: Color(0xFF002629),
  );

  @override
  BrandColors copyWith({
    Color? primary,
    Color? primaryAccent,
    Color? onPrimary,
    Color? scaffoldBg,
    Color? canvasBg,
    Color? cardBg,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? border,
    Color? paleTeal,
    Color? error,
    Color? shadowColor,
  }) {
    return BrandColors(
      primary: primary ?? this.primary,
      primaryAccent: primaryAccent ?? this.primaryAccent,
      onPrimary: onPrimary ?? this.onPrimary,
      scaffoldBg: scaffoldBg ?? this.scaffoldBg,
      canvasBg: canvasBg ?? this.canvasBg,
      cardBg: cardBg ?? this.cardBg,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      border: border ?? this.border,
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
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      scaffoldBg: Color.lerp(scaffoldBg, other.scaffoldBg, t)!,
      canvasBg: Color.lerp(canvasBg, other.canvasBg, t)!,
      cardBg: Color.lerp(cardBg, other.cardBg, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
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
