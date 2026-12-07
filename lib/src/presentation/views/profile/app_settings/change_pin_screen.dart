import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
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

/// Change App PIN screen with Current, New, and Confirm 4-digit PIN inputs.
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

  Future<void> _onSavePin() async {
    final l10n = context.l10n;
    if (_currentPin.length < 4 ||
        _newPin.length < 4 ||
        _confirmPin.length < 4) {
      CustomToast.show(
        context,
        message: l10n.validationCompletePin,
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

    FocusManager.instance.primaryFocus?.unfocus();
    if (MediaQuery.viewInsetsOf(context).bottom > 0) {
      await Future<void>.delayed(const Duration(milliseconds: 150));
      if (!mounted) return;
    }

    await showSuccessBottomSheet(
      context: context,
      titlePrefix: l10n.pinChangedTitlePrefix,
      titleEmphasis: l10n.pinChangedTitleEmphasis,
      subtitle: l10n.pinChangedSubtitle,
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

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: l10n.changePinTitlePrefix,
            titleEmphasis: l10n.changePinTitleEmphasis,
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
                  _PinFieldLabel(label: l10n.currentPinLabel),
                  Gap(8.dp),
                  OtpCodeInput(
                    length: 4,
                    obscureText: true,
                    onChanged: (value) => _currentPin = value,
                  ),
                  Gap(20.dp),
                  _PinFieldLabel(label: l10n.newPinLabel),
                  Gap(8.dp),
                  OtpCodeInput(
                    length: 4,
                    obscureText: true,
                    onChanged: (value) => _newPin = value,
                  ),
                  Gap(20.dp),
                  _PinFieldLabel(label: l10n.confirmNewPinLabel),
                  Gap(8.dp),
                  OtpCodeInput(
                    length: 4,
                    obscureText: true,
                    onChanged: (value) => _confirmPin = value,
                  ),
                  Gap(24.dp),
                  PrimaryButtonWidget(
                    label: l10n.changePinAction,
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
