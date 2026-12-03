import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/success_bottom_sheet.dart';
import 'package:flutter/material.dart';

/// Modal bottom sheet shown after submitting a claim (Screen 23).
class ClaimSuccessBottomSheet {
  const ClaimSuccessBottomSheet._();

  static Future<void> show(
    BuildContext context, {
    required VoidCallback onBackToHome,
  }) {
    final l10n = context.l10n;

    return showSuccessBottomSheet(
      context: context,
      titlePrefix: '${l10n.claimSuccessTitleTop}\n',
      titleEmphasis: l10n.claimSuccessTitleBottom,
      subtitle: l10n.claimSuccessSubtitle,
      buttonLabel: l10n.backToHomeAction,
      buttonLeadingIconAsset: AppImages.icHomeOutline,
      matchButtonIconDirection: false,
      onButtonTap: () {
        Navigator.of(context).pop();
        onBackToHome();
      },
    );
  }
}
