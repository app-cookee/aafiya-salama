import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_bottomsheet_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_dropdown_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/providers/models/provider_models.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Opens the Figma-matched `Filter results` modal bottom sheet and returns
/// the updated [ProviderFilterState], or `null` if dismissed.
Future<ProviderFilterState?> showProviderFilterBottomSheet({
  required BuildContext context,
  required ProviderFilterState initialFilter,
}) {
  return showCustomBottomSheet<ProviderFilterState>(
    context: context,
    padding: EdgeInsetsDirectional.fromSTEB(24.dp, 12.dp, 24.dp, 24.dp),
    child: _ProviderFilterSheetBody(initialFilter: initialFilter),
  );
}

class _ProviderFilterSheetBody extends StatefulWidget {
  const _ProviderFilterSheetBody({required this.initialFilter});

  final ProviderFilterState initialFilter;

  @override
  State<_ProviderFilterSheetBody> createState() =>
      _ProviderFilterSheetBodyState();
}

class _ProviderFilterSheetBodyState extends State<_ProviderFilterSheetBody> {
  late final ValueNotifier<ProviderFilterState> _draftFilter;

  @override
  void initState() {
    super.initState();
    _draftFilter = ValueNotifier(widget.initialFilter);
  }

  @override
  void dispose() {
    _draftFilter.dispose();
    super.dispose();
  }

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

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    final countries = [l10n.countryUae, l10n.countryKsa];
    final emirates = [
      l10n.emirateDubai,
      l10n.emirateAbuDhabi,
      l10n.emirateSharjah,
      l10n.emirateAjman,
      l10n.emirateRiyadh,
    ];

    const types = [
      ProviderType.all,
      ProviderType.hospital,
      ProviderType.clinic,
      ProviderType.pharmacy,
    ];

    return ValueListenableBuilder<ProviderFilterState>(
      valueListenable: _draftFilter,
      builder: (context, draft, _) {
        return SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Gap(4.dp),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: l10n.filterResultsTitlePrefix,
                      style: AppTypography.light(context).copyWith(
                        fontSize: 18.sp,
                        height: 26 / 18,
                        letterSpacing: (-0.054).sp,
                        color: colors.textPrimary,
                      ),
                    ),
                    TextSpan(
                      text: l10n.filterResultsTitleEmphasis,
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 18.sp,
                        height: 26 / 18,
                        letterSpacing: (-0.054).sp,
                        color: colors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              Gap(18.dp),
              Text(
                l10n.providerTypeLabel,
                style: AppTypography.medium(context).copyWith(
                  fontSize: 14.sp,
                  height: 20 / 14,
                  letterSpacing: (-0.042).sp,
                  color: colors.textSecondary,
                ),
              ),
              Gap(6.dp),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (var i = 0; i < types.length; i++) ...[
                      TapScale(
                        onTap: () =>
                            _draftFilter.value = draft.copyWith(type: types[i]),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          constraints: BoxConstraints(minHeight: 36.dp),
                          alignment: Alignment.center,
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 12.dp,
                            vertical: 8.dp,
                          ),
                          decoration: BoxDecoration(
                            color: draft.type == types[i]
                                ? colors.primary
                                : colors.cardBg,
                            borderRadius: BorderRadius.circular(999.dp),
                            border: draft.type == types[i]
                                ? null
                                : Border.all(color: colors.border, width: 1.dp),
                          ),
                          child: Text(
                            _typeLabel(context, types[i]),
                            style: AppTypography.semiBold(context).copyWith(
                              fontSize: 12.sp,
                              height: 16 / 12,
                              letterSpacing: (-0.036).sp,
                              color: draft.type == types[i]
                                  ? colors.onPrimary
                                  : colors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      if (i < types.length - 1) Gap(7.dp),
                    ],
                  ],
                ),
              ),
              Gap(14.dp),
              CustomDropdownField<String>(
                label: l10n.chooseCountryLabel,
                hintText: l10n.countryUae,
                sheetTitle: l10n.chooseCountryLabel,
                options: countries,
                selectedValue: draft.country,
                labelBuilder: (value) => value,
                onChanged: (value) =>
                    _draftFilter.value = draft.copyWith(country: value),
              ),
              Gap(14.dp),
              CustomDropdownField<String>(
                label: l10n.selectEmirateLabel,
                hintText: l10n.selectEmiratesHint,
                sheetTitle: l10n.selectEmirateLabel,
                options: emirates,
                selectedValue: draft.emirate,
                labelBuilder: (value) => value,
                onChanged: (value) =>
                    _draftFilter.value = draft.copyWith(emirate: value),
              ),
              Gap(14.dp),
              Text(
                l10n.preferredDistanceLabel,
                style: AppTypography.medium(context).copyWith(
                  fontSize: 12.sp,
                  height: 20 / 12,
                  letterSpacing: (-0.036).sp,
                  color: colors.textSecondary,
                ),
              ),
              Gap(6.dp),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(4.dp),
                decoration: BoxDecoration(
                  color: colors.paleTeal,
                  borderRadius: BorderRadius.circular(999.dp),
                ),
                child: Row(
                  children: [
                    for (final option in ProviderDistanceFilter.values)
                      Expanded(
                        child: TapScale(
                          onTap: () => _draftFilter.value = draft.copyWith(
                            distance: option,
                          ),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 160),
                            constraints: BoxConstraints(minHeight: 32.dp),
                            alignment: Alignment.center,
                            padding: EdgeInsetsDirectional.symmetric(
                              horizontal: 6.dp,
                              vertical: 6.dp,
                            ),
                            decoration: BoxDecoration(
                              color: draft.distance == option
                                  ? colors.cardBg
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(99.dp),
                            ),
                            child: Text(
                              _distanceLabel(context, option),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.semiBold(context).copyWith(
                                fontSize: 12.sp,
                                height: 20 / 12,
                                color: colors.textPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Gap(18.dp),
              PrimaryButtonWidget(
                label: l10n.applyFiltersAction,
                leadingIconAsset: AppImages.icCheck,
                minHeight: 44.dp,
                onTap: () => Navigator.of(context).pop(draft),
              ),
              Gap(8.dp),
              TapScale(
                onTap: () =>
                    Navigator.of(context).pop(const ProviderFilterState()),
                child: Padding(
                  padding: EdgeInsetsDirectional.symmetric(vertical: 8.dp),
                  child: Text(
                    l10n.clearFiltersAction,
                    textAlign: TextAlign.center,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 14.sp,
                      height: 21 / 14,
                      letterSpacing: (-0.042).sp,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
