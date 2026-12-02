import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/language_switch_pill.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Profile tab body inside [BottomNavigationScreen].
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onSignOut});

  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final localeService = getIt<LocaleService>();

    return Scaffold(
      backgroundColor: colors.canvasBg,
      body: SingleChildScrollView(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(6.h),
            Text(
              l10n.navProfile,
              style: AppTypography.semiBold(context).copyWith(
                fontSize: 22.sp,
                height: 30 / 22,
                color: colors.textPrimary,
              ),
            ),
            Gap(6.dp),
            Text(
              l10n.profileAccountSubtitle,
              style: AppTypography.regular(context).copyWith(
                fontSize: 14.sp,
                height: 20 / 14,
                color: colors.textSecondary,
              ),
            ),
            Gap(20.dp),
            AppCardContainer(
              width: double.infinity,
              padding: EdgeInsets.all(16.dp),
              borderRadius: 20.dp,
              borderColor: colors.cardBorder,
              child: Row(
                children: [
                  Container(
                    width: 44.dp,
                    height: 44.dp,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.paleTeal,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      l10n.homeSampleInitials,
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 14.sp,
                        height: 20 / 14,
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                  Gap(12.dp),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.homeSampleFullName,
                          style: AppTypography.semiBold(context).copyWith(
                            fontSize: 16.sp,
                            height: 22 / 16,
                            color: colors.textPrimary,
                          ),
                        ),
                        Gap(2.dp),
                        Text(
                          l10n.memberIdHint,
                          style: AppTypography.regular(context).copyWith(
                            fontSize: 12.sp,
                            height: 16 / 12,
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Gap(16.dp),
            AppCardContainer(
              width: double.infinity,
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 16.dp,
                vertical: 14.dp,
              ),
              borderRadius: 16.dp,
              borderColor: colors.cardBorder,
              elevation: CardElevation.none,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      l10n.languageLabel,
                      style: AppTypography.medium(context).copyWith(
                        fontSize: 14.sp,
                        height: 20 / 14,
                        color: colors.textPrimary,
                      ),
                    ),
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
            ),
            Gap(24.dp),
            PrimaryButtonWidget(label: l10n.signOutAction, onTap: onSignOut),
            Gap(110.dp + context.bottomSafeArea),
          ],
        ),
      ),
    );
  }
}
