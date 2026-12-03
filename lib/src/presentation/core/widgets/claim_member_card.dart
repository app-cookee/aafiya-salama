import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable card displaying a member avatar with initials, name, and relation/ID.
class ClaimMemberCard extends StatelessWidget {
  const ClaimMemberCard({
    super.key,
    required this.title,
    required this.initials,
    required this.name,
    required this.subtitle,
    this.avatarBackgroundColor,
    this.avatarTextColor,
    this.titleStyle,
  });

  final String title;
  final String initials;
  final String name;
  final String subtitle;
  final Color? avatarBackgroundColor;
  final Color? avatarTextColor;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return AppCardContainer(
      width: double.infinity,
      padding: EdgeInsets.all(16.dp),
      borderRadius: 24.dp,
      elevation: CardElevation.low,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style:
                titleStyle ??
                AppTypography.medium(context).copyWith(
                  fontSize: 16.sp,
                  height: 24 / 16,
                  letterSpacing: (-0.048).sp,
                  color: colors.textPrimary,
                ),
          ),
          Gap(16.dp),
          Row(
            children: [
              Container(
                width: 44.dp,
                height: 44.dp,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: avatarBackgroundColor ?? colors.disabledSurface,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  initials,
                  style: AppTypography.medium(context).copyWith(
                    fontSize: 16.sp,
                    height: 24 / 16,
                    letterSpacing: (-0.048).sp,
                    color: avatarTextColor ?? colors.textSecondary,
                  ),
                ),
              ),
              Gap(8.dp),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: AppTypography.medium(context).copyWith(
                        fontSize: 14.sp,
                        height: 20 / 14,
                        letterSpacing: (-0.042).sp,
                        color: colors.textPrimary,
                      ),
                    ),
                    Gap(2.dp),
                    Text(
                      subtitle,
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
            ],
          ),
        ],
      ),
    );
  }
}
