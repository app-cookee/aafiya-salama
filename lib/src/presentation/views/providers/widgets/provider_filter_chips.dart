import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/providers/models/provider_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Filter chip strip below the Find Care search bar:
/// shows active removable filter tags when any filter is applied.
class ProviderFilterChips extends StatelessWidget {
  const ProviderFilterChips({
    super.key,
    required this.filterState,
    required this.onTypeChanged,
    required this.onClearCountry,
    required this.onClearEmirate,
    required this.onClearDistance,
  });

  final ProviderFilterState filterState;
  final ValueChanged<ProviderType> onTypeChanged;
  final VoidCallback onClearCountry;
  final VoidCallback onClearEmirate;
  final VoidCallback onClearDistance;

  String _typeLabel(BuildContext context, ProviderType type) {
    final l10n = context.l10n;
    return switch (type) {
      ProviderType.all => l10n.providerTypeAll,
      ProviderType.hospital => l10n.providerTypeHospital,
      ProviderType.clinic => l10n.providerTypeClinic,
      ProviderType.pharmacy => l10n.providerTypePharmacy,
    };
  }

  String _distanceLabel(BuildContext context, ProviderDistanceFilter distance) {
    final l10n = context.l10n;
    return switch (distance) {
      ProviderDistanceFilter.km5 => l10n.distance5Km,
      ProviderDistanceFilter.km10 => l10n.distance10Km,
      ProviderDistanceFilter.km15 => l10n.distance15Km,
      ProviderDistanceFilter.km20Plus => l10n.distance20PlusKm,
    };
  }

  String _shortCountryLabel(BuildContext context, String country) {
    final l10n = context.l10n;
    if (country == l10n.countryUae) return l10n.countryUaeShort;
    if (country == l10n.countryKsa) return l10n.countryKsaShort;
    return country;
  }

  @override
  Widget build(BuildContext context) {
    if (!filterState.hasAnyFilter) {
      return const SizedBox.shrink();
    }

    final activeTags = <({String label, VoidCallback onRemove})>[
      if (filterState.country != null)
        (
          label: _shortCountryLabel(context, filterState.country!),
          onRemove: onClearCountry,
        ),
      if (filterState.emirate != null)
        (label: filterState.emirate!, onRemove: onClearEmirate),
      if (filterState.type != ProviderType.all)
        (
          label: _typeLabel(context, filterState.type),
          onRemove: () => onTypeChanged(ProviderType.all),
        ),
      if (filterState.distance != null)
        (
          label: _distanceLabel(context, filterState.distance!),
          onRemove: onClearDistance,
        ),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
      child: Row(
        children: [
          for (var i = 0; i < activeTags.length; i++) ...[
            _RemovableFilterChip(
              label: activeTags[i].label,
              onRemove: activeTags[i].onRemove,
            ),
            if (i < activeTags.length - 1) Gap(7.dp),
          ],
        ],
      ),
    );
  }
}

class _RemovableFilterChip extends StatelessWidget {
  const _RemovableFilterChip({required this.label, required this.onRemove});

  final String label;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return TapScale(
      onTap: onRemove,
      child: Container(
        constraints: BoxConstraints(minHeight: 26.dp),
        padding: EdgeInsetsDirectional.fromSTEB(12.dp, 4.dp, 8.dp, 4.dp),
        decoration: BoxDecoration(
          color: colors.cardBg,
          borderRadius: BorderRadius.circular(160.dp),
          border: Border.all(color: colors.border, width: 1.dp),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: AppTypography.semiBold(context).copyWith(
                fontSize: 12.sp,
                height: 16 / 12,
                letterSpacing: (-0.036).sp,
                color: colors.textPrimary,
              ),
            ),
            Gap(5.dp),
            SvgPicture.asset(
              AppImages.icCloseChip,
              width: 12.dp,
              height: 12.dp,
            ),
          ],
        ),
      ),
    );
  }
}
