import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_bottomsheet_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Modal bottom sheet shown after submitting a claim (Screen 23).
class ClaimSuccessBottomSheet extends StatelessWidget {
  const ClaimSuccessBottomSheet({super.key, required this.onBackToHome});

  final VoidCallback onBackToHome;

  static Future<void> show(
    BuildContext context, {
    required VoidCallback onBackToHome,
  }) {
    return showCustomBottomSheet<void>(
      context: context,
      isDismissible: false,
      enableDrag: false,
      padding: EdgeInsetsDirectional.fromSTEB(24.dp, 12.dp, 24.dp, 24.dp),
      child: ClaimSuccessBottomSheet(onBackToHome: onBackToHome),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Gap(20.dp),
        Container(
          width: 91.dp,
          height: 91.dp,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colors.primary,
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset(
            AppImages.icCheck,
            width: 42.dp,
            height: 42.dp,
            colorFilter: ColorFilter.mode(colors.onPrimary, BlendMode.srcIn),
          ),
        ),
        Gap(16.dp),
        Text(
          l10n.claimSuccessTitleTop,
          textAlign: TextAlign.center,
          style: AppTypography.light(context).copyWith(
            fontSize: 28.sp,
            height: 36 / 28,
            letterSpacing: (-0.5).sp,
            color: colors.textPrimary,
          ),
        ),
        Text(
          l10n.claimSuccessTitleBottom,
          textAlign: TextAlign.center,
          style: AppTypography.bold(context).copyWith(
            fontSize: 28.sp,
            height: 36 / 28,
            letterSpacing: (-0.5).sp,
            color: colors.textPrimary,
          ),
        ),
        Gap(12.dp),
        Text(
          l10n.claimSuccessSubtitle,
          textAlign: TextAlign.center,
          style: AppTypography.regular(context).copyWith(
            fontSize: 13.sp,
            height: 20 / 13,
            color: colors.textSecondary,
          ),
        ),
        Gap(32.dp),
        PrimaryButtonWidget(
          label: l10n.backToHomeAction,
          leadingIconAsset: AppImages.icNavHome,
          onTap: () {
            Navigator.of(context).pop();
            onBackToHome();
          },
        ),
      ],
    );
  }
}
