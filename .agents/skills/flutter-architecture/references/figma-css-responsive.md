# Figma CSS, `the_responsive_builder`, & RTL Guide

This project targets **portrait mobile phones** with strict Figma pixel parity using `the_responsive_builder` and `gap`, while supporting **English (LTR) and Arabic (RTL)**.

---

## 1. Root Setup (`lib/app/app.dart`)

Match `baselineWidth` and `baselineHeight` to the Figma frame (default `376 x 812`) and lock text scaling for strict Figma parity:

```dart
TheResponsiveBuilder(
  enableTextScaleFactor: false,
  baselineHeight: 812,
  baselineWidth: 376,
  builder: (context, orientation, screenType) {
    return MultiBlocProvider(
      providers: kBlocProviders,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.noScaling,
        ),
        child: MaterialApp.router(...),
      ),
    );
  },
)
```

---

## 2. Edge-to-Edge & Safe Area Spacing (`Gap(6.h)` & `context.bottomSafeArea`)

- `bootstrap.dart` enables `SystemUiMode.edgeToEdge` and `MyApp` wraps `MaterialApp.router` in `AnnotatedRegion<SystemUiOverlayStyle>` with transparent status and navigation bars (screens with dark top hero imagery may override with light status bar icons).
- **Top clearance:** Keep `SafeArea(top: false)` (or omit `SafeArea` at the top) and start screen content with `Gap(6.h)` so headers/top bars sit cleanly below the transparent status bar across devices.
- **Bottom clearance:** Use `context.bottomSafeArea` (`MediaQuery.viewPaddingOf(context).bottom` from `lib/app/constants/app_sizes.dart`) on bottom padding of scroll views (`24.dp + context.bottomSafeArea`), sheets, or `SafeArea(top: false)`.
- **Floating Pill Bottom Navigation Bar (`CustomBottomNavBar`):** Wrapped in `EdgeInsetsDirectional.fromSTEB(12.dp, 0, 12.dp, bottomMargin)` (where `bottomMargin = context.bottomSafeArea > 0 ? context.bottomSafeArea : 16.dp`), `cardBg` pill (`BorderRadius.circular(99.dp)`), `shadowColor` medium shadow (`alpha: 0.12`, `offset: Offset(0, 8.dp)`, `blurRadius: 24.dp`), `40.dp` circular `primary` active indicator, and `Gap(110.dp + context.bottomSafeArea)` at the bottom of scrollable tab bodies.

---

## 3. Unit & Spacing Rules

| CSS / UI Element | Flutter Unit / Widget | Example |
| :--- | :--- | :--- |
| Padding & Margin | `.dp` | `EdgeInsetsDirectional.symmetric(horizontal: 16.dp, vertical: 12.dp)` |
| Gap between children (default) | `Gap(n.dp)` | `Gap(12.dp)` |
| Conditional/dynamic child spacing (3.27+) | `spacing: n.dp` | `Column(spacing: 8.dp, children: [...])` (use only where needed; `Gap` elsewhere) |
| `border-radius` | `.dp` | `BorderRadius.circular(12.dp)` |
| `border-width` / divider thickness | `.dp` | `width: 1.dp` |
| Icon / Avatar / Thumbnail dimensions | `.dp` | `height: 24.dp, width: 24.dp` |
| `font-size` | `.sp` | `fontSize: 14.sp` |
| `letter-spacing` | `.sp` | `letterSpacing: (-0.32).sp` |
| Full-bleed screen background only | `.w` / `.h` | `width: 100.w, height: 100.h` |

---

## 4. Figma Auto-Layout & Padding-First Sizing

Map Figma Auto-Layout modes directly instead of inventing fixed boxes:

