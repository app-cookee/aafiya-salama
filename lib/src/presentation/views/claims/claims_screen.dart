import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/claim_status_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Claims tab body inside [BottomNavigationScreen].
class ClaimsScreen extends StatelessWidget {
  const ClaimsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    final claims = [
      ClaimSummaryItem(
        title: l10n.claimDentalCheckup,
        claimId: 'CLM-10482',
        amount: 'AED 500',
        receivedDate: '12 Oct 2026',
      ),
      ClaimSummaryItem(
        title: l10n.claimMedicalConsultation,
        claimId: 'CLM-10482',
        amount: 'AED 500',
        receivedDate: '12 Oct 2026',
      ),
    ];

    return Scaffold(
      backgroundColor: colors.canvasBg,
      body: SingleChildScrollView(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Gap(6.h),
            Text(
              l10n.navClaims,
              style: AppTypography.semiBold(context).copyWith(
                fontSize: 22.sp,
                height: 30 / 22,
                color: colors.textPrimary,
              ),
            ),
            Gap(6.dp),
            Text(
              l10n.claimsOverviewSubtitle,
              style: AppTypography.regular(context).copyWith(
                fontSize: 14.sp,
                height: 20 / 14,
                color: colors.textSecondary,
              ),
            ),
            Gap(20.dp),
            ...claims.map(
              (item) => Padding(
                padding: EdgeInsets.only(bottom: 16.dp),
                child: ClaimStatusCard(
                  item: item,
                  onTap: () => CustomToast.show(
                    context,
                    message: l10n.comingSoonMessage(item.title),
                  ),
                ),
              ),
            ),
            Gap(96.dp + context.bottomSafeArea),
          ],
        ),
      ),
    );
  }
}
