import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_eprescriptions/models/eprescription_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Card displaying an ePrescription request, status badge, and Drugs link.
class EPrescriptionCard extends StatelessWidget {
  const EPrescriptionCard({
    super.key,
    required this.item,
    required this.onDrugsTap,
  });

  final EPrescriptionItem item;
  final VoidCallback onDrugsTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final isApproved = item.status == EPrescriptionStatus.approved;
    final statusLabel = isApproved
        ? l10n.prescriptionStatusApproved
        : l10n.prescriptionStatusInReview;

    return AppCardContainer(
      width: double.infinity,
      padding: EdgeInsets.all(16.dp),
      borderRadius: 24.dp,
      borderColor: colors.canvasBg,
      borderWidth: 1.dp,
      elevation: CardElevation.low,
      child: Row(
        children: [
          Container(
            width: 44.dp,
            height: 44.dp,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.paleTeal,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              AppImages.icMedicinePill,
              width: 20.dp,
              height: 20.dp,
              colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
            ),
          ),
          Gap(12.dp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.requestNumber,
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
                  item.memberName,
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                constraints: BoxConstraints(minWidth: 80.dp),
                alignment: Alignment.center,
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 10.dp,
                  vertical: 4.dp,
                ),
                decoration: BoxDecoration(
                  color: isApproved ? colors.primary : colors.tealAccent,
                  borderRadius: BorderRadius.circular(999.dp),
                ),
                child: Text(
                  statusLabel,
                  style: AppTypography.semiBold(context).copyWith(
                    fontSize: 12.sp,
                    height: 16 / 12,
                    letterSpacing: (-0.036).sp,
                    color: isApproved ? colors.onPrimary : colors.textPrimary,
                  ),
                ),
              ),
              Gap(8.dp),
              TapScale(
                onTap: onDrugsTap,
                child: Text(
                  l10n.prescriptionDrugsAction,
                  style: AppTypography.semiBold(context).copyWith(
                    fontSize: 12.sp,
                    height: 16 / 12,
                    letterSpacing: (-0.036).sp,
                    color: colors.tealAccent,
                    decoration: TextDecoration.underline,
                    decorationColor: colors.tealAccent,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
