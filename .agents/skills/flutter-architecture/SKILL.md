---
name: flutter-architecture
description: >-
  Standard Flutter architecture, white-label flavor setup, English/Arabic RTL
  localization, ValueNotifier state discipline, and pixel-perfect Figma CSS
  responsive UI rules for this codebase. Use whenever creating or editing
  Flutter screens, widgets, blocs, repositories, themes, flavors, or
  translating Figma designs into Flutter.
---

# Flutter Architecture & Implementation Skill

**Target Platform & Toolchain:** Portrait mobile phones only (Android & iOS),
Flutter `>= 3.27` (verified on Flutter `3.47.3` / Dart `3.13.3`).

## Task Routing Table

Read the matching reference file **before** writing code in that area:

| Task | Reference File |
| :--- | :--- |
| Setting up or changing white-label flavors, colors, logos, or brand copy | [white-label-flavors.md](./references/white-label-flavors.md) |
| Translating Figma designs/CSS, building reusable widgets, spacing, or RTL layouts | [figma-css-responsive.md](./references/figma-css-responsive.md) |
| Scaffolding blocs, repositories, `Status`, `ValueNotifier` screens, `bootstrap`, or error handling | [layer-templates.md](./references/layer-templates.md) |

---

## 1. Project Folder Structure

Always use the **single-module** layout under `lib/app/`, `lib/l10n/`, and `lib/src/`:

```text
lib/
├── main_<flavor>.dart               # Thin flavor entrypoint calling bootstrap(brandConfig)
├── app/
│   ├── app.dart                     # MyApp (TheResponsiveBuilder, MultiBlocProvider, locale ValueNotifier)
│   ├── bootstrap.dart               # Portrait lock, error hooks, BlocObserver, Env, DI, LocalStorage
│   ├── constants/
│   │   ├── api_endpoints.dart
│   │   ├── app_sizes.dart           # context.bottomSafeArea (MediaQuery.viewPaddingOf(context).bottom)
│   │   ├── storage_constants.dart
│   │   └── status/status.dart       # Freezed sealed Status union
│   ├── flavors/
│   │   ├── brand_config.dart        # DI-registered brand contract (no silent defaults)
│   │   ├── brand_theme.dart         # ThemeExtension<BrandColors> + BrandColors.base
│   │   ├── brand_strings.dart       # EN/AR overridable brand copy
│   │   ├── brand_assets.dart        # Brand-variable logos/images
│   │   └── brands/                  # Per-flavor files (override only what differs)
│   ├── locator/locator.dart         # GetIt + @InjectableInit()
│   ├── providers/providers.dart     # kBlocProviders
│   ├── router/app_router.dart       # @AutoRouterConfig(replaceInRouteName: 'View|Page|Screen,Route')
│   ├── services/
│   │   ├── api_services/            # Dio Api (profile/general), EnvConfiguration, DioExceptions, interceptors
│   │   └── local_storage_service.dart
│   └── theme/
│       ├── app_colors.dart          # Brand-invariant palette constants
│       ├── app_themes.dart          # ThemeData wired to BrandColors + locale font
│       └── app_typography.dart      # Base TextStyles (EN & AR font families)
├── l10n/
│   ├── app_en.arb                   # Generic English UI strings
│   └── app_ar.arb                   # Generic Arabic UI strings
└── src/
    ├── application/                 # <feature>_bloc/{bloc,event,state}.dart (@injectable + freezed)
    ├── domain/
    │   ├── models/                  # Freezed / json_serializable models & params
    │   └── repositories/            # Abstract <feature>_repository.dart interfaces
    ├── infrastructure/
    │   ├── repositories/            # i_<feature>_repository.dart -> <Feature>RepositoryImpl
    │   └── services/
    └── presentation/
        ├── core/
        │   ├── constants/app_images.dart  # Brand-invariant assets only
        │   ├── extensions/l10n_ext.dart   # context.l10n helper
        │   └── widgets/
        └── views/
            └── <feature>/
                ├── <feature>_screen.dart
                └── widgets/
```

---

## 2. Hard Rules (With Rationale)

1. **NEVER call `setState()`, `StatefulBuilder`, or `StateSetter`.**
   *Why:* Scopes rebuilds strictly to `ValueListenableBuilder` / `ListenableBuilder` and avoids whole-widget tree rebuild bugs (including locale switching in `MyApp`).
   - Allow `StatefulWidget` **only** for `initState` / `dispose` of `ValueNotifier`s, controllers, `FocusNode`s, `Timer`s, and `StreamSubscription`s. Otherwise use `StatelessWidget`.
   - Never mutate a `List`/`Map` in place inside `ValueNotifier`; always assign a new collection/value.
