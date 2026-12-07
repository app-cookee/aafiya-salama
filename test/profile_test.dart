import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/flavors/brands/salama_brand.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/l10n/app_localizations.dart';
import 'package:aafiya_salama/src/presentation/views/profile/profile_screen.dart';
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

  testWidgets(
    'ProfileScreen renders details, toggles visibility, and logs out',
    (tester) async {
      var signedOut = false;

      await tester.pumpWidget(
        wrapWithApp(ProfileScreen(onSignOut: () => signedOut = true)),
      );
      await tester.pumpAndSettle();

      expect(find.text('My profile'), findsOneWidget);
      expect(find.text('FA'), findsOneWidget);
      expect(find.text('Fatima Ahmed'), findsOneWidget);
      expect(find.text('Member SC0000 0000 00'), findsOneWidget);
      expect(find.text('784 •••••••••••••••'), findsOneWidget);
      expect(find.text('Show details'), findsOneWidget);
      expect(find.text('My Family'), findsOneWidget);
      expect(find.text('About SALAMA Care'), findsOneWidget);
      expect(find.text('Log out'), findsOneWidget);

      await tester.tap(find.byKey(const Key('profile_toggle_details_button')));
      await tester.pumpAndSettle();

      expect(find.text('784-1990-1234567-1'), findsOneWidget);
      expect(find.text('fatima.ahmed@salama.ae'), findsOneWidget);
      expect(find.text('+971 50 123 4500'), findsOneWidget);
      expect(find.text('Hide details'), findsOneWidget);

      await tester.ensureVisible(find.text('Log out'));
      await tester.tap(find.text('Log out'));
      await tester.pumpAndSettle();

      expect(find.text('Logout ?'), findsOneWidget);
      expect(
        find.text('You will need to sign in again to continue'),
        findsOneWidget,
      );

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(signedOut, isFalse);

      await tester.tap(find.text('Log out'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Logout'));
      await tester.pumpAndSettle();
      expect(signedOut, isTrue);
    },
  );

  testWidgets('ProfileScreen renders Arabic RTL without overflow', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapWithApp(ProfileScreen(onSignOut: () {}), locale: const Locale('ar')),
    );
    await tester.pumpAndSettle();

    expect(find.text('ملفي الشخصي'), findsOneWidget);
    expect(find.text('عرض التفاصيل'), findsOneWidget);
    expect(find.text('تسجيل الخروج'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
