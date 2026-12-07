import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/constants/storage_constants.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/otp_code_input.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/success_bottom_sheet.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Set or Change App PIN screen backed by [LocalStorage].
///
/// When no 4-digit PIN is stored yet, shows the "Create your PIN" flow
/// (`New PIN` + `Confirm your PIN`). Once a PIN exists, shows the "Change app
/// PIN" flow (`Current PIN` + `New PIN` + `Confirm new PIN`).
@RoutePage()
class ChangePinScreen extends StatefulWidget {
  const ChangePinScreen({super.key});

  @override
  State<ChangePinScreen> createState() => _ChangePinScreenState();
}

class _ChangePinScreenState extends State<ChangePinScreen> {
  String _currentPin = '';
  String _newPin = '';
  String _confirmPin = '';

  String? get _savedPin {
    final pin = LocalStorage.getString(StorageKey.appPin);
    return (pin != null && pin.length == 4) ? pin : null;
  }

  Future<void> _onSavePin() async {
    final l10n = context.l10n;
    final existingPin = _savedPin;
    final hasExistingPin = existingPin != null;

    if ((hasExistingPin && _currentPin.length < 4) ||
        _newPin.length < 4 ||
        _confirmPin.length < 4) {
      CustomToast.show(
        context,
        message: l10n.validationCompletePin,
        isError: true,
      );
      return;
    }

    if (hasExistingPin && _currentPin != existingPin) {
      CustomToast.show(
        context,
        message: l10n.validationCurrentPinIncorrect,
        isError: true,
      );
      return;
    }

    if (_newPin != _confirmPin) {
      CustomToast.show(
        context,
        message: l10n.validationPinsDoNotMatch,
        isError: true,
      );
      return;
    }

    await LocalStorage.setString(StorageKey.appPin, _newPin);
    if (!mounted) return;

    FocusManager.instance.primaryFocus?.unfocus();
    if (MediaQuery.viewInsetsOf(context).bottom > 0) {
      await Future<void>.delayed(const Duration(milliseconds: 150));
      if (!mounted) return;
    }

    await showSuccessBottomSheet(
      context: context,
      titlePrefix: hasExistingPin
          ? l10n.pinChangedTitlePrefix
          : l10n.pinCreatedTitlePrefix,
      titleEmphasis: hasExistingPin
          ? l10n.pinChangedTitleEmphasis
          : l10n.pinCreatedTitleEmphasis,
      subtitle: hasExistingPin
          ? l10n.pinChangedSubtitle
          : l10n.pinCreatedSubtitle,
      buttonLabel: l10n.doneAction,
      buttonLeadingIconAsset: AppImages.icCheck,
      matchButtonIconDirection: false,
      onButtonTap: () => Navigator.of(context).pop(),
    );

    if (mounted) {
      context.router.maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final hasExistingPin = _savedPin != null;

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: hasExistingPin
                ? l10n.changePinTitlePrefix
                : l10n.createPinTitlePrefix,
            titleEmphasis: hasExistingPin
                ? l10n.changePinTitleEmphasis
                : l10n.createPinTitleEmphasis,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                12.dp,
                24.dp,
                12.dp + context.bottomSafeArea,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (!hasExistingPin) ...[
                    Text(
                      l10n.createPinSubtitle,
                      style: AppTypography.medium(context).copyWith(
                        fontSize: 13.sp,
                        height: 18 / 13,
                        color: colors.textSecondary,
                      ),
                    ),
                    Gap(20.dp),
                  ] else ...[
                    _PinFieldLabel(label: l10n.currentPinLabel),
                    Gap(8.dp),
                    OtpCodeInput(
                      length: 4,
                      obscureText: true,
                      onChanged: (value) => _currentPin = value,
                    ),
                    Gap(20.dp),
                  ],
                  _PinFieldLabel(label: l10n.newPinLabel),
                  Gap(8.dp),
                  OtpCodeInput(
                    length: 4,
                    obscureText: true,
                    onChanged: (value) => _newPin = value,
                  ),
                  Gap(20.dp),
                  _PinFieldLabel(
                    label: hasExistingPin
                        ? l10n.confirmNewPinLabel
                        : l10n.confirmYourPinLabel,
                  ),
                  Gap(8.dp),
                  OtpCodeInput(
                    length: 4,
                    obscureText: true,
                    onChanged: (value) => _confirmPin = value,
                  ),
                  Gap(hasExistingPin ? 24.dp : 20.dp),
                  PrimaryButtonWidget(
                    label: hasExistingPin
                        ? l10n.changePinAction
                        : l10n.confirmPinAction,
                    leadingIconAsset: AppImages.icCheck,
                    matchIconDirection: false,
                    onTap: _onSavePin,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PinFieldLabel extends StatelessWidget {
  const _PinFieldLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return Text(
      label,
      style: AppTypography.medium(context).copyWith(
        fontSize: 14.sp,
        height: 20 / 14,
        letterSpacing: (-0.042).sp,
        color: colors.textSecondary,
      ),
    );
  }
}
