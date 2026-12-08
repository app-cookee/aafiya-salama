import 'dart:ui';

import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Shared blurred two-action confirmation dialog used across the app.
class AppConfirmationDialog extends StatelessWidget {
  const AppConfirmationDialog({
    required this.title,
    required this.message,
    required this.cancelLabel,
    required this.confirmLabel,
    this.confirmIconAsset,
    this.matchConfirmIconDirection = false,
    super.key,
  });

  final String title;
  final String message;
  final String cancelLabel;
  final String confirmLabel;
  final String? confirmIconAsset;
  final bool matchConfirmIconDirection;

  static Future<bool?> show(
    BuildContext context, {
    required String title,
    required String message,
    required String cancelLabel,
    required String confirmLabel,
    String? confirmIconAsset,
    bool matchConfirmIconDirection = false,
    bool barrierDismissible = true,
  }) {
    final colors = context.brandColors;
    return showDialog<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: colors.primary.withValues(alpha: 0.7),
      builder: (_) => AppConfirmationDialog(
        title: title,
        message: message,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
        confirmIconAsset: confirmIconAsset,
        matchConfirmIconDirection: matchConfirmIconDirection,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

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
                title,
                style: AppTypography.semiBold(context).copyWith(
                  fontSize: 20.sp,
                  height: 26 / 20,
                  letterSpacing: (-0.06).sp,
                  color: colors.textPrimary,
                ),
              ),
              Gap(8.dp),
              Text(
                message,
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
                      label: cancelLabel,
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
                      label: confirmLabel,
                      leadingIconAsset: confirmIconAsset,
                      matchIconDirection: matchConfirmIconDirection,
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
