# White-Label Flutter Flavors Guide

This architecture separates **Brand Flavor** (white-label identity, theme, copy, assets, app ID, optional API/Firebase overrides) from **Environment** (`staging`, `production`, `qa`).

- **Flavor:** `--flavor <brand> -t lib/main_<brand>.dart`
- **Environment:** `--dart-define=ENV=staging|production|qa` (defaults to **`staging`** so local developer runs never hit production accidentally).
- **Theme Mode:** **Light theme only** (`Brightness.light`) across all white-label flavors—do not add dark-mode palettes or theme switchers.

---

## 1. Single Source of Truth & Safe Overrides

1. **Colors come from `Theme` ONLY:** `context.brandColors` reads `Theme.of(context).extension<BrandColors>()`. Add a debug `assert` so a missing extension fails loudly in development while falling back safely in release.
2. **Non-color brand config comes from DI (`getIt<BrandConfig>()`):** Register the active `BrandConfig` in `bootstrap()` before `configureDependencies()`. **Never** use a silent default flavor like `'aafiya'` inside `BrandConfig`—throw a `StateError` if accessed before initialization.
3. **Safe Override Principle:** Every customizable color, localized string, and asset has a base default. A flavor file overrides **only** the fields that differ—unspecified fields inherit base defaults so editing one flavor never breaks another.
4. **Asset Split:**
   - Brand-invariant icons/illustrations -> `AppImages` (`assets/images/`).
   - Brand-variable logos/banners/backgrounds -> `BrandAssets` (`assets/flavors/<flavor>/`).

---

## 2. Dart Branding Layer (`lib/app/flavors/`)

### `brand_theme.dart` (Semantic Color Tokens)
```dart
import 'package:aafiya_salama/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

@immutable
class BrandColors extends ThemeExtension<BrandColors> {
  const BrandColors({
    required this.primary,
    required this.primaryAccent,
    required this.accent,
    required this.tealAccent,
    required this.onPrimary,
    required this.scaffoldBg,
    required this.canvasBg,
    required this.cardBg,
    required this.subtleSurface,
    required this.disabledSurface,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.border,
    required this.cardBorder,
    required this.paleTeal,
    required this.error,
    required this.shadowColor,
  });

  final Color primary;
  final Color primaryAccent;
  final Color accent;
  final Color tealAccent;
  final Color onPrimary;
  final Color scaffoldBg;
  final Color canvasBg;
  final Color cardBg;
  final Color subtleSurface;
  final Color disabledSurface;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color border;
  final Color cardBorder;
  final Color paleTeal;
  final Color error;
  final Color shadowColor;

  static const BrandColors base = BrandColors(
    primary: Color(0xFF033F40),
    primaryAccent: Color(0xFF05696B),
    accent: Color(0xFFF7C513),
    tealAccent: Color(0xFF5FBEBB),
    onPrimary: Color(0xFFFFFFFF),
    scaffoldBg: Color(0xFFFFFFFF),
    canvasBg: Color(0xFFF7F7F7),
    cardBg: Color(0xFFFFFFFF),
    subtleSurface: Color(0xFFF3F8F7),
    disabledSurface: Color(0xFFE8EDEE),
    textPrimary: Color(0xFF033F40),
    textSecondary: Color(0xFF466463),
    textMuted: Color(0xFF6A8583),
    border: Color(0xFFBFD8D5),
    cardBorder: Color(0xFFE9E9E9),
    paleTeal: Color(0xFFBFD8D5),
    error: AppColors.red,
    shadowColor: Color(0xFF002629),
  );

  // Implement copyWith(...) and lerp(...) for all 18 fields.
}

extension BrandColorsContext on BuildContext {
  BrandColors get brandColors {
    final ext = Theme.of(this).extension<BrandColors>();
    assert(ext != null, 'BrandColors ThemeExtension is not registered in ThemeData.');
    return ext ?? BrandColors.base;
  }
}
```

### `brand_strings.dart` (EN/AR Multilingual Brand Copy)
Generic UI text lives in `lib/l10n/app_en.arb` and `app_ar.arb`. Brand-variable text lives in `BrandStrings` with both `en` and `ar` values:

