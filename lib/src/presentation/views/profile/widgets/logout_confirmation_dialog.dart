import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_confirmation_dialog.dart';
import 'package:flutter/material.dart';

/// Blurred confirmation dialog shown before signing out from Profile.
class LogoutConfirmationDialog extends StatelessWidget {
  const LogoutConfirmationDialog({super.key});

  static Future<bool?> show(BuildContext context) {
    final l10n = context.l10n;
    return AppConfirmationDialog.show(
      context,
      title: l10n.logoutDialogTitle,
      message: l10n.logoutDialogMessage,
      cancelLabel: l10n.cancelAction,
      confirmLabel: l10n.logoutAction,
      confirmIconAsset: AppImages.icLogout,
      matchConfirmIconDirection: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppConfirmationDialog(
      title: l10n.logoutDialogTitle,
      message: l10n.logoutDialogMessage,
      cancelLabel: l10n.cancelAction,
      confirmLabel: l10n.logoutAction,
      confirmIconAsset: AppImages.icLogout,
      matchConfirmIconDirection: true,
    );
  }
}
