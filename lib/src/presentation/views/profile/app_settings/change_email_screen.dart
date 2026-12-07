import 'dart:async';

import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_text_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/otp_code_input.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/success_bottom_sheet.dart';
import 'package:aafiya_salama/src/presentation/views/auth/otp_verification/widgets/otp_resend_footer.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Two-step Change Email ID screen (email entry -> OTP verification).
@RoutePage()
class ChangeEmailScreen extends StatefulWidget {
  const ChangeEmailScreen({super.key});

  @override
  State<ChangeEmailScreen> createState() => _ChangeEmailScreenState();
}

class _ChangeEmailScreenState extends State<ChangeEmailScreen> {
  final ValueNotifier<bool> _isOtpStep = ValueNotifier<bool>(false);
  final ValueNotifier<int> _secondsRemaining = ValueNotifier<int>(24);
  final TextEditingController _emailController = TextEditingController();
  String _otpCode = '';
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    _isOtpStep.dispose();
    _secondsRemaining.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _secondsRemaining.value = 24;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining.value <= 1) {
        _secondsRemaining.value = 0;
        timer.cancel();
      } else {
        _secondsRemaining.value = _secondsRemaining.value - 1;
      }
    });
  }

  void _sendOtp() {
    final email = _emailController.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      CustomToast.show(
        context,
        message: context.l10n.validationRequiredField,
        isError: true,
      );
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    _otpCode = '';
    _isOtpStep.value = true;
    _startTimer();
  }

  Future<void> _verifyOtp() async {
    final l10n = context.l10n;
    if (_otpCode.length < 6) {
      CustomToast.show(
        context,
        message: l10n.validationCompleteOtp,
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
      titlePrefix: l10n.emailUpdatedTitlePrefix,
      titleEmphasis: l10n.emailUpdatedTitleEmphasis,
      subtitle: l10n.emailUpdatedSubtitle,
      buttonLabel: l10n.doneAction,
      buttonLeadingIconAsset: AppImages.icCheck,
      matchButtonIconDirection: false,
      onButtonTap: () => Navigator.of(context).pop(),
    );

    if (mounted) {
      context.router.pop();
    }
  }

  void _handleBack() {
    if (_isOtpStep.value) {
      _timer?.cancel();
      _isOtpStep.value = false;
      return;
    }
    context.router.maybePop();
  }

  String _maskedEmail() {
    final raw = _emailController.text.trim();
    final parts = raw.split('@');
    if (parts.length != 2 || parts[0].length <= 2) return raw;
    return '${parts[0].substring(0, 2)}xxxx@${parts[1]}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return ValueListenableBuilder<bool>(
      valueListenable: _isOtpStep,
      builder: (context, isOtpStep, child) {
        return PopScope(
          canPop: !isOtpStep,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && isOtpStep) {
              _handleBack();
            }
          },
          child: child!,
        );
      },
      child: Scaffold(
        backgroundColor: colors.scaffoldBg,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Gap(6.h),
            CustomPageHeader(
              titlePrefix: l10n.changeEmailTitlePrefix,
              titleEmphasis: l10n.changeEmailTitleEmphasis,
              onBack: _handleBack,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsetsDirectional.fromSTEB(
                  24.dp,
                  12.dp,
                  24.dp,
                  12.dp + context.bottomSafeArea,
                ),
                child: ValueListenableBuilder<bool>(
                  valueListenable: _isOtpStep,
                  builder: (context, isOtpStep, _) {
                    if (!isOtpStep) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CustomTextField(
                            controller: _emailController,
                            label: l10n.newEmailAddressLabel,
                            isRequired: true,
                            hintText: l10n.newEmailAddressHint,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.done,
                          ),
                          Gap(24.dp),
                          PrimaryButtonWidget(
                            label: l10n.sendOtpAction,
                            leadingIconAsset: AppImages.icArrowRight,
                            onTap: _sendOtp,
                          ),
                        ],
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l10n.otpSentToDestination,
                          style: AppTypography.regular(context).copyWith(
                            fontSize: 14.sp,
                            height: 20 / 14,
                            color: colors.textSecondary,
                          ),
                        ),
                        Gap(2.dp),
                        Text(
                          _maskedEmail(),
                          style: AppTypography.semiBold(context).copyWith(
                            fontSize: 14.sp,
                            height: 20 / 14,
                            color: colors.textPrimary,
                          ),
                        ),
                        Gap(16.dp),
                        OtpCodeInput(onChanged: (code) => _otpCode = code),
                        Gap(16.dp),
                        PrimaryButtonWidget(
                          label: l10n.verifyAndChangeEmailAction,
                          leadingIconAsset: AppImages.icCheck,
                          matchIconDirection: false,
                          onTap: _verifyOtp,
                        ),
                        Gap(16.dp),
                        OtpResendFooter(
                          secondsRemaining: _secondsRemaining,
                          showPhoneOtpFallback: false,
                          phoneDestination: '',
                          onResend: _startTimer,
                          onSwitchToPhoneOtp: () {},
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
