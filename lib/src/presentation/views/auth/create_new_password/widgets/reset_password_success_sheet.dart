import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/success_bottom_sheet.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Displays the "Reset Password Successful" modal bottom sheet matching Figma
/// node `2426:416`.
Future<void> showResetPasswordSuccessBottomSheet(BuildContext context) {
  final l10n = context.l10n;

  return showSuccessBottomSheet(
    context: context,
    titlePrefix: l10n.resetPasswordSuccessPrefix,
    titleEmphasis: l10n.resetPasswordSuccessEmphasis,
    subtitle: l10n.resetPasswordSuccessMessage,
    buttonLabel: l10n.backToLogin,
    buttonLeadingIconAsset: AppImages.icLogin,
    matchButtonIconDirection: false,
    iconSize: 85.dp,
    topGap: 63.dp,
    bottomGap: 58.dp,
    onButtonTap: () {
      Navigator.of(context).pop();
      context.router.replaceAll([const SignInRoute()]);
    },
  );
}
