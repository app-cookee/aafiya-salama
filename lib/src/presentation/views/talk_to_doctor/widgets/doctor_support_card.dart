import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Actionable doctor support line card on [TalkToDoctorScreen].
class DoctorSupportCard extends StatelessWidget {
  const DoctorSupportCard({
    super.key,
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return AppCardContainer(
      width: double.infinity,
      borderRadius: 23.dp,
      elevation: CardElevation.low,
      padding: EdgeInsets.all(16.dp),
      onTap: onTap,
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
              AppImages.icPhone,
              width: 24.dp,
              height: 24.dp,
              colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
            ),
          ),
          Gap(12.dp),
          Expanded(
            child: Text(
              label,
              style: AppTypography.medium(context).copyWith(
                fontSize: 15.sp,
                height: 26 / 15,
                letterSpacing: (-0.003 * 15).sp,
                color: colors.textPrimary,
              ),
            ),
          ),
          Gap(12.dp),
          SvgPicture.asset(
            AppImages.icChevronRight,
            width: 24.dp,
            height: 24.dp,
            matchTextDirection: true,
            colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
          ),
        ],
      ),
    );
  }
}
