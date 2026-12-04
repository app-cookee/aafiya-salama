import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Pill-shaped filter chip button with animated active/inactive styling.
class FilterPillButton extends StatelessWidget {
  const FilterPillButton({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.padding,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    return TapScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        constraints: BoxConstraints(minHeight: 36.dp),
        alignment: Alignment.center,
        padding:
            padding ??
            EdgeInsetsDirectional.symmetric(horizontal: 12.dp, vertical: 8.dp),
        decoration: BoxDecoration(
          color: isSelected ? colors.primary : colors.cardBg,
          borderRadius: BorderRadius.circular(999.dp),
          border: isSelected
              ? null
              : Border.all(color: colors.border, width: 1.dp),
        ),
        child: Text(
          label,
          style: AppTypography.semiBold(context).copyWith(
            fontSize: 12.sp,
            height: 16 / 12,
            letterSpacing: (-0.036).sp,
            color: isSelected ? colors.onPrimary : colors.textPrimary,
          ),
        ),
      ),
    );
  }
}