| Figma Sizing Mode | Flutter Equivalent |
| :--- | :--- |
| **Hug contents** | No explicit `width`/`height`; use `padding` + `Gap` / intrinsic child sizing |
| **Fill container** | `width: double.infinity`, `Expanded`, or `Flexible` |
| **Fixed** | Explicit `width` / `height` (in `.dp`) **only for preferred space** (icons, avatars, badges, dividers, fixed-aspect thumbnails, or fixed-height buttons/inputs) |

**Never** hardcode `height` on cards, list tiles, bottom sheets, or text containers where padding + child content already determines height. This prevents overflow across narrow (`320px`) phones and Arabic/English text length differences.

```dart
// BAD: Fixed height clips multi-line or translated text
Container(
  height: 92.dp,
  width: 344.dp,
  child: Row(...),
)

// GOOD: Padding-first, fills width, directional for EN/AR RTL
Container(
  width: double.infinity,
  padding: EdgeInsetsDirectional.symmetric(horizontal: 16.dp, vertical: 14.dp),
  decoration: BoxDecoration(
    color: context.brandColors.cardBg,
    borderRadius: BorderRadius.circular(12.dp),
  ),
  child: Row(
    children: [
      Image.asset(AppImages.infoIcon, width: 24.dp, height: 24.dp),
      Gap(12.dp),
      Expanded(child: Text(context.l10n.sampleLabel)),
    ],
  ),
)
```

---

## 5. Scroll Layout Rule

- **Whole screen scrolls with a single column:** `SingleChildScrollView` + `Column` (never put `Expanded` or `Spacer` inside `SingleChildScrollView`, or Flutter throws an unbounded-height layout error).
- **Scrollable header + long/lazy list:** Use `CustomScrollView` with `SliverToBoxAdapter` and `SliverList.separated`.
- **Fixed header/tabs + scrollable list:** Use `Column` + `Expanded(child: ListView.separated(...))` (not wrapped in `SingleChildScrollView`).

---

## 6. Exact Figma CSS Mapping

1. **Padding:**
   - `padding: 12px 16px;` -> `EdgeInsetsDirectional.symmetric(vertical: 12.dp, horizontal: 16.dp)`
   - Asymmetric `left`/`right` in LTR -> `EdgeInsetsDirectional.fromSTEB(start.dp, top.dp, end.dp, bottom.dp)`
2. **Border & Radius:**
   - `border-radius: 16px;` -> `BorderRadius.circular(16.dp)` (or `BorderRadiusDirectional.only(...)` for asymmetric corners)
   - `border: 1px solid #E2E8F0;` -> `Border.all(color: context.brandColors.border, width: 1.dp)`
3. **Typography (`font-size`, `line-height`, `letter-spacing`, Figma half-leading):**
   - Always include `leadingDistribution: TextLeadingDistribution.even` (or set `TextHeightBehavior(leadingDistribution: TextLeadingDistribution.even)`) so Flutter matches Figma/CSS half-leading on multi-line text.
   - `font-size: 16px;` -> `fontSize: 16.sp`
   - `line-height: 24px;` -> `height: 24 / 16` (raw ratio `lineHeightPx / fontSizePx` — **never** `.dp`/`.sp` on `height:`)
   - `letter-spacing: -0.32px;` -> `letterSpacing: (-0.32).sp`
   - `letter-spacing: -2%;` -> `letterSpacing: ((-2 / 100) * 16).sp` (formula: `(percent / 100) * fontSizePx`, then `.sp`)
4. **Gradients & Shadows:**
   - `linear-gradient(180deg, ...)` -> `LinearGradient` (`Alignment.topCenter` -> `Alignment.bottomCenter`; `90deg` -> `AlignmentDirectional.centerStart` -> `AlignmentDirectional.centerEnd` if directional).
   - `rgba(0, 0, 0, 0.08)` -> `const Color(0xFF000000).withValues(alpha: 0.08)` (requires Flutter >= 3.27).
   - `box-shadow: 0px 4px 12px 0px ...;` -> `BoxShadow(color: ..., offset: Offset(0, 4.dp), blurRadius: 12.dp, spreadRadius: 0)`.
