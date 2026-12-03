import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_text_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/providers/models/provider_models.dart';
import 'package:aafiya_salama/src/presentation/views/providers/widgets/provider_filter_bottom_sheet.dart';
import 'package:aafiya_salama/src/presentation/views/providers/widgets/provider_filter_chips.dart';
import 'package:aafiya_salama/src/presentation/views/providers/widgets/provider_list_card.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Find Care (Providers) tab body inside [BottomNavigationScreen].
class ProvidersScreen extends StatefulWidget {
  const ProvidersScreen({super.key});

  @override
  State<ProvidersScreen> createState() => _ProvidersScreenState();
}

class _ProvidersScreenState extends State<ProvidersScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ValueNotifier<String> _searchQuery = ValueNotifier('');
  final ValueNotifier<ProviderFilterState> _filterState = ValueNotifier(
    const ProviderFilterState(),
  );

  @override
  void dispose() {
    _searchController.dispose();
    _searchQuery.dispose();
    _filterState.dispose();
    super.dispose();
  }

  List<HealthcareProvider> _buildSampleProviders(BuildContext context) {
    final l10n = context.l10n;
    return [
      HealthcareProvider(
        id: 'prov-1',
        name: 'Crescent Hospital',
        type: ProviderType.hospital,
        specialty: 'General medicine',
        distanceKm: 3.3,
        country: l10n.countryUae,
        emirate: l10n.emirateDubai,
        address: 'Building 2458, King Fahd Road, Al Olaya District, Riyadh 12214, Kingdom of Saudi Arabia.',
        phone: '+971 4 000 0000',
        email: 'info@alnoor.ae',
        weekdaysHours: '24 hours',
        openingHours: '24 hours',
        fridayHours: '7am to 12pm',
        services: const [
          'Emergency',
          'General Medicine',
          'Cardiology',
          'Dental & Orthodontics',
        ],
      ),
      HealthcareProvider(
        id: 'prov-2',
        name: 'Central hospital',
        type: ProviderType.hospital,
        specialty: 'General medicine',
        distanceKm: 4.5,
        country: l10n.countryUae,
        emirate: l10n.emirateDubai,
        address: 'Building 2458, King Fahd Road, Al Olaya District, Riyadh 12214, Kingdom of Saudi Arabia.',
        phone: '+971 4 000 0000',
        email: 'info@alnoor.ae',
        weekdaysHours: '24 hours',
        openingHours: '24 hours',
        fridayHours: '7am to 12pm',
        services: const [
          'Emergency',
          'General Medicine',
          'Cardiology',
          'Dental & Orthodontics',
        ],
      ),
      HealthcareProvider(
        id: 'prov-3',
        name: 'Al Noor Family Clinic',
        type: ProviderType.clinic,
        specialty: 'Family medicine',
        distanceKm: 2.1,
        country: l10n.countryUae,
        emirate: l10n.emirateAbuDhabi,
        address: 'Corniche Road, Al Bateen, Abu Dhabi, United Arab Emirates.',
        phone: '+971 2 555 0140',
        email: 'care@alnoorclinic.ae',
        weekdaysHours: '8am to 10pm',
        openingHours: '8am to 10pm',
        fridayHours: '2pm to 9pm',
        services: const [
          'Family Medicine',
          'Pediatrics',
          'Dermatology',
          'Laboratory',
        ],
      ),
      HealthcareProvider(
        id: 'prov-4',
        name: 'Al Majaz Care Pharmacy',
        type: ProviderType.pharmacy,
        specialty: '24/7 Pharmacy',
        distanceKm: 1.4,
        country: l10n.countryUae,
        emirate: l10n.emirateSharjah,
        address: 'Al Majaz Waterfront, Sharjah, United Arab Emirates.',
        phone: '+971 6 555 0199',
        email: 'pharmacy@almajazcare.ae',
        weekdaysHours: '24 hours',
        openingHours: '24 hours',
        fridayHours: '24 hours',
        services: const ['Prescriptions', 'Vaccinations', 'Chronic Care'],
      ),
    ];
  }

  List<HealthcareProvider> _filterProviders(
    List<HealthcareProvider> providers,
    String query,
    ProviderFilterState filter,
  ) {
    final normalizedQuery = query.trim().toLowerCase();
    return providers.where((provider) {
      if (filter.type != ProviderType.all && provider.type != filter.type) {
        return false;
      }
      if (filter.country != null && provider.country != filter.country) {
        return false;
      }
      if (filter.emirate != null && provider.emirate != filter.emirate) {
        return false;
      }
      if (filter.distance != null) {
        final maxKm = switch (filter.distance!) {
          ProviderDistanceFilter.km5 => 5.0,
          ProviderDistanceFilter.km10 => 10.0,
          ProviderDistanceFilter.km15 => 15.0,
          ProviderDistanceFilter.km20Plus => double.infinity,
        };
        if (provider.distanceKm > maxKm) {
          return false;
        }
      }
      if (normalizedQuery.isNotEmpty) {
        final haystack =
            '${provider.name} ${provider.address} ${provider.specialty}'
                .toLowerCase();
        if (!haystack.contains(normalizedQuery)) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  Future<void> _openFilterSheet(BuildContext context) async {
    final updated = await showProviderFilterBottomSheet(
      context: context,
      initialFilter: _filterState.value,
    );
    if (updated != null) {
      _filterState.value = updated;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final allProviders = _buildSampleProviders(context);

    return Scaffold(
      backgroundColor: colors.canvasBg,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Gap(6.h),
            CustomPageHeader(
              showBackButton: false,
              titlePrefix: l10n.findCareTitlePrefix,
              titleEmphasis: l10n.findCareTitleEmphasis,
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                2.dp,
                24.dp,
                21.dp,
              ),
              trailing: TapScale(
                key: const Key('providers_filter_button'),
                onTap: () => _openFilterSheet(context),
                child: Container(
                  width: 42.dp,
                  height: 42.dp,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.cardBg,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: colors.shadowColor.withValues(alpha: 0.12),
                        offset: Offset(0, 10.5.dp),
                        blurRadius: 31.5.dp,
                      ),
                    ],
                  ),
                  child: SvgPicture.asset(
                    AppImages.icFilterLines,
                    width: 21.dp,
                    height: 21.dp,
                    colorFilter: ColorFilter.mode(
                      colors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
              child: CustomTextField(
                controller: _searchController,
                hintText: l10n.searchProvidersHint,
                minHeight: 48.dp,
                borderRadius: 99.dp,
                showShadow: true,
                onChanged: (value) => _searchQuery.value = value,
                prefixWidget: SvgPicture.asset(
                  AppImages.icSearch,
                  width: 24.dp,
                  height: 24.dp,
                  colorFilter: ColorFilter.mode(
                    colors.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            Gap(16.dp),
            ValueListenableBuilder<ProviderFilterState>(
              valueListenable: _filterState,
              builder: (context, filter, _) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (filter.hasAnyFilter) ...[
                      ProviderFilterChips(
                        filterState: filter,
                        onTypeChanged: (type) =>
                            _filterState.value = filter.copyWith(type: type),
                        onClearCountry: () => _filterState.value = filter
                            .copyWith(clearCountry: true),
                        onClearEmirate: () => _filterState.value = filter
                            .copyWith(clearEmirate: true),
                        onClearDistance: () => _filterState.value = filter
                            .copyWith(clearDistance: true),
                      ),
                      Gap(16.dp),
                    ],
                    ValueListenableBuilder<String>(
                      valueListenable: _searchQuery,
                      builder: (context, query, _) {
                        final visibleProviders = _filterProviders(
                          allProviders,
                          query,
                          filter,
                        );

                        return Padding(
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 24.dp,
                          ),
                          child: visibleProviders.isEmpty
                              ? Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 32.dp,
                                  ),
                                  child: Text(
                                    l10n.providersEmptyMessage,
                                    textAlign: TextAlign.center,
                                    style: AppTypography.regular(context)
                                        .copyWith(
                                          fontSize: 14.sp,
                                          height: 20 / 14,
                                          color: colors.textSecondary,
                                        ),
                                  ),
                                )
                              : Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    for (
                                      var i = 0;
                                      i < visibleProviders.length;
                                      i++
                                    ) ...[
                                      ProviderListCard(
                                        provider: visibleProviders[i],
                                        onTap: () => context.router.push(
                                          ProviderDetailsRoute(
                                            provider: visibleProviders[i],
                                          ),
                                        ),
                                      ),
                                      if (i < visibleProviders.length - 1)
                                        Gap(12.dp),
                                    ],
                                  ],
                                ),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
            Gap(110.dp + context.bottomSafeArea),
          ],
        ),
      ),
    );
  }
}
