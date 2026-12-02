import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Four-tile quick-action row beneath the membership card on [HomeScreen].
class HomeQuickActions extends StatelessWidget {
  const HomeQuickActions({
    super.key,
    required this.onFindCareTap,
    required this.onSubmitClaimTap,
    required this.onYourPolicyTap,
    required this.onTalkToDoctorTap,
  });

  final VoidCallback onFindCareTap;
  final VoidCallback onSubmitClaimTap;
  final VoidCallback onYourPolicyTap;
  final VoidCallback onTalkToDoctorTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.brandColors;

    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 24.dp,
        vertical: 16.dp,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _QuickActionItem(
              iconAsset: AppImages.icFindCare,
              label: l10n.quickActionFindCare,
              backgroundColor: colors.tealAccent,
              onTap: onFindCareTap,
            ),
          ),
          Expanded(
            child: _QuickActionItem(
              iconAsset: AppImages.icSubmitClaim,
              label: l10n.quickActionSubmitClaim,
              backgroundColor: colors.cardBg,
              onTap: onSubmitClaimTap,
            ),
          ),
          Expanded(
            child: _QuickActionItem(
              iconAsset: AppImages.icYourPolicy,
              label: l10n.quickActionYourPolicy,
              backgroundColor: colors.cardBg,
              onTap: onYourPolicyTap,
            ),
          ),
          Expanded(
            child: _QuickActionItem(
              iconAsset: AppImages.icTalkDoctor,
              label: l10n.quickActionTalkToDoctor,
              backgroundColor: colors.cardBg,
              onTap: onTalkToDoctorTap,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionItem extends StatelessWidget {
  const _QuickActionItem({
    required this.iconAsset,
    required this.label,
    required this.backgroundColor,
    required this.onTap,
  });

  final String iconAsset;
  final String label;
  final Color backgroundColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return TapScale(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56.dp,
            height: 56.dp,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(12.dp),
              boxShadow: [
                BoxShadow(
                  color: colors.shadowColor.withValues(alpha: 0.08),
                  offset: Offset(0, 2.dp),
                  blurRadius: 4.dp,
                ),
              ],
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(iconAsset, width: 32.dp, height: 32.dp),
          ),
          Gap(8.dp),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.medium(context).copyWith(
              fontSize: 13.sp,
              height: 16 / 13,
              letterSpacing: (-0.039).sp,
              color: colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