```dart
import 'package:flutter/widgets.dart';

@immutable
class LocalizedText {
  const LocalizedText({required this.en, required this.ar});

  final String en;
  final String ar;

  String resolve(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    return code == 'ar' ? ar : en;
  }
}

@immutable
class BrandStrings {
  const BrandStrings({
    this.appName = const LocalizedText(en: 'Salama', ar: 'سلامة'),
    this.welcomeTitle = const LocalizedText(en: 'Welcome', ar: 'مرحباً'),
    this.supportEmail = 'support@example.com',
  });

  final LocalizedText appName;
  final LocalizedText welcomeTitle;
  final String supportEmail;

  BrandStrings copyWith({
    LocalizedText? appName,
    LocalizedText? welcomeTitle,
    String? supportEmail,
  }) {
    return BrandStrings(
      appName: appName ?? this.appName,
      welcomeTitle: welcomeTitle ?? this.welcomeTitle,
      supportEmail: supportEmail ?? this.supportEmail,
    );
  }
}
```

### `brand_assets.dart` (Brand-Variable Assets)
```dart
import 'package:flutter/foundation.dart';

@immutable
class BrandAssets {
  const BrandAssets({
    this.logo = 'assets/flavors/salama/logo.png',
    this.splashBg = 'assets/flavors/salama/splash_bg.png',
  });

  final String logo;
  final String splashBg;

  BrandAssets copyWith({String? logo, String? splashBg}) {
    return BrandAssets(
      logo: logo ?? this.logo,
      splashBg: splashBg ?? this.splashBg,
    );
  }
}
```

### `brand_config.dart` + Per-Flavor Overrides
Include optional per-flavor `EnvConfig?` override (when a flavor points to its own backend base URL) and `FirebaseOptions?` (when a flavor uses its own Firebase project):

```dart
class BrandConfig {
  const BrandConfig({
    required this.flavorId,
    this.colors = BrandColors.base,
    this.strings = const BrandStrings(),
    this.assets = const BrandAssets(),
    this.envOverrides,
    this.firebaseOptions,
  });

  final String flavorId;
  final BrandColors colors;
  final BrandStrings strings;
  final BrandAssets assets;
  final Map<Env, EnvConfig>? envOverrides;
  final FirebaseOptions? firebaseOptions;
}
```

Register inside `bootstrap(BrandConfig config)` in `getIt`:
```dart
getIt.registerSingleton<BrandConfig>(config);
```
Any widget or service reads `getIt<BrandConfig>()` (never a mutable static global).

Example `lib/app/flavors/brands/partner_brand.dart`:
```dart
final partnerBrandConfig = BrandConfig(
  flavorId: 'partner',
  colors: BrandColors.base.copyWith(
    primary: const Color(0xFF1D4ED8),
    scaffoldBg: const Color(0xFFF1F5F9),
  ),
  strings: const BrandStrings().copyWith(
    appName: const LocalizedText(en: 'Partner Health', ar: 'شريك الصحة'),
  ),
  assets: const BrandAssets().copyWith(
    logo: 'assets/flavors/partner/logo.png',
  ),
);
```

Example `lib/main_partner.dart`:
```dart
Future<void> main() async {
  await bootstrap(partnerBrandConfig);
}
```

---

## 3. Asset Isolation in `pubspec.yaml`

Use Flutter's per-asset `flavors:` key so client A's assets are **never** bundled into client B's binary:

```yaml
flutter:
  generate: true
  uses-material-design: true
  default-flavor: salama
  assets:
    - assets/images/          # Brand-invariant assets shipped in all flavors
    - assets/fonts/
    - path: assets/flavors/salama/
      flavors:
        - salama
    - path: assets/flavors/partner/
      flavors:
        - partner
```

---

## 4. Native Android & iOS Setup

### Android (`android/app/build.gradle.kts`)
- Define `flavorDimensions += "brand"` and `productFlavors` for each flavor:
  - Distinct `applicationId`
  - `resValue("string", "app_name", "<Brand Name>")` referenced in `AndroidManifest.xml` via `android:label="@string/app_name"`
- Put flavor-specific launcher icons (`mipmap-*/ic_launcher.png`) and `google-services.json` under `android/app/src/<flavor>/`.

### iOS (`ios/Runner/`)
- Create Xcode Schemes + Build Configurations per flavor (`Debug-<flavor>`, `Release-<flavor>`, `Profile-<flavor>`).
- Per-flavor `.xcconfig` defining `PRODUCT_BUNDLE_IDENTIFIER`, `APP_DISPLAY_NAME` (`CFBundleDisplayName = $(APP_DISPLAY_NAME)` in `Info.plist`), and `ASSETCATALOG_COMPILER_APPICON_NAME`.
- Copy the matching `GoogleService-Info.plist` per flavor via an Xcode Run Script build phase.

### Run & Build Commands
```bash
flutter run --flavor salama -t lib/main_salama.dart
flutter run --flavor partner -t lib/main_partner.dart --dart-define=ENV=production
flutter build apk --flavor partner -t lib/main_partner.dart --dart-define=ENV=production
```
