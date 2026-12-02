import 'dart:async';

import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Native interactive human-verification card styled from [BrandColors] with
/// unverified -> verifying -> verified states and full EN/AR RTL support.
class CaptchaVerificationCard extends StatefulWidget {
  const CaptchaVerificationCard({
    super.key,
    required this.captchaChecked,
    this.verifyDuration = const Duration(milliseconds: 350),
  });

  final ValueNotifier<bool> captchaChecked;
  final Duration verifyDuration;

  @override
  State<CaptchaVerificationCard> createState() =>
      _CaptchaVerificationCardState();
}

class _CaptchaVerificationCardState extends State<CaptchaVerificationCard> {
  final ValueNotifier<bool> _isVerifying = ValueNotifier<bool>(false);
  Timer? _verifyTimer;

  @override
  void dispose() {
    _verifyTimer?.cancel();
    _isVerifying.dispose();
    super.dispose();
  }

  void _onTapCard() {
    if (_isVerifying.value) return;

    if (widget.captchaChecked.value) {
      widget.captchaChecked.value = false;
      return;
    }

    if (widget.verifyDuration == Duration.zero) {
      widget.captchaChecked.value = true;
      return;
    }

    _isVerifying.value = true;
    _verifyTimer?.cancel();
    _verifyTimer = Timer(widget.verifyDuration, () {
      if (!mounted) return;
      _isVerifying.value = false;
      widget.captchaChecked.value = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return ListenableBuilder(
      listenable: Listenable.merge([widget.captchaChecked, _isVerifying]),
      builder: (context, _) {
        final isVerified = widget.captchaChecked.value;
        final isVerifying = _isVerifying.value;

        return TapScale(
          onTap: _onTapCard,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: double.infinity,
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 14.dp,
              vertical: 12.dp,
            ),
            decoration: BoxDecoration(
              color: colors.cardBg,
              borderRadius: BorderRadius.circular(14.dp),
              border: Border.all(
                color: isVerified ? colors.primary : colors.border,
                width: 1.dp,
              ),
              boxShadow: [
                BoxShadow(
                  color: colors.shadowColor.withValues(alpha: 0.08),
                  offset: Offset(0, 2.dp),
                  blurRadius: 8.dp,
                ),
              ],
            ),
            child: Row(
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  child: isVerifying
                      ? SizedBox(
                          key: const ValueKey('verifying'),
                          width: 26.dp,
                          height: 26.dp,
                          child: Padding(
                            padding: EdgeInsets.all(3.dp),
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2.dp,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                colors.primary,
                              ),
                            ),
                          ),
                        )
                      : Container(
                          key: ValueKey(isVerified ? 'verified' : 'idle'),
                          width: 26.dp,
                          height: 26.dp,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isVerified ? colors.primary : colors.cardBg,
                            borderRadius: BorderRadius.circular(6.dp),
                            border: isVerified
                                ? null
                                : Border.all(
                                    color: colors.border,
                                    width: 1.8.dp,
                                  ),
                          ),
                          child: isVerified
                              ? SvgPicture.asset(
                                  AppImages.icCheckboxCheck,
                                  width: 16.dp,
                                  height: 16.dp,
                                  colorFilter: ColorFilter.mode(
                                    colors.onPrimary,
                                    BlendMode.srcIn,
                                  ),
                                )
                              : null,
                        ),
                ),
                Gap(12.dp),
                Expanded(
                  child: Text(
                    l10n.iAmNotARobot,
                    style: AppTypography.medium(context).copyWith(
                      fontSize: 14.sp,
                      height: 20 / 14,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                Gap(10.dp),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.verified_user_outlined,
                      size: 22.dp,
                      color: isVerified
                          ? colors.primary
                          : colors.primaryAccent.withValues(alpha: 0.8),
                    ),
                    Gap(2.dp),
                    Text(
                      l10n.captchaBadgeTitle,
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 9.sp,
                        height: 11 / 9,
                        color: colors.textSecondary,
                      ),
                    ),
                    Text(
                      l10n.captchaPrivacyTerms,
                      style: AppTypography.regular(context).copyWith(
                        fontSize: 8.sp,
                        height: 10 / 8,
                        color: colors.textMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
