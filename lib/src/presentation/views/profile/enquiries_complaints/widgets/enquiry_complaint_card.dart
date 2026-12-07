import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/profile/enquiries_complaints/models/enquiry_complaint_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Card displaying an enquiry or complaint summary, status pill, and doc count.
class EnquiryComplaintCard extends StatelessWidget {
  const EnquiryComplaintCard({super.key, required this.item, this.onTap});

  final EnquiryComplaintItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final isResolved = item.status == EnquiryComplaintStatus.resolved;

    return TapScale(
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: colors.cardBg,
          borderRadius: BorderRadius.circular(24.dp),
          boxShadow: [
            BoxShadow(
              color: colors.shadowColor.withValues(alpha: 0.08),
              offset: Offset(0, 2.dp),
              blurRadius: 8.dp,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.all(16.dp),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44.dp,
                    height: 44.dp,
                    decoration: BoxDecoration(
                      color: colors.paleTeal,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: SvgPicture.asset(
                      AppImages.icMessageChatCircle,
                      width: 20.dp,
                      height: 20.dp,
                      colorFilter: ColorFilter.mode(
                        colors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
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
                            fontSize: 16.sp,
                            height: 24 / 16,
                            letterSpacing: (-0.048).sp,
                            color: colors.textPrimary,
                          ),
                        ),
                        Gap(2.dp),
                        Text(
                          item.description,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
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
                  Container(
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: 10.dp,
                      vertical: 4.dp,
                    ),
                    decoration: BoxDecoration(
                      color: isResolved ? colors.primary : colors.tealAccent,
                      borderRadius: BorderRadius.circular(999.dp),
                    ),
                    child: Text(
                      isResolved
                          ? l10n.enquiryStatusResolved
                          : l10n.enquiryStatusInReview,
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 12.sp,
                        height: 16 / 12,
                        letterSpacing: (-0.036).sp,
                        color: isResolved
                            ? colors.onPrimary
                            : colors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              color: colors.subtleSurface,
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 16.dp,
                vertical: 8.dp,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.enquiryDocsCount(item.docsCount),
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 16.sp,
                      height: 20 / 16,
                      letterSpacing: (-0.048).sp,
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    item.dateLabel,
                    style: AppTypography.medium(context).copyWith(
                      fontSize: 14.sp,
                      height: 20 / 14,
                      letterSpacing: (-0.042).sp,
                      color: colors.textSecondary,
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
