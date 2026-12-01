import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/language_switch_pill.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Main scrollable body for the active tab on [HomeScreen].
class HomeDashboardBody extends StatelessWidget {
  const HomeDashboardBody({
    super.key,
    required this.activeTabLabel,
    required this.onSignOut,
  });

  final String activeTabLabel;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final brandConfig = getIt<BrandConfig>();
    final localeService = getIt<LocaleService>();
    final colors = context.brandColors;
    final l10n = context.l10n;

    return SingleChildScrollView(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(6.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                brandConfig.assets.brandLogo,
                width: 120.dp,
                height: 44.dp,
                fit: BoxFit.contain,
              ),
              ValueListenableBuilder<Locale>(
                valueListenable: localeService.localeNotifier,
                builder: (context, locale, _) {
                  return LanguageSwitchPill(
                    currentLocale: locale,
                    onLocaleSelected: localeService.setLocale,
                  );
                },
              ),
            ],
          ),
          Gap(24.dp),
          Text(
            '${l10n.homeWelcomeTitle} • $activeTabLabel',
            style: AppTypography.semiBold(context).copyWith(
              fontSize: 22.sp,
              height: 30 / 22,
              color: colors.textPrimary,
            ),
          ),
          Gap(6.dp),
          Text(
            l10n.homeDashboardSubtitle,
            style: AppTypography.regular(context).copyWith(
              fontSize: 14.sp,
              height: 20 / 14,
              color: colors.textSecondary,
            ),
          ),
          Gap(20.dp),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20.dp),
            decoration: BoxDecoration(
              color: colors.cardBg,
              borderRadius: BorderRadius.circular(23.dp),
              border: Border.all(color: colors.border, width: 1.dp),
              boxShadow: [
                BoxShadow(
                  color: colors.shadowColor.withValues(alpha: 0.08),
                  offset: Offset(0, 2.dp),
                  blurRadius: 8.dp,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homePlaceholderCardTitle,
                  style: AppTypography.semiBold(context).copyWith(
                    fontSize: 16.sp,
                    height: 24 / 16,
                    color: colors.textPrimary,
                  ),
                ),
                Gap(8.dp),
                Text(
                  l10n.homePlaceholderCardBody,
                  style: AppTypography.regular(context).copyWith(
                    fontSize: 13.sp,
                    height: 20 / 13,
                    color: colors.textSecondary,
                  ),
                ),
                Gap(20.dp),
                PrimaryButtonWidget(
                  label: l10n.signOutAction,
                  onTap: onSignOut,
                ),
              ],
            ),
          ),
          Gap(96.dp + context.bottomSafeArea),
        ],
      ),
    );
  }
}
