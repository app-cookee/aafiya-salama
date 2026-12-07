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

/// Two-step Change Mobile Number screen (phone entry -> OTP verification).
@RoutePage()
class ChangeMobileScreen extends StatefulWidget {
  const ChangeMobileScreen({super.key});

  @override
  State<ChangeMobileScreen> createState() => _ChangeMobileScreenState();
}

class _ChangeMobileScreenState extends State<ChangeMobileScreen> {
  final ValueNotifier<bool> _isOtpStep = ValueNotifier<bool>(false);
  final ValueNotifier<int> _secondsRemaining = ValueNotifier<int>(24);
  final TextEditingController _mobileController = TextEditingController();
  String _otpCode = '';
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    _isOtpStep.dispose();
    _secondsRemaining.dispose();
    _mobileController.dispose();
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
    final phone = _mobileController.text.trim();
    if (phone.isEmpty) {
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
      titlePrefix: l10n.mobileUpdatedTitlePrefix,
      titleEmphasis: l10n.mobileUpdatedTitleEmphasis,
      subtitle: l10n.mobileUpdatedSubtitle,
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

  String _maskedDestination() {
    final raw = _mobileController.text.trim();
    if (raw.length <= 3) return '+971 $raw';
    return '+971 ${raw.substring(0, 3)}xxxxxxx';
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
              titlePrefix: l10n.changeMobileTitlePrefix,
              titleEmphasis: l10n.changeMobileTitleEmphasis,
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
                            controller: _mobileController,
                            label: l10n.newMobileNumberLabel,
                            hintText: l10n.mobileNumberHint,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.done,
                            prefixWidget: ClipOval(
                              child: Image.asset(
                                AppImages.flagUae,
                                width: 24.dp,
                                height: 24.dp,
                                fit: BoxFit.fill,
                              ),
                            ),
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
                          _maskedDestination(),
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
                          label: l10n.verifyAndChangeNumberAction,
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
