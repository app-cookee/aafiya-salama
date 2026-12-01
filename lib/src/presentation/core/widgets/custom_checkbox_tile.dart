import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable rounded checkbox tile matching Figma (`24.dp` box, `8.dp` radius).
class CustomCheckboxTile extends StatelessWidget {
  const CustomCheckboxTile({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.labelWidget,
    this.activeColor,
    this.borderColor,
    this.checkColor,
  }) : assert(label != null || labelWidget != null);

  final bool value;
  final ValueChanged<bool> onChanged;
  final String? label;
  final Widget? labelWidget;
  final Color? activeColor;
  final Color? borderColor;
  final Color? checkColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final effectiveActive = activeColor ?? colors.primary;
    final effectiveBorder = borderColor ?? colors.border;
    final effectiveCheck = checkColor ?? colors.onPrimary;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChanged(!value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 140),
            width: 24.dp,
            height: 24.dp,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: value ? effectiveActive : colors.cardBg,
              borderRadius: BorderRadius.circular(8.dp),
              border: value
                  ? null
                  : Border.all(color: effectiveBorder, width: 1.5.dp),
            ),
            child: value
                ? SvgPicture.asset(
                    AppImages.icCheckboxCheck,
                    width: 16.dp,
                    height: 16.dp,
                    colorFilter: ColorFilter.mode(
                      effectiveCheck,
                      BlendMode.srcIn,
                    ),
                  )
                : null,
          ),
          Gap(8.dp),
          Expanded(
            child:
                labelWidget ??
                Text(
                  label!,
                  style: AppTypography.regular(context).copyWith(
                    fontSize: 15.sp,
                    height: 22 / 15,
                    color: colors.textSecondary,
                  ),
                ),
          ),
        ],
      ),
    );
  }
}
