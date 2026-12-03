import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/views/providers/models/provider_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Provider summary card shown in the Find Care list.
class ProviderListCard extends StatelessWidget {
  const ProviderListCard({
    super.key,
    required this.provider,
    required this.onTap,
  });

  final HealthcareProvider provider;
  final VoidCallback onTap;

  String _typeLabel(BuildContext context) {
    final l10n = context.l10n;
    return switch (provider.type) {
      ProviderType.all => l10n.providerTypeAll,
      ProviderType.hospital => l10n.providerTypeHospital,
      ProviderType.clinic => l10n.providerTypeClinic,
      ProviderType.pharmacy => l10n.providerTypePharmacy,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final formattedDistance =
        provider.distanceKm == provider.distanceKm.roundToDouble()
        ? provider.distanceKm.toInt().toString()
        : provider.distanceKm.toStringAsFixed(1);

    return AppCardContainer(
      width: double.infinity,
      borderRadius: 24.dp,
      elevation: CardElevation.low,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 16.dp,
              vertical: 12.dp,
            ),
            child: Row(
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
                    AppImages.icBriefcaseMedical,
                    width: 19.dp,
                    height: 19.dp,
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
                        provider.name,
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
                        '${_typeLabel(context)} · ${l10n.distanceKm(formattedDistance)}',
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
          Container(
            color: colors.subtleSurface,
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 16.dp,
              vertical: 12.dp,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    provider.address,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.medium(context).copyWith(
                      fontSize: 12.sp,
                      height: 20 / 12,
                      letterSpacing: (-0.036).sp,
                      color: colors.textSecondary,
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
