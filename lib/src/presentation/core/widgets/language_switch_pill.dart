import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:flutter/material.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable EN / عَرَبِيّ pill language toggle matching Figma (`112.dp x 40.dp`
/// outer white pill, `2.dp` inset, active deep-green pill).
class LanguageSwitchPill extends StatelessWidget {
  const LanguageSwitchPill({
    super.key,
    required this.currentLocale,
    required this.onLocaleSelected,
    this.backgroundColor,
    this.activePillColor,
    this.activeTextColor,
    this.inactiveTextColor,
  });

  final Locale currentLocale;
  final ValueChanged<Locale> onLocaleSelected;
  final Color? backgroundColor;
  final Color? activePillColor;
  final Color? activeTextColor;
  final Color? inactiveTextColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final isArabic = currentLocale.languageCode == 'ar';
    final effectiveBg = backgroundColor ?? colors.onPrimary;
    final effectiveActiveBg = activePillColor ?? colors.primary;
    final effectiveActiveText = activeTextColor ?? colors.onPrimary;
    final effectiveInactiveText = inactiveTextColor ?? colors.primary;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        constraints: BoxConstraints(minWidth: 112.dp, minHeight: 40.dp),
        padding: EdgeInsets.all(2.dp),
        decoration: BoxDecoration(
          color: effectiveBg,
          borderRadius: BorderRadius.circular(38.dp),
          boxShadow: [
            BoxShadow(
              color: colors.shadowColor.withValues(alpha: 0.12),
              offset: Offset(0, 2.dp),
              blurRadius: 8.dp,
            ),
          ],
        ),
        child: IntrinsicWidth(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _LangOption(
                label: l10n.languageEn,
                fontFamily: 'Poppins',
                isSelected: !isArabic,
                activeColor: effectiveActiveBg,
                activeTextColor: effectiveActiveText,
                inactiveTextColor: effectiveInactiveText,
                onTap: () => onLocaleSelected(const Locale('en')),
              ),
              _LangOption(
                label: l10n.languageAr,
                fontFamily: 'Cairo',
                isSelected: isArabic,
                activeColor: effectiveActiveBg,
                activeTextColor: effectiveActiveText,
                inactiveTextColor: effectiveInactiveText,
                onTap: () => onLocaleSelected(const Locale('ar')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LangOption extends StatelessWidget {
  const _LangOption({
    required this.label,
    required this.fontFamily,
    required this.isSelected,
    required this.activeColor,
    required this.activeTextColor,
    required this.inactiveTextColor,
    required this.onTap,
  });

  final String label;
  final String fontFamily;
  final bool isSelected;
  final Color activeColor;
  final Color activeTextColor;
  final Color inactiveTextColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        constraints: BoxConstraints(minWidth: 54.dp, minHeight: 36.dp),
        padding: EdgeInsets.symmetric(horizontal: 10.dp, vertical: 6.dp),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? activeColor : Colors.transparent,
          borderRadius: BorderRadius.circular(99.dp),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: AppTypography.bold(context).copyWith(
            fontFamily: fontFamily,
            fontSize: 14.sp,
            height: 20 / 14,
            letterSpacing: (-0.048).sp,
            color: isSelected ? activeTextColor : inactiveTextColor,
          ),
        ),
      ),
    );
  }
}
