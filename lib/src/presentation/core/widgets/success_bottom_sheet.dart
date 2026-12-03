import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_bottomsheet_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable confirmation/success modal bottom sheet body matching Figma
/// (`91.dp` success icon, Light + SemiBold `28.sp` title, `12.sp` subtitle,
/// and full-width pill CTA).
class SuccessBottomSheet extends StatelessWidget {
  const SuccessBottomSheet({
    super.key,
    required this.titlePrefix,
    required this.titleEmphasis,
    required this.subtitle,
    required this.buttonLabel,
    required this.onButtonTap,
    this.buttonLeadingIconAsset,
    this.matchButtonIconDirection = true,
    this.iconAsset = AppImages.icSuccessCircle,
    this.iconSize,
    this.topGap,
    this.bottomGap,
  });

  final String titlePrefix;
  final String titleEmphasis;
  final String subtitle;
  final String buttonLabel;
  final VoidCallback onButtonTap;
  final String? buttonLeadingIconAsset;
  final bool matchButtonIconDirection;
  final String iconAsset;
  final double? iconSize;
  final double? topGap;
  final double? bottomGap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final effectiveIconSize = iconSize ?? 91.dp;
    final effectiveTopGap = topGap ?? 47.dp;
    final effectiveBottomGap = bottomGap ?? 68.dp;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Gap(effectiveTopGap),
        SvgPicture.asset(
          iconAsset,
          width: effectiveIconSize,
          height: effectiveIconSize,
          colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
        ),
        Gap(16.dp),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: titlePrefix,
                style: AppTypography.light(context).copyWith(
                  fontSize: 28.sp,
                  height: 1.31,
                  color: colors.textPrimary,
                ),
              ),
              TextSpan(
                text: titleEmphasis,
                style: AppTypography.semiBold(context).copyWith(
                  fontSize: 28.sp,
                  height: 1.31,
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
        Gap(12.dp),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: AppTypography.regular(context).copyWith(
            fontSize: 12.sp,
            height: 18 / 12,
            letterSpacing: (-0.036).sp,
            color: colors.textSecondary,
          ),
        ),
        Gap(effectiveBottomGap),
        PrimaryButtonWidget(
          label: buttonLabel,
          leadingIconAsset: buttonLeadingIconAsset,
          matchIconDirection: matchButtonIconDirection,
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 16.dp,
            vertical: 8.dp,
          ),
          onTap: onButtonTap,
        ),
      ],
    );
  }
}

/// Shows a [SuccessBottomSheet] inside [showCustomBottomSheet].
Future<void> showSuccessBottomSheet({
  required BuildContext context,
  required String titlePrefix,
  required String titleEmphasis,
  required String subtitle,
  required String buttonLabel,
  required VoidCallback onButtonTap,
  String? buttonLeadingIconAsset,
  bool matchButtonIconDirection = true,
  String iconAsset = AppImages.icSuccessCircle,
  double? iconSize,
  double? topGap,
  double? bottomGap,
  bool isDismissible = false,
  bool enableDrag = false,
}) {
  return showCustomBottomSheet<void>(
    context: context,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    padding: EdgeInsetsDirectional.fromSTEB(24.dp, 12.dp, 24.dp, 24.dp),
    child: SuccessBottomSheet(
      titlePrefix: titlePrefix,
      titleEmphasis: titleEmphasis,
      subtitle: subtitle,
      buttonLabel: buttonLabel,
      onButtonTap: onButtonTap,
      buttonLeadingIconAsset: buttonLeadingIconAsset,
      matchButtonIconDirection: matchButtonIconDirection,
      iconAsset: iconAsset,
      iconSize: iconSize,
      topGap: topGap,
      bottomGap: bottomGap,
    ),
  );
}
