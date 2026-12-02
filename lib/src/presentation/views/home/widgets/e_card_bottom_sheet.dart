import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_bottomsheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Modal bottom sheet showing the member's digital E-Card details.
class ECardBottomSheet extends StatelessWidget {
  const ECardBottomSheet({
    super.key,
    required this.memberName,
    required this.memberId,
    required this.validToDate,
    required this.tierLabel,
  });

  final String memberName;
  final String memberId;
  final String validToDate;
  final String tierLabel;

  static Future<void> show(
    BuildContext context, {
    required String memberName,
    required String memberId,
    required String validToDate,
    required String tierLabel,
  }) {
    return showCustomBottomSheet<void>(
      context: context,
      child: ECardBottomSheet(
        memberName: memberName,
        memberId: memberId,
        validToDate: validToDate,
        tierLabel: tierLabel,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final brandConfig = getIt<BrandConfig>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          brandConfig.assets.brandLogo,
          width: 112.dp,
          height: 40.dp,
          fit: BoxFit.contain,
        ),
        Gap(12.dp),
        Text(
          l10n.eCardSheetTitle,
          textAlign: TextAlign.center,
          style: AppTypography.semiBold(context).copyWith(
            fontSize: 18.sp,
            height: 24 / 18,
            color: colors.textPrimary,
          ),
        ),
        Gap(6.dp),
        Text(
          l10n.eCardSheetSubtitle,
          textAlign: TextAlign.center,
          style: AppTypography.regular(context).copyWith(
            fontSize: 13.sp,
            height: 18 / 13,
            color: colors.textSecondary,
          ),
        ),
        Gap(20.dp),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(20.dp),
          decoration: BoxDecoration(
            color: colors.subtleSurface,
            borderRadius: BorderRadius.circular(20.dp),
            border: Border.all(color: colors.border, width: 1.dp),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16.dp),
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(16.dp),
                ),
                child: SvgPicture.asset(
                  AppImages.icQrCode,
                  width: 96.dp,
                  height: 96.dp,
                ),
              ),
              Gap(16.dp),
              Text(
                memberName,
                style: AppTypography.semiBold(context).copyWith(
                  fontSize: 16.sp,
                  height: 24 / 16,
                  color: colors.textPrimary,
                ),
              ),
              Gap(4.dp),
              Text(
                '$memberId · $tierLabel',
                style: AppTypography.medium(context).copyWith(
                  fontSize: 13.sp,
                  height: 18 / 13,
                  color: colors.textSecondary,
                ),
              ),
              Gap(4.dp),
              Text(
                l10n.validToPrefix(validToDate),
                style: AppTypography.regular(context).copyWith(
                  fontSize: 12.sp,
                  height: 16 / 12,
                  color: colors.textMuted,
                ),
              ),
            ],
          ),
        ),
        Gap(8.dp),
      ],
    );
  }
}
