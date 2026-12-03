import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/views/providers/models/provider_models.dart';
import 'package:flutter/material.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Hero banner card at the top of [ProviderDetailsScreen].
class ProviderHeroCard extends StatelessWidget {
  const ProviderHeroCard({super.key, required this.provider});

  final HealthcareProvider provider;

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

    return ClipRRect(
      borderRadius: BorderRadius.circular(12.dp),
      child: SizedBox(
        width: double.infinity,
        height: 185.dp,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(AppImages.providerHospitalDummy, fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.9),
                  ],
                ),
              ),
            ),
            PositionedDirectional(
              start: 16.dp,
              end: 16.dp,
              bottom: 16.dp,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    provider.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 16.sp,
                      height: 20 / 16,
                      letterSpacing: (-0.048).sp,
                      color: colors.onPrimary,
                    ),
                  ),
                  Text(
                    '${_typeLabel(context)} · ${provider.specialty}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.light(context).copyWith(
                      fontSize: 12.sp,
                      height: 18 / 12,
                      color: colors.subtleSurface,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
