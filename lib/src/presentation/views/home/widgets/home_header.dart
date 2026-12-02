import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Top greeting header with user initials pill and notification bell badge.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.firstName,
    required this.initials,
    required this.unreadCount,
    required this.onAvatarTap,
    required this.onNotificationsTap,
  });

  final String firstName;
  final String initials;
  final int unreadCount;
  final VoidCallback onAvatarTap;
  final VoidCallback onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: l10n.homeGreetingPrefix,
                    style: AppTypography.light(context).copyWith(
                      fontSize: 16.sp,
                      height: 26 / 16,
                      letterSpacing: (-0.048).sp,
                      color: colors.textPrimary,
                    ),
                  ),
                  TextSpan(
                    text: ' $firstName',
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 16.sp,
                      height: 26 / 16,
                      letterSpacing: (-0.048).sp,
                      color: colors.textPrimary,
                    ),
                  ),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Gap(12.dp),
          TapScale(
            onTap: onAvatarTap,
            child: Container(
              width: 32.dp,
              height: 32.dp,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.paleTeal,
                boxShadow: [
                  BoxShadow(
                    color: colors.shadowColor.withValues(alpha: 0.12),
                    offset: Offset(0, 8.dp),
                    blurRadius: 12.dp,
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Text(
                initials,
                style: AppTypography.semiBold(context).copyWith(
                  fontSize: 12.sp,
                  height: 18 / 12,
                  letterSpacing: (-0.036).sp,
                  color: colors.textPrimary,
                ),
              ),
            ),
          ),
          Gap(8.dp),
          TapScale(
            onTap: onNotificationsTap,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 32.dp,
                  height: 32.dp,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.cardBg,
                    border: Border.all(color: colors.cardBorder, width: 1.dp),
                  ),
                  alignment: Alignment.center,
                  child: SvgPicture.asset(
                    AppImages.icBell,
                    width: 20.dp,
                    height: 20.dp,
                  ),
                ),
                if (unreadCount > 0)
                  PositionedDirectional(
                    top: (-6.5).dp,
                    end: (-5).dp,
                    child: Container(
                      constraints: BoxConstraints(
                        minWidth: 18.dp,
                        minHeight: 18.dp,
                      ),
                      //    padding: EdgeInsets.symmetric(horizontal: 3.dp),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.error,
                        border: Border.all(color: colors.cardBg, width: 2.dp),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '$unreadCount',
                        style: AppTypography.medium(context).copyWith(
                          fontSize: 10.sp,
                          height: 0.9,
                          letterSpacing: (-0.03).sp,
                          color: colors.onPrimary,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
