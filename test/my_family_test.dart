import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/flavors/brands/salama_brand.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/router/app_router.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/l10n/app_localizations.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_policy/my_policy_screen.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_family/my_family_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await LocalStorage.init();
    if (!getIt.isRegistered<BrandConfig>()) {
      getIt.registerSingleton<BrandConfig>(salamaBrandConfig);
    }
    if (!getIt.isRegistered<LocaleService>()) {
      getIt.registerSingleton<LocaleService>(LocaleService());
    }
  });

  Widget wrapWithApp(Widget child, {Locale locale = const Locale('en')}) {
    return TheResponsiveBuilder(
      baselineWidth: 376,
      baselineHeight: 812,
      builder: (context, orientation, screenType) {
        return MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData.light().copyWith(
            extensions: const [BrandColors.base],
          ),
          home: child,
        );
      },
    );
  }

  testWidgets('MyFamilyScreen renders family members and Arabic RTL', (
    tester,
  ) async {
    await tester.pumpWidget(wrapWithApp(const MyFamilyScreen()));
    await tester.pumpAndSettle();

    expect(find.text('My family'), findsOneWidget);
    expect(find.text('AK'), findsOneWidget);
    expect(find.text('Aisha Khalid'), findsOneWidget);
    expect(find.text('Spouse  ·  •••• 8031'), findsOneWidget);
    expect(find.text('OK'), findsOneWidget);
    expect(find.text('Omar Khalid'), findsOneWidget);
    expect(find.text('Child  ·  •••• 8031'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(
      wrapWithApp(const MyFamilyScreen(), locale: const Locale('ar')),
    );
    await tester.pumpAndSettle();

    expect(find.text('أفراد عائلتي'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'MyPolicyScreen bolds second word and shows member name when provided',
    (tester) async {
      await tester.pumpWidget(wrapWithApp(const MyPolicyScreen()));
      await tester.pumpAndSettle();

      final defaultText = tester.widget<Text>(
        find.descendant(
          of: find.byType(CustomPageHeader),
          matching: find.byType(Text),
        ),
      );
      final defaultSpans = (defaultText.textSpan! as TextSpan).children!;
      expect((defaultSpans[0] as TextSpan).text, 'My ');
      expect(
        (defaultSpans[0] as TextSpan).style?.fontWeight,
        isNot(FontWeight.w600),
      );
      expect((defaultSpans[1] as TextSpan).text, 'policy');
      expect((defaultSpans[1] as TextSpan).style?.fontWeight, FontWeight.w600);

      await tester.pumpWidget(
        wrapWithApp(const MyPolicyScreen(memberName: 'Sastha')),
      );
      await tester.pumpAndSettle();

      final memberText = tester.widget<Text>(
        find.descendant(
          of: find.byType(CustomPageHeader),
          matching: find.byType(Text),
        ),
      );
      final memberSpans = (memberText.textSpan! as TextSpan).children!;
      expect((memberSpans[0] as TextSpan).text, "Sastha's ");
      expect(
        (memberSpans[0] as TextSpan).style?.fontWeight,
        isNot(FontWeight.w600),
      );
      expect((memberSpans[1] as TextSpan).text, 'policy');
      expect((memberSpans[1] as TextSpan).style?.fontWeight, FontWeight.w600);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Tapping a family member navigates to their policy screen', (
    tester,
  ) async {
    final router = AppRouter();
    await tester.pumpWidget(
      TheResponsiveBuilder(
        baselineWidth: 376,
        baselineHeight: 812,
        builder: (context, orientation, screenType) {
          return MaterialApp.router(
            routerConfig: router.config(
              deepLinkBuilder: (_) => DeepLink.single(const MyFamilyRoute()),
            ),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: ThemeData.light().copyWith(
              extensions: const [BrandColors.base],
            ),
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Aisha Khalid'));
    await tester.pumpAndSettle();

    expect(find.text("Aisha's policy"), findsOneWidget);
    expect(find.text('Aisha Khalid'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