5. **Unmapped Hex Colors from Figma & Standard Red:**
   - **Never** leave `Color(0xFF...)` inside `lib/src/presentation/`.
   - **Always** use `#8E2432` (`AppColors.red` / `context.brandColors.error`) wherever red is needed (errors, required `*`, destructive actions, error toasts)—never use `Colors.red` or other red hex values.
   - First check if an existing semantic token in `BrandColors` (or invariant `AppColors`) matches.
   - If truly new: add a semantic field to `BrandColors` + `BrandColors.base` (if brand-customizable) or `AppColors` (if status/brand-invariant), and note the new token in your summary.
6. **Top Overlay Toast (`CustomToast`):**
   - `CustomToast.show` must always render via `OverlayEntry` sliding down from the top (`Gap(6.h)` top margin) with `context.brandColors.error` (`#8E2432`) for error toasts.

---

## 7. English (LTR) + Arabic (RTL) Rules

- Use `EdgeInsetsDirectional`, `AlignmentDirectional`, `BorderRadiusDirectional`, and `TextAlign.start` instead of `left`/`right` equivalents so Arabic mirrors automatically.
- For directional icons or images (chevrons, back/forward arrows, directional illustrations), pass `matchTextDirection: true` directly to `SvgPicture.asset(...)` / `Image.asset(...)` instead of wrapping them in `Transform.flip` with `Directionality.of(context)`.
- Use `context.l10n` (`AppLocalizations.of(context)!`) for all generic copy, and `brandStrings.<field>.resolve(context)` for brand-variable copy.
- Configure locale-aware font family selection in `AppTypography` / `AppThemes` (switching cleanly between the English and Arabic font families based on `locale.languageCode`).
- Keep `Text` inside `Row`s wrapped in `Expanded` or `Flexible` to survive longer Arabic/English translations on `320px` screens.

---

## 8. Reusable Widgets (`lib/src/presentation/core/widgets/`)

1. **Reuse before creating:** Always inspect `lib/src/presentation/core/widgets/` before building common UI pieces (`app_card_container.dart`, `primary_button_widget.dart`, `custom_text_field.dart`, `custom_dropdown_field.dart`, `custom_page_header.dart`, `custom_segmented_tabs.dart`, `custom_bottomsheet_widget.dart`, `success_bottom_sheet.dart`, `custom_checkbox_tile.dart`, `custom_toast.dart`, `language_switch_pill.dart`, `otp_code_input.dart`, `tap_scale.dart`).
2. **Placement split:**
   - Used (or intended) across **2+ features/screens** -> `lib/src/presentation/core/widgets/`
   - Specific to **one screen/feature** -> `lib/src/presentation/views/<feature>/widgets/`
3. **White-label & theme safe:** Read default colors, borders, and typography from `context.brandColors` and `AppTypography`—never hardcode brand colors, logos, or brand names inside a reusable widget. Expose optional override parameters (`backgroundColor`, `textColor`, `padding`, `borderRadius`, `width`, `minHeight`) for controlled one-off variants.
4. **Padding-first & RTL safe:** Size buttons, chips, and cards using `padding` + `EdgeInsetsDirectional` (only constraining `minHeight` / `width` when Figma defines preferred space), and accept localized `String` labels from callers (or read `context.l10n` for generic fallback text like retry).
5. **Zero `setState`:** Keep reusable widgets `StatelessWidget` whenever possible; use `ValueNotifier` / `AnimationController` + `AnimatedBuilder` only when the widget owns local animation or UI state (e.g., press-scale feedback or password visibility toggle).
6. **Preserve existing widget defaults:** Never modify the existing default properties (especially padding, spacing, radii, or dimensions) of `core/widgets/` or existing custom widgets—they are already Figma-matched. For new requirements, pass overrides at the call site or add new **optional** parameters/features while keeping all existing defaults intact.
