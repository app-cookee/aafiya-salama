import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Resend countdown timer & optional "Get OTP via Phone" switch shown below
/// the Verify CTA on OTP screens.
class OtpResendFooter extends StatelessWidget {
  const OtpResendFooter({
    super.key,
    required this.secondsRemaining,
    required this.showPhoneOtpFallback,
    required this.phoneDestination,
    required this.onResend,
    required this.onSwitchToPhoneOtp,
  });

  final ValueNotifier<int> secondsRemaining;
  final bool showPhoneOtpFallback;
  final String phoneDestination;
  final VoidCallback onResend;
  final VoidCallback onSwitchToPhoneOtp;

  String _formatCountdown(int seconds) {
    final formatted = seconds.toString().padLeft(2, '0');
    return '00:$formatted';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Column(
      children: [
        ValueListenableBuilder<int>(
          valueListenable: secondsRemaining,
          builder: (context, seconds, _) {
            if (seconds > 0) {
              return Center(
                child: Text(
                  l10n.resendCodeIn(_formatCountdown(seconds)),
                  textAlign: TextAlign.center,
                  style: AppTypography.regular(context).copyWith(
                    fontSize: 13.sp,
                    height: 19 / 13,
                    color: colors.textSecondary,
                  ),
                ),
              );
            }
            return Center(
              child: TapScale(
                onTap: onResend,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 4.dp,
                    horizontal: 8.dp,
                  ),
                  child: Text(
                    l10n.resendCodeNow,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 13.sp,
                      height: 19 / 13,
                      color: colors.textPrimary,
                      decoration: TextDecoration.underline,
                      decorationColor: colors.textPrimary,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        if (showPhoneOtpFallback) ...[
          Gap(16.dp),
          Center(
            child: TapScale(
              onTap: onSwitchToPhoneOtp,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 0.dp, horizontal: 8.dp),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      AppImages.icPhone,
                      width: 20.dp,
                      height: 20.dp,
                      colorFilter: ColorFilter.mode(
                        colors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                    Gap(4.dp),
                    Flexible(
                      child: Text(
                        l10n.getOtpViaPhone(phoneDestination),
                        textAlign: TextAlign.center,
                        style: AppTypography.medium(context).copyWith(
                          fontSize: 13.sp,
                          height: 19 / 13,
                          color: colors.textPrimary,
                          decoration: TextDecoration.underline,
                          decorationColor: colors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
