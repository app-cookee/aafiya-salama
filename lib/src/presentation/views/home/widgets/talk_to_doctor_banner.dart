import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_colors.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Telehealth promotional banner ("Anytime / Talk to a doctor") on [HomeScreen].
class TalkToDoctorBanner extends StatelessWidget {
  const TalkToDoctorBanner({super.key, required this.onCallNowTap});

  final VoidCallback onCallNowTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(24.dp, 18.dp, 24.dp, 0),
      child: AppCardContainer(
        width: double.infinity,
        backgroundColor: colors.primary,
        elevation: CardElevation.medium,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                AppImages.bannerTalkToDoctor,
                fit: BoxFit.cover,
                alignment: const Alignment(0.25, -0.35),
                matchTextDirection: true,
              ),
            ),

            Padding(
              padding: EdgeInsets.all(16.dp),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.anytimeBadge,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 13.sp,
                      height: 16 / 13,
                      letterSpacing: (-0.039).sp,
                      color: colors.accent,
                    ),
                  ),
                  Gap(2.dp),
                  Text(
                    l10n.talkToADoctorTitle,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 16.sp,
                      height: 24 / 16,
                      color: colors.onPrimary,
                    ),
                  ),
                  Gap(20.dp),
                  TapScale(
                    onTap: onCallNowTap,
                    child: Container(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 20.dp,
                        vertical: 6.dp,
                      ),
                      decoration: BoxDecoration(
                        color: colors.accent,
                        borderRadius: BorderRadius.circular(999.dp),
                      ),
                      child: Text(
                        l10n.callNowAction,
                        style: AppTypography.semiBold(context).copyWith(
                          fontSize: 14.sp,
                          height: 24 / 14,
                          letterSpacing: (-0.042).sp,
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
