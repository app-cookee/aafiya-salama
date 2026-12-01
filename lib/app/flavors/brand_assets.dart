import 'package:flutter/foundation.dart';

@immutable
class BrandAssets {
  const BrandAssets({
    this.splashLogo = 'assets/flavors/salama/splash_logo.png',
    this.brandLogo = 'assets/flavors/salama/brand_logo.png',
    this.loginHero = 'assets/flavors/salama/login_hero.png',
  });

  final String splashLogo;
  final String brandLogo;
  final String loginHero;

  BrandAssets copyWith({
    String? splashLogo,
    String? brandLogo,
    String? loginHero,
  }) {
    return BrandAssets(
      splashLogo: splashLogo ?? this.splashLogo,
      brandLogo: brandLogo ?? this.brandLogo,
      loginHero: loginHero ?? this.loginHero,
    );
  }
}
