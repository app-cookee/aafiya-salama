import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Providers tab body inside [BottomNavigationScreen].
class ProvidersScreen extends StatelessWidget {
  const ProvidersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: colors.canvasBg,
      body: SingleChildScrollView(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(6.h),
            Text(
              l10n.navProviders,
              style: AppTypography.semiBold(context).copyWith(
                fontSize: 22.sp,
                height: 30 / 22,
                color: colors.textPrimary,
              ),
            ),
            Gap(6.dp),
            Text(
              l10n.providersDirectorySubtitle,
              style: AppTypography.regular(context).copyWith(
                fontSize: 14.sp,
                height: 20 / 14,
                color: colors.textSecondary,
              ),
            ),
            Gap(110.dp + context.bottomSafeArea),
          ],
        ),
      ),
    );
  }
}
