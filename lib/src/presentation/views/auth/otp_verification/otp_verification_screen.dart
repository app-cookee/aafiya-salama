import 'dart:async';

import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/constants/storage_constants.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/otp_code_input.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/views/auth/otp_verification/widgets/otp_resend_footer.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

enum OtpFlow {
  signInEmail,
  signInPhone,
  registerEmail,
  registerPhone,
  forgotPasswordEmail,
  forgotPasswordPhone,
}

@RoutePage()
class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({
    super.key,
    required this.flow,
    this.emailDestination = 'jhxxxx@gmail.com',
    this.phoneDestination = '+971 985xxxxxxx',
  });

  final OtpFlow flow;
  final String emailDestination;
  final String phoneDestination;

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  static const int _initialSeconds = 24;

  final ValueNotifier<int> _secondsRemaining = ValueNotifier<int>(
    _initialSeconds,
  );
  final ValueNotifier<String> _otpCode = ValueNotifier<String>('');
  Timer? _resendTimer;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    _secondsRemaining.value = _initialSeconds;
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining.value <= 1) {
        _secondsRemaining.value = 0;
        timer.cancel();
      } else {
        _secondsRemaining.value -= 1;
      }
    });
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    _secondsRemaining.dispose();
    _otpCode.dispose();
    super.dispose();
  }

  bool get _isPhoneFlow => switch (widget.flow) {
    OtpFlow.signInPhone ||
    OtpFlow.registerPhone ||
    OtpFlow.forgotPasswordPhone => true,
    _ => false,
  };

  bool get _isForgotPasswordFlow => switch (widget.flow) {
    OtpFlow.forgotPasswordEmail || OtpFlow.forgotPasswordPhone => true,
    _ => false,
  };

  bool get _isRegistrationFlow => switch (widget.flow) {
    OtpFlow.registerEmail || OtpFlow.registerPhone => true,
    _ => false,
  };

  bool get _showPhoneOtpFallback =>
      widget.flow == OtpFlow.signInEmail ||
      widget.flow == OtpFlow.forgotPasswordEmail;

  Future<void> _onVerify() async {
    final l10n = context.l10n;
    if (_otpCode.value.length < 6) {
      CustomToast.show(
        context,
        message: l10n.validationCompleteOtp,
        isError: true,
      );
      return;
    }

    switch (widget.flow) {
      case OtpFlow.signInEmail:
      case OtpFlow.signInPhone:
      case OtpFlow.registerPhone:
        await LocalStorage.setBool(StorageKey.isLoggedIn, true);
        if (mounted) {
          context.router.replaceAll([BottomNavigationRoute()]);
        }
      case OtpFlow.registerEmail:
        context.router.push(
          OtpVerificationRoute(
            flow: OtpFlow.registerPhone,
            emailDestination: widget.emailDestination,
            phoneDestination: widget.phoneDestination,
          ),
        );
      case OtpFlow.forgotPasswordEmail:
      case OtpFlow.forgotPasswordPhone:
        context.router.push(const CreateNewPasswordRoute());
    }
  }

  void _onSwitchToPhoneOtp() {
    final nextFlow = widget.flow == OtpFlow.forgotPasswordEmail
        ? OtpFlow.forgotPasswordPhone
        : OtpFlow.signInPhone;

    context.router.push(
      OtpVerificationRoute(
        flow: nextFlow,
        emailDestination: widget.emailDestination,
        phoneDestination: widget.phoneDestination,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    final titlePrefix = _isForgotPasswordFlow
        ? l10n.forgotPasswordPrefix
        : l10n.enterYourCodePrefix;
    final titleEmphasis = _isForgotPasswordFlow
        ? l10n.forgotPasswordEmphasis
        : l10n.enterYourCodeEmphasis;

    final messagePrefix = _isPhoneFlow
        ? l10n.otpSentPhonePrefix
        : l10n.otpSentEmailPrefix;
    final destination = _isPhoneFlow
        ? widget.phoneDestination
        : widget.emailDestination;

    return Scaffold(
      backgroundColor: colors.canvasBg,
      body: Column(
        children: [
          Gap(6.h),
          CustomPageHeader(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
            titlePrefix: titlePrefix,
            titleEmphasis: titleEmphasis,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                30.dp,
                24.dp,
                24.dp + context.bottomSafeArea,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: messagePrefix,
                          style: AppTypography.regular(context).copyWith(
                            fontSize: 14.sp,
                            height: 21 / 14,
                            color: colors.textSecondary,
                          ),
                        ),
                        TextSpan(
                          text: destination,
                          style: AppTypography.semiBold(context).copyWith(
                            fontSize: 14.sp,
                            height: 21 / 14,
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(16.dp),
                  OtpCodeInput(onChanged: (code) => _otpCode.value = code),
                  Gap(16.dp),
                  PrimaryButtonWidget(
                    label: l10n.verifyAction,
                    leadingIconAsset: _isRegistrationFlow
                        ? AppImages.icCheck
                        : AppImages.icArrowRight,
                    matchIconDirection: !_isRegistrationFlow,
                    onTap: _onVerify,
                  ),
                  Gap(16.dp),
                  OtpResendFooter(
                    secondsRemaining: _secondsRemaining,
                    showPhoneOtpFallback: _showPhoneOtpFallback,
                    phoneDestination: widget.phoneDestination,
                    onResend: () {
                      _startResendTimer();
                      CustomToast.show(context, message: l10n.otpResentMessage);
                    },
                    onSwitchToPhoneOtp: _onSwitchToPhoneOtp,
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