2. **NEVER annotate a `BlocProvider(create:)` bloc with `@LazySingleton()`.**
   *Why:* `BlocProvider` closes its bloc on dispose; a singleton would later hand out a closed bloc. Always use `@injectable` for blocs in `kBlocProviders`.
3. **NEVER hardcode brand colors (`Color(0x...)`) or brand logos/names in `lib/src/presentation/`.**
   *Why:* Breaks white-labeling across flavors. Use `context.brandColors` for colors, `getIt<BrandConfig>().assets` for brand-variable images, `AppImages` for brand-invariant assets, `getIt<BrandConfig>().strings` for brand-variable EN/AR text, and `context.l10n` (`app_en.arb`/`app_ar.arb`) for generic UI copy (never pass `AppLocalizations` via route args).
4. **ALWAYS bundle flavor assets with `flavors:` in `pubspec.yaml`.**
   *Why:* Prevents leaking one white-label client's logos/images into another client's APK/IPA.
5. **ALWAYS follow padding-first sizing & exact `the_responsive_builder` units (see [figma-css-responsive.md](./references/figma-css-responsive.md)).**
   *Why:* Intrinsic content + `.dp` padding prevents overflow across narrow (`320px`) and tall phones while preserving Figma fidelity.
6. **ALWAYS support English (LTR) + Arabic (RTL) without layout breaks.**
   *Why:* Asymmetric `EdgeInsets` / `Alignment` breaks when flipped to Arabic; use `*Directional` variants, set `matchTextDirection: true` on directional `SvgPicture.asset` / `Image.asset` widgets (never wrap them in `Transform.flip` + `Directionality.of(context)`), and keep all text localizable.
7. **ALWAYS reuse or extract shared widgets into `lib/src/presentation/core/widgets/` and split screen sections into `views/<feature>/widgets/`.**
   *Why:* Prevents duplicated UI markup and keeps screens readable and maintainable without oversplitting. Check `core/widgets/` before building any button, field, app bar, dropdown, sheet, toast, or state view. Keep each screen file focused on state wiring, lifecycle, and composition, and extract cohesive UI sections (header, form body, footer, sheet, card) into that screen's own `widgets/` folder (`views/<screen>/widgets/`)—never oversplit into trivial one-line wrappers. Every reusable widget must read defaults from `context.brandColors`, stay padding-first and RTL-safe, accept optional overrides (`padding`, `backgroundColor`, `textColor`, etc.), and never call `setState()`.
8. **ALWAYS target Light Theme only (`Brightness.light`).**
   *Why:* Confirmed product constraint—do not add dark-mode palettes or theme-switching boilerplate.
9. **ALWAYS use edge-to-edge layout (`Gap(6.h)` top spacing, `SafeArea(top: false)`, and `context.bottomSafeArea` bottom inset).**
   *Why:* `bootstrap.dart` enables `SystemUiMode.edgeToEdge` with transparent status & navigation bars (`AnnotatedRegion<SystemUiOverlayStyle>` in `MyApp`). Do **not** wrap standard screen tops with `SafeArea(top: true)`; start screen content with `Gap(6.h)` for consistent status bar clearance, and pad bottom scroll views / sheets / custom bottom nav bars using `context.bottomSafeArea` (`MediaQuery.viewPaddingOf(context).bottom`) or `SafeArea(top: false)` so content clears the device navigation bar.
10. **ALWAYS use `#8E2432` (`AppColors.red` / `context.brandColors.error`) for any red, and display `CustomToast` from the top.**
   *Why:* Keeps error, required-field, and destructive accents consistent across the app (`#8E2432` only—never `Colors.red` or other red hexes) and ensures validation/feedback toasts drop down cleanly from the top overlay (`Gap(6.h)` below the top edge) using `#8E2432` for errors.
11. **NEVER edit existing default properties (especially padding, spacing, radii, or sizes) of common (`core/widgets/`) or existing custom widgets.**
   *Why:* Existing widgets have been hand-tuned to match Figma pixel-for-pixel. Pass existing optional override parameters at the call site, or—only if a new requirement demands it—add new **optional** properties (with the existing behavior preserved as the default) or create a new widget without altering existing defaults.
12. **NEVER fabricate or hand-draw missing PNG/SVG image assets when implementing from Figma screenshots or CSS.**
   *Why:* Hand-created placeholder SVGs/images diverge from the real brand/design assets. Reuse existing assets from `AppImages` / `BrandAssets` where they already exist; for any icon, illustration, or image in the screenshot/CSS that is not yet in `assets/`, use a clean temporary fallback or placeholder in code and explicitly list every missing image/asset needed at the end of your response so the user can supply the real files.

