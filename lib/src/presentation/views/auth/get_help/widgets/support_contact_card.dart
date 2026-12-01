import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Feature action card used on [GetHelpScreen] matching Figma node `2426:578`.
class SupportContactCard extends StatelessWidget {
  const SupportContactCard({
    super.key,
    required this.iconAsset,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String iconAsset;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return TapScale(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.dp),
        decoration: BoxDecoration(
          color: colors.cardBg,
          borderRadius: BorderRadius.circular(23.dp),
          boxShadow: [
            BoxShadow(
              color: colors.shadowColor.withValues(alpha: 0.08),
              offset: Offset(0, 2.dp),
              blurRadius: 4.dp,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40.dp,
              height: 40.dp,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.paleTeal,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                iconAsset,
                width: 24.dp,
                height: 24.dp,
                colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
              ),
            ),
            Gap(12.dp),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 18.sp,
                      height: 26 / 18,
                      letterSpacing: (-0.054).sp,
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    textDirection: TextDirection.ltr,
                    style: AppTypography.regular(context).copyWith(
                      fontSize: 13.sp,
                      height: 20 / 13,
                      letterSpacing: (-0.039).sp,
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Gap(8.dp),
            SvgPicture.asset(
              AppImages.icChevronRight,
              width: 24.dp,
              height: 24.dp,
              matchTextDirection: true,
              colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
            ),
          ],
        ),
      ),
    );
  }
}
