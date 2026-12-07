import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/providers/models/provider_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Address card with building icon, multi-line address, and map pin indicator.
class ProviderAddressCard extends StatelessWidget {
  const ProviderAddressCard({
    super.key,
    required this.address,
    this.onLocationTap,
  });

  final String address;
  final VoidCallback? onLocationTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return AppCardContainer(
      width: double.infinity,
      borderRadius: 24.dp,
      elevation: CardElevation.low,
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 16.dp,
        vertical: 12.dp,
      ),
      child: Row(
        children: [
          Container(
            width: 40.dp,
            height: 40.dp,
            decoration: BoxDecoration(
              color: colors.paleTeal,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              AppImages.icBuilding,
              width: 24.dp,
              height: 24.dp,
              colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
            ),
          ),
          Gap(8.dp),
          Expanded(
            child: Text(
              address,
              style: AppTypography.regular(context).copyWith(
                fontSize: 13.sp,
                height: 20 / 13,
                letterSpacing: (-0.039).sp,
                color: colors.textSecondary,
              ),
              maxLines: 2,
              overflow: .ellipsis,
            ),
          ),
          Gap(8.dp),
          TapScale(
            key: const Key('provider_location_pin_button'),
            onTap: onLocationTap,
            child: Padding(
              padding: EdgeInsets.all(4.dp),
              child: SvgPicture.asset(
                AppImages.icLocationPin,
                width: 20.dp,
                height: 20.dp,
                colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Contact & opening-hours key-value card on [ProviderDetailsScreen].
class ProviderContactHoursCard extends StatelessWidget {
  const ProviderContactHoursCard({super.key, required this.provider});

  final HealthcareProvider provider;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    final rows = [
      (label: l10n.providerPhoneLabel, value: provider.phone),
      (label: l10n.providerEmailLabel, value: provider.email),
      (label: l10n.providerWeekdaysLabel, value: provider.weekdaysHours),
      (label: l10n.providerOpeningHoursLabel, value: provider.openingHours),
      (label: l10n.providerFridaysLabel, value: provider.fridayHours),
    ];

    return AppCardContainer(
      width: double.infinity,
      borderRadius: 24.dp,
      elevation: CardElevation.low,
      padding: EdgeInsetsDirectional.symmetric(horizontal: 16.dp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < rows.length; i++)
            Container(
              padding: EdgeInsetsDirectional.symmetric(vertical: 12.dp),
              decoration: BoxDecoration(
                border: i < rows.length - 1
                    ? Border(
                        bottom: BorderSide(color: colors.border, width: 1.dp),
                      )
                    : null,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      rows[i].label,
                      style: AppTypography.medium(context).copyWith(
                        fontSize: 14.sp,
                        height: 20 / 14,
                        letterSpacing: (-0.042).sp,
                        color: colors.textSecondary,
                      ),
                    ),
                  ),
                  Gap(12.dp),
                  Expanded(
                    flex: 3,
                    child: Text(
                      rows[i].value,
                      textAlign: TextAlign.end,
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 14.sp,
                        height: 20 / 14,
                        letterSpacing: (-0.042).sp,
                        color: colors.textPrimary,
                      ),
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

/// Services pill-chip card on [ProviderDetailsScreen].
class ProviderServicesCard extends StatelessWidget {
  const ProviderServicesCard({super.key, required this.services});

  final List<String> services;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return AppCardContainer(
      width: double.infinity,
      borderRadius: 24.dp,
      elevation: CardElevation.low,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.all(16.dp),
            child: Text(
              l10n.providerServicesTitle,
              style: AppTypography.medium(context).copyWith(
                fontSize: 16.sp,
                height: 24 / 16,
                letterSpacing: (-0.048).sp,
                color: colors.textPrimary,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.dp, 0, 16.dp, 16.dp),
            child: Wrap(
              spacing: 6.dp,
              runSpacing: 6.dp,
              children: [
                for (final service in services)
                  Container(
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: 12.dp,
                      vertical: 7.dp,
                    ),
                    decoration: BoxDecoration(
                      color: colors.cardBg,
                      borderRadius: BorderRadius.circular(999.dp),
                      border: Border.all(color: colors.border, width: 1.dp),
                    ),
                    child: Text(
                      service,
                      style: AppTypography.medium(context).copyWith(
                        fontSize: 14.sp,
                        height: 20 / 14,
                        letterSpacing: (-0.042).sp,
                        color: colors.textPrimary,
                      ),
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

/// Acceptance badge card (flavor-configured care accepted title) on [ProviderDetailsScreen].
class ProviderAcceptanceCard extends StatelessWidget {
  const ProviderAcceptanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final brandStrings = getIt<BrandConfig>().strings;

    return AppCardContainer(
      width: double.infinity,
      borderRadius: 24.dp,
      elevation: CardElevation.low,
      padding: EdgeInsets.all(16.dp),
      child: Row(
        children: [
          Container(
            width: 48.dp,
            height: 48.dp,
            decoration: BoxDecoration(
              color: colors.tealAccent,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              AppImages.icShieldTick,
              width: 24.dp,
              height: 24.dp,
              colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
            ),
          ),
          Gap(12.dp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  brandStrings.careAcceptedTitle.resolve(context),
                  style: AppTypography.semiBold(context).copyWith(
                    fontSize: 16.sp,
                    height: 24 / 16,
                    letterSpacing: (-0.048).sp,
                    color: colors.textPrimary,
                  ),
                ),
                Text(
                  l10n.careAcceptedSubtitle,
                  style: AppTypography.regular(context).copyWith(
                    fontSize: 13.sp,
                    height: 20 / 13,
                    letterSpacing: (-0.039).sp,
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