---

## 3. Standard Recipes

### New Feature Order
1. Domain model(s) in `src/domain/models/` (`freezed` / `json_serializable`)
2. Abstract repo in `src/domain/repositories/<feature>_repository.dart`
3. Implementation in `src/infrastructure/repositories/i_<feature>_repository.dart` (`class <Feature>RepositoryImpl`, `@LazySingleton(as: ...)`)
4. Bloc (`@injectable`) + `freezed` events/states using `sealed class Status` in `src/application/<feature>_bloc/`
5. Register bloc in `app/providers/providers.dart`
6. Screen (`@RoutePage()`) + widgets in `src/presentation/views/<feature>/` and route in `app/router/app_router.dart`
7. Add EN/AR copy to `lib/l10n/app_en.arb` & `app_ar.arb`
8. Run `dart run build_runner build --delete-conflicting-outputs` and `flutter gen-l10n`

### New White-Label Flavor Order
1. Brand config in `lib/app/flavors/brands/<flavor>_brand.dart` (override only changed tokens/strings/assets/env)
2. Entrypoint `lib/main_<flavor>.dart` calling `bootstrap(<flavor>BrandConfig)`
3. Flavor assets under `assets/flavors/<flavor>/` + `flavors: [<flavor>]` entry in `pubspec.yaml`
4. Android `productFlavors` (`applicationId`, `resValue app_name`, `src/<flavor>/res` launcher icons & `google-services.json` if separate Firebase)
5. iOS Xcode scheme + `.xcconfig` (`PRODUCT_BUNDLE_IDENTIFIER`, `APP_DISPLAY_NAME`, AppIcon, `GoogleService-Info.plist` if separate Firebase)

---

## 4. UI Design System & Reusable Widgets (Current Standard)

Follow these exact tokens and components established in the current UI design:

### Color & Surface Tokens (`BrandColors` via `context.brandColors`)
| Token | Base Hex | Usage |
| :--- | :--- | :--- |
| `primary` | `#033F40` | Primary CTAs, active nav circle, active language pill, icon tint |
| `primaryAccent` | `#05696B` | Secondary brand accents & highlights |
| `accent` | `#F7C513` | Promotional badges, secondary yellow CTAs (e.g. Call Now) |
| `tealAccent` | `#5FBEBB` | Subtle teal accents & decorative indicators |
| `onPrimary` | `#FFFFFF` | Text/icons on `primary` surfaces |
| `scaffoldBg` | `#FFFFFF` | Auth/form screen backgrounds & modal bottom sheets |
| `canvasBg` | `#F7F7F7` | Card-based & tab screen backgrounds (`Home`, `Claims`, `Providers`, `Profile`, `GetHelp`) |
| `cardBg` | `#FFFFFF` | Card surfaces (`AppCardContainer`, floating bottom nav bar) |
| `subtleSurface` | `#F3F8F7` | Soft tinted containers, quick-action tiles, subtle badges |
| `disabledSurface` | `#E8EDEE` | Disabled input/button backgrounds |
| `textPrimary` | `#033F40` | Headings, primary body text, titles |
| `textSecondary` | `#466463` | Subtitles, descriptions, inactive nav labels |
| `textMuted` | `#6A8583` | Captions, metadata, hints |
| `border` | `#BFD8D5` | Input borders, section top dividers (`1.dp`) |
| `cardBorder` | `#E9E9E9` | Subtle card outlines |
| `paleTeal` | `#BFD8D5` | Segmented tab tracks, avatar circles, sheet drag handles |
| `error` | `#8E2432` | `AppColors.red` — errors, required `*`, destructive actions, error toasts |
| `shadowColor` | `#002629` | Elevation shadows (`alpha: 0.08` low, `alpha: 0.12` medium) |

