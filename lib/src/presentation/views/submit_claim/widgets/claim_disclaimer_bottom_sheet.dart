import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_bottomsheet_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Modal bottom sheet displaying the full Claim Submission Disclaimer (Screen 22).
class ClaimDisclaimerBottomSheet extends StatelessWidget {
  const ClaimDisclaimerBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showCustomBottomSheet<void>(
      context: context,
      padding: EdgeInsetsDirectional.fromSTEB(24.dp, 12.dp, 24.dp, 24.dp),
      child: const ClaimDisclaimerBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Gap(5.dp),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: l10n.claimDisclaimerTitlePrefix,
                style: AppTypography.light(context).copyWith(
                  fontSize: 18.sp,
                  height: 26 / 18,
                  letterSpacing: (-0.054).sp,
                  color: colors.textPrimary,
                ),
              ),
              TextSpan(
                text: l10n.claimDisclaimerTitleEmphasis,
                style: AppTypography.semiBold(context).copyWith(
                  fontSize: 18.sp,
                  height: 26 / 18,
                  letterSpacing: (-0.054).sp,
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        Gap(12.dp),
        Text(
          l10n.claimDisclaimerBody,
          style: AppTypography.regular(context).copyWith(
            fontSize: 12.sp,
            height: 18 / 12,
            letterSpacing: (-0.036).sp,
            color: colors.textSecondary,
          ),
        ),
        Gap(12.dp),
        PrimaryButtonWidget(
          label: l10n.okayAction,
          leadingIconAsset: AppImages.icCheck,
          matchIconDirection: false,
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 16.dp,
            vertical: 8.dp,
          ),
          onTap: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
