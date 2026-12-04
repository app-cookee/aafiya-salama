import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/notifications/models/notification_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Card representing a single notification with unread highlight, status, and timestamp.
class NotificationCard extends StatelessWidget {
  const NotificationCard({super.key, required this.item, this.onTap});

  final NotificationItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return TapScale(
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: colors.cardBg,
          borderRadius: BorderRadius.circular(20.dp),
          boxShadow: [
            BoxShadow(
              color: colors.shadowColor.withValues(alpha: 0.08),
              offset: Offset(0, 2.dp),
              blurRadius: 8.dp,
            ),
          ],
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.dp),
          border: Border.all(
            color: item.isUnread ? colors.tealAccent : colors.cardBorder,
            width: 1.dp,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 9.dp,
                vertical: 8.dp,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    item.isUnread
                        ? AppImages.icNotificationUnread
                        : AppImages.icNotificationRead,
                    width: 44.dp,
                    height: 44.dp,
                  ),
                  Gap(12.dp),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.semiBold(context).copyWith(
                            fontSize: 14.sp,
                            height: 24 / 14,
                            letterSpacing: (-0.042).sp,
                            color: colors.textPrimary,
                          ),
                        ),
                        Text(
                          item.body,
                          style: AppTypography.regular(context).copyWith(
                            fontSize: 12.sp,
                            height: 16 / 12,
                            letterSpacing: (-0.036).sp,
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(12.dp),
                  SizedBox(
                    width: 80.dp,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 10.dp,
                            vertical: 4.dp,
                          ),
                          decoration: BoxDecoration(
                            color: colors.tealAccent,
                            borderRadius: BorderRadius.circular(999.dp),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            item.statusLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.semiBold(context).copyWith(
                              fontSize: 12.sp,
                              height: 16 / 12,
                              letterSpacing: (-0.036).sp,
                              color: colors.textPrimary,
                            ),
                          ),
                        ),
                        Gap(10.dp),
                        SvgPicture.asset(
                          AppImages.icChevronRightThin,
                          width: 20.dp,
                          height: 20.dp,
                          matchTextDirection: true,
                          colorFilter: ColorFilter.mode(
                            colors.primary,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              color: colors.subtleSurface,
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 16.dp,
                vertical: 6.dp,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.typeLabel,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 14.sp,
                      height: 20 / 14,
                      letterSpacing: (-0.042).sp,
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    '${item.dateLabel}  •  ${item.timeLabel}',
                    style: AppTypography.regular(context).copyWith(
                      fontSize: 12.sp,
                      height: 24 / 12,
                      letterSpacing: (-0.036).sp,
                      color: colors.textPrimary,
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
