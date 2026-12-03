/// Provider facility categories shown in Find Care filters and cards.
enum ProviderType { all, hospital, clinic, pharmacy }

/// Preferred search radius presets in kilometers.
enum ProviderDistanceFilter { km5, km10, km15, km20Plus }

/// Filter criteria applied on [ProvidersScreen].
class ProviderFilterState {
  const ProviderFilterState({
    this.type = ProviderType.all,
    this.country,
    this.emirate,
    this.distance,
  });

  final ProviderType type;
  final String? country;
  final String? emirate;
  final ProviderDistanceFilter? distance;

  bool get hasSheetFilters =>
      country != null || emirate != null || distance != null;

  bool get hasAnyFilter => type != ProviderType.all || hasSheetFilters;

  ProviderFilterState copyWith({
    ProviderType? type,
    String? country,
    bool clearCountry = false,
    String? emirate,
    bool clearEmirate = false,
    ProviderDistanceFilter? distance,
    bool clearDistance = false,
  }) {
    return ProviderFilterState(
      type: type ?? this.type,
      country: clearCountry ? null : (country ?? this.country),
      emirate: clearEmirate ? null : (emirate ?? this.emirate),
      distance: clearDistance ? null : (distance ?? this.distance),
    );
  }
}

/// Healthcare provider record displayed in Find Care and Provider Details.
class HealthcareProvider {
  const HealthcareProvider({
    required this.id,
    required this.name,
    required this.type,
    required this.specialty,
    required this.distanceKm,
    required this.country,
    required this.emirate,
    required this.address,
    required this.phone,
    required this.email,
    required this.weekdaysHours,
    required this.openingHours,
    required this.fridayHours,
    required this.services,
    this.acceptsInsurance = true,
  });

  final String id;
  final String name;
  final ProviderType type;
  final String specialty;
  final double distanceKm;
  final String country;
  final String emirate;
  final String address;
  final String phone;
  final String email;
  final String weekdaysHours;
  final String openingHours;
  final String fridayHours;
  final List<String> services;
  final bool acceptsInsurance;
}
