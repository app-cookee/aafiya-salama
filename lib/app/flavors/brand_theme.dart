import 'package:flutter/material.dart';

@immutable
class BrandColors extends ThemeExtension<BrandColors> {
  const BrandColors({
    required this.primary,
    required this.onPrimary,
    required this.scaffoldBg,
    required this.cardBg,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
  });

  final Color primary;
  final Color onPrimary;
  final Color scaffoldBg;
  final Color cardBg;
  final Color textPrimary;
  final Color textSecondary;
  final Color border;

  static const BrandColors base = BrandColors(
    primary: Color(0xFF033F40),
    onPrimary: Color(0xFFFFFFFF),
    scaffoldBg: Color(0xFFFFFFFF),
    cardBg: Color(0xFFF8FAFC),
    textPrimary: Color(0xFF033F40),
    textSecondary: Color(0xFF64748B),
    border: Color(0xFFE2E8F0),
  );

  @override
  BrandColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? scaffoldBg,
    Color? cardBg,
    Color? textPrimary,
    Color? textSecondary,
    Color? border,
  }) {
    return BrandColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      scaffoldBg: scaffoldBg ?? this.scaffoldBg,
      cardBg: cardBg ?? this.cardBg,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      border: border ?? this.border,
    );
  }

  @override
  BrandColors lerp(covariant ThemeExtension<BrandColors>? other, double t) {
    if (other is! BrandColors) return this;
    return BrandColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      scaffoldBg: Color.lerp(scaffoldBg, other.scaffoldBg, t)!,
      cardBg: Color.lerp(cardBg, other.cardBg, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      border: Color.lerp(border, other.border, t)!,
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