### Spacing, Radii & Elevation Standards
- **Horizontal screen margin:** `24.dp` (`EdgeInsetsDirectional.symmetric(horizontal: 24.dp)`).
- **Top clearance:** `Gap(6.h)` (edge-to-edge; never `SafeArea(top: true)` on standard screens).
- **Bottom clearance:** `24.dp + context.bottomSafeArea` on standard scroll views; `110.dp + context.bottomSafeArea` on tab screens inside `BottomNavigationScreen` (to clear the floating pill `CustomBottomNavBar`).
- **Radii:** `999.dp` / `99.dp` for pill buttons, segmented tabs & floating nav bar; `36.dp` for modal bottom sheets; `24.dp` default for `AppCardContainer` (`20.dp` for compact cards); `8.dp` for checkboxes.
- **Shadows:** Always use `AppCardContainer(elevation: CardElevation.low | medium | none)` or `colors.shadowColor` (`low`: `alpha 0.08`, `offset(0, 2.dp)`, `blurRadius 8.dp`; `medium`: `alpha 0.12`, `offset(0, 8.dp)`, `blurRadius 24.dp`).
- **Typography:** Use `AppTypography.{light,regular,medium,semiBold,bold}(context)` (`Poppins` EN / `Cairo` AR, `TextLeadingDistribution.even`) with `.sp` font sizes and raw `lineHeight / fontSize` ratios.

### Reusable Core Widgets (`lib/src/presentation/core/widgets/`)
Always reuse these before creating new widgets:
| Widget | Purpose & Key Defaults |
| :--- | :--- |
| `AppCardContainer` | Standard surface card (`cardBg`, `24.dp` radius, `CardElevation.low`/`medium`/`none`, optional `TapScale` via `onTap`) |
| `PrimaryButtonWidget` | Pill CTA (`999.dp` radius, `44.dp` minHeight, `primary` bg, loading spinner, optional leading/trailing SVG or widget) |
| `CustomTextField` | Rounded/pill input with `ValueNotifier` focus/password toggle, required `*`, `errorText`, shadow support |
| `CustomDropdownField<T>` | Selector styled like `CustomTextField` that opens a `showCustomBottomSheet` option list |
| `CustomPageHeader` | Circular `32.dp` elevated back button (RTL-mirrored chevron) + two-tone `Light` + `SemiBold` `18.sp` title |
| `CustomSegmentedTabs<T>` | `paleTeal` pill track with sliding `onPrimary` active pill (`AnimatedPositionedDirectional`) |
| `CustomBottomSheetWidget` | `36.dp` top radius, `paleTeal` drag handle (`45.dp x 5.dp`), `SafeArea(top: false)`; use `showCustomBottomSheet()` for blurred `primary` (`alpha: 0.65`) backdrop |
| `SuccessBottomSheet` | Confirmation/success modal (`showSuccessBottomSheet()`, `91.dp` `icSuccessCircle`, `28.sp` Light + SemiBold title, `12.sp` subtitle, full-width pill CTA) |
| `CustomCheckboxTile` | `24.dp` rounded box (`8.dp` radius) + localized label or custom `labelWidget` |
| `CustomToast` | Top-overlay toast (`CustomToast.show`) sliding from top (`Gap(6.h)`), `error` (`#8E2432`) or `primary` |
| `LanguageSwitchPill` | EN / عَرَبِيّ pill toggle (`112.dp x 40.dp` min) |
| `OtpCodeInput` | PIN/OTP verification input boxes |
| `TapScale` | Press-down scale feedback (`0.97` default) using `AnimationController` with zero `setState` |

---

## 5. Verification Checklist (Run Before Finishing)

1. Run codegen if annotations/ARB files changed:
   `dart run build_runner build --delete-conflicting-outputs`
2. Format & analyze:
   - `dart format --output=none --set-exit-if-changed lib test`
   - `flutter analyze`
3. Audit hard bans (excluding generated `*.freezed.dart`, `*.g.dart`, `*.gr.dart`):
   - **macOS/Linux:**
     - `grep -rnE "setState\(|StatefulBuilder|StateSetter" lib --include="*.dart" --exclude="*.freezed.dart" --exclude="*.g.dart" --exclude="*.gr.dart"`
     - `grep -rn "Color(0x" lib/src/presentation --include="*.dart"`
     - `grep -rnE "TextStyle\([^)]*height:\s*[^)]*\.(dp|sp)" lib --include="*.dart"`
   - **Windows PowerShell:**
     - `Get-ChildItem -Recurse -Filter "*.dart" lib -Exclude *.freezed.dart,*.g.dart,*.gr.dart | Select-String "setState\(|StatefulBuilder|StateSetter"`
     - `Get-ChildItem -Recurse -Filter "*.dart" lib/src/presentation | Select-String "Color\(0x"`
4. Check `Container(` / `SizedBox(` in `lib/src/presentation/` to confirm `height:`/`width:` are only used for preferred space (icons, avatars, dividers, fixed inputs/buttons), and `Gap` (or `spacing:` where needed) is used instead of `SizedBox` spacers.
5. Run tests: `flutter test`
