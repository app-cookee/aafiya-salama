import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/claim_status_badge.dart';
import 'package:aafiya_salama/src/presentation/views/claims/models/claim_models.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Card representing a single reimbursement claim or pre-approval in the list.
class ClaimListCard extends StatelessWidget {
  const ClaimListCard({super.key, required this.record, required this.onTap});

  final ClaimRecord record;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final showAmount = record.category == ClaimCategoryTab.reimbursement;

    final iconAsset = switch (record.iconType) {
      ClaimIconType.medical => AppImages.icClaimMedical,
      ClaimIconType.dental => AppImages.icClaimDental,
      ClaimIconType.optical => AppImages.icClaimOptical,
    };

    return AppCardContainer(
      width: double.infinity,
      borderRadius: 24.dp,
      elevation: CardElevation.low,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.all(16.dp),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 44.dp,
                        height: 44.dp,
                        decoration: BoxDecoration(
                          color: colors.paleTeal,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Image.asset(
                          iconAsset,
                          width: 34.dp,
                          height: 34.dp,
                          fit: BoxFit.contain,
                        ),
                      ),
                      Gap(12.dp),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              record.id,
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
                              record.clinicName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.medium(context).copyWith(
                                fontSize: 12.sp,
                                height: 18 / 12,
                                color: colors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(8.dp),
                ClaimStatusBadge(status: record.status),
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
              mainAxisAlignment: showAmount
                  ? MainAxisAlignment.spaceBetween
                  : MainAxisAlignment.end,
              children: [
                if (showAmount)
                  Text(
                    record.listAmount,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 16.sp,
                      height: 24 / 16,
                      letterSpacing: (-0.048).sp,
                      color: colors.textPrimary,
                    ),
                  ),
                Text(
                  record.receivedDate,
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
    );
  }
}
