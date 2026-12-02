import 'dart:ui';

import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Light-theme exit confirmation dialog triggered when pressing system back on
/// the root Home tab.
class ExitConfirmationDialog extends StatelessWidget {
  const ExitConfirmationDialog({super.key});

  static Future<bool?> show(BuildContext context) {
    final colors = context.brandColors;
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      barrierColor: colors.primary.withValues(alpha: 0.45),
      builder: (_) => const ExitConfirmationDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: EdgeInsets.symmetric(horizontal: 24.dp),
        child: AppCardContainer(
          width: double.infinity,
          padding: EdgeInsets.all(20.dp),
          borderColor: colors.cardBorder,
          elevation: CardElevation.medium,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.exitDialogTitle,
                style: AppTypography.semiBold(context).copyWith(
                  fontSize: 18.sp,
                  height: 24 / 18,
                  color: colors.textPrimary,
                ),
              ),
              Gap(8.dp),
              Text(
                l10n.exitDialogMessage,
                style: AppTypography.regular(context).copyWith(
                  fontSize: 14.sp,
                  height: 20 / 14,
                  color: colors.textSecondary,
                ),
              ),
              Gap(20.dp),
              Row(
                children: [
                  Expanded(
                    child: TapScale(
                      onTap: () => Navigator.of(context).pop(false),
                      child: Container(
                        constraints: BoxConstraints(minHeight: 46.dp),
                        padding: EdgeInsetsDirectional.symmetric(
                          horizontal: 16.dp,
                          vertical: 10.dp,
                        ),
                        decoration: BoxDecoration(
                          color: colors.subtleSurface,
                          borderRadius: BorderRadius.circular(24.dp),
                          border: Border.all(color: colors.border, width: 1.dp),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          l10n.cancelAction,
                          style: AppTypography.semiBold(context).copyWith(
                            fontSize: 14.sp,
                            height: 20 / 14,
                            color: colors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Gap(12.dp),
                  Expanded(
                    child: PrimaryButtonWidget(
                      label: l10n.exitAction,
                      minHeight: 46.dp,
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
