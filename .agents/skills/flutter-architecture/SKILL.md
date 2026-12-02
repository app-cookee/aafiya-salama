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

## 4. Verification Checklist (Run Before Finishing)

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
