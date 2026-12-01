import 'package:flutter/foundation.dart';

@immutable
class BrandAssets {
  const BrandAssets({
    this.splashLogo = 'assets/flavors/salama/splash_logo.png',
  });

  final String splashLogo;

  BrandAssets copyWith({String? splashLogo}) {
    return BrandAssets(splashLogo: splashLogo ?? this.splashLogo);
  }
}
