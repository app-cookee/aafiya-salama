import 'package:aafiya_salama/app/flavors/brand_assets.dart';
import 'package:aafiya_salama/app/flavors/brand_strings.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/services/api_services/environment/env_config.dart';
import 'package:flutter/foundation.dart';

@immutable
class BrandConfig {
  const BrandConfig({
    required this.flavorId,
    this.colors = BrandColors.base,
    this.strings = const BrandStrings(),
    this.assets = const BrandAssets(),
    this.envOverrides,
  });

  final String flavorId;
  final BrandColors colors;
  final BrandStrings strings;
  final BrandAssets assets;
  final Map<Env, EnvConfig>? envOverrides;
}
