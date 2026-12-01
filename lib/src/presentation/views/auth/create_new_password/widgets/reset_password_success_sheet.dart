import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_bottomsheet_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Displays the "Reset Password Successful" modal bottom sheet matching Figma
/// node `2426:416`.
Future<void> showResetPasswordSuccessBottomSheet(BuildContext context) {
  final colors = context.brandColors;
  final l10n = context.l10n;

  return showCustomBottomSheet<void>(
    context: context,
    isDismissible: false,
    enableDrag: false,
    padding: EdgeInsetsDirectional.fromSTEB(24.dp, 12.dp, 24.dp, 24.dp),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Gap(32.dp),
        SvgPicture.asset(
          AppImages.icSuccessCircle,
          width: 91.dp,
          height: 91.dp,
          colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
        ),
        Gap(16.dp),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: l10n.resetPasswordSuccessPrefix,
                style: AppTypography.light(context).copyWith(
                  fontSize: 28.sp,
                  height: 1.31,
                  color: colors.textPrimary,
                ),
              ),
              TextSpan(
                text: l10n.resetPasswordSuccessEmphasis,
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
          l10n.resetPasswordSuccessMessage,
          textAlign: TextAlign.center,
          style: AppTypography.regular(context).copyWith(
            fontSize: 12.sp,
            height: 18 / 12,
            letterSpacing: (-0.036).sp,
            color: colors.textSecondary,
          ),
        ),
        Gap(58.dp),
        PrimaryButtonWidget(
          label: l10n.backToLogin,
          leadingIconAsset: AppImages.icLogin,
          matchIconDirection: false,
          onTap: () {
            Navigator.of(context).pop();
            context.router.replaceAll([const SignInRoute()]);
          },
        ),
      ],
    ),
  );
}
