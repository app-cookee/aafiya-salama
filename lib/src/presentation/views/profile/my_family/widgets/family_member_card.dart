import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_family/models/family_member_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Card displaying a linked family member with initials avatar and chevron.
class FamilyMemberCard extends StatelessWidget {
  const FamilyMemberCard({
    super.key,
    required this.member,
    required this.onTap,
  });

  final FamilyMemberItem member;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return AppCardContainer(
      width: double.infinity,
      padding: EdgeInsets.all(16.dp),
      borderRadius: 24.dp,
      elevation: CardElevation.medium,
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44.dp,
            height: 44.dp,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.disabledSurface,
              shape: BoxShape.circle,
            ),
            child: Text(
              member.initials,
              style: AppTypography.medium(context).copyWith(
                fontSize: 16.sp,
                height: 24 / 16,
                letterSpacing: (-0.048).sp,
                color: colors.textSecondary,
              ),
            ),
          ),
          Gap(8.dp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.medium(context).copyWith(
                    fontSize: 14.sp,
                    height: 20 / 14,
                    letterSpacing: (-0.042).sp,
                    color: colors.textPrimary,
                  ),
                ),
                Gap(2.dp),
                Text(
                  '${member.relation}  ·  ${member.maskedId}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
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
    );
  }
}
