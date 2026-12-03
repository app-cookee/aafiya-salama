import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Centered member avatar, full name, and membership number header.
class ProfileIdentityHeader extends StatelessWidget {
  const ProfileIdentityHeader({
    super.key,
    required this.initials,
    required this.fullName,
    required this.memberNumber,
  });

  final String initials;
  final String fullName;
  final String memberNumber;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 82.dp,
          height: 82.dp,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.paleTeal,
          ),
          alignment: Alignment.center,
          child: Text(
            initials,
            style: AppTypography.semiBold(context).copyWith(
              fontSize: 25.sp,
              height: 26 / 25,
              letterSpacing: (-0.003 * 25).sp,
              color: colors.textPrimary,
            ),
          ),
        ),
        Gap(12.dp),
        Text(
          fullName,
          textAlign: TextAlign.center,
          style: AppTypography.semiBold(context).copyWith(
            fontSize: 18.sp,
            height: 24 / 18,
            letterSpacing: (-0.003 * 18).sp,
            color: colors.textPrimary,
          ),
        ),
        Gap(2.dp),
        Text(
          memberNumber,
          textAlign: TextAlign.center,
          style: AppTypography.regular(context).copyWith(
            fontSize: 12.sp,
            height: 18 / 12,
            letterSpacing: (-0.003 * 12).sp,
            color: colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
