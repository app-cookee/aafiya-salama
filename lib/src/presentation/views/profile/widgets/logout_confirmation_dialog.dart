import 'dart:ui';

import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Blurred confirmation dialog shown before signing out from Profile.
class LogoutConfirmationDialog extends StatelessWidget {
  const LogoutConfirmationDialog({super.key});

  static Future<bool?> show(BuildContext context) {
    final colors = context.brandColors;
    return showDialog<bool>(
      context: context,
      barrierDismissible: true,
      barrierColor: colors.primary.withValues(alpha: 0.7),
      builder: (_) => const LogoutConfirmationDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: EdgeInsets.symmetric(horizontal: 16.dp),
        child: AppCardContainer(
          width: double.infinity,
          padding: EdgeInsetsDirectional.all(24.dp),
          borderRadius: 24.dp,
          elevation: CardElevation.medium,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.logoutDialogTitle,
                style: AppTypography.semiBold(context).copyWith(
                  fontSize: 20.sp,
                  height: 26 / 20,
                  letterSpacing: (-0.06).sp,
                  color: colors.textPrimary,
                ),
              ),
              Gap(8.dp),
              Text(
                l10n.logoutDialogMessage,
                style: AppTypography.regular(context).copyWith(
                  fontSize: 14.sp,
                  letterSpacing: (-0.042).sp,
                  color: colors.textSecondary,
                ),
              ),
              Gap(24.dp),
              Row(
                children: [
                  Expanded(
                    child: PrimaryButtonWidget(
                      label: l10n.cancelAction,
                      backgroundColor: colors.cardBg,
                      textColor: colors.textPrimary,
                      borderColor: colors.paleTeal,
                      borderRadius: 42.dp,
                      minHeight: 44.dp,
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.dp,
                        vertical: 8.dp,
                      ),
                      onTap: () => Navigator.of(context).pop(false),
                    ),
                  ),
                  Gap(8.dp),
                  Expanded(
                    child: PrimaryButtonWidget(
                      label: l10n.logoutAction,
                      leadingIconAsset: AppImages.icLogout,
                      matchIconDirection: true,
                      minHeight: 44.dp,
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.dp,
                        vertical: 8.dp,
                      ),
                      onTap: () => Navigator.of(context).pop(true),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
