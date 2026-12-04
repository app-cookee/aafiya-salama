import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/flavors/brands/salama_brand.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/router/app_router.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/l10n/app_localizations.dart';
import 'package:aafiya_salama/src/presentation/views/home/home_screen.dart';
import 'package:aafiya_salama/src/presentation/views/talk_to_doctor/talk_to_doctor_screen.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

void main() {
  setUpAll(() {
    if (!getIt.isRegistered<BrandConfig>()) {
      getIt.registerSingleton<BrandConfig>(salamaBrandConfig);
    }
  });

  Widget wrapWithApp(Widget child) {
    return TheResponsiveBuilder(
      baselineWidth: 376,
      baselineHeight: 812,
      builder: (context, orientation, screenType) {
        return MaterialApp(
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

  testWidgets('TalkToDoctorScreen renders highlights and support lines', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(376 * 3, 812 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    String? copiedText;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            copiedText = (call.arguments as Map)['text'] as String?;
          }
          return null;
        });
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null);
    });

    await tester.pumpWidget(wrapWithApp(const TalkToDoctorScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Talk to a doctor'), findsOneWidget);
    expect(find.text('Connect with a SALAMA Care doctor.'), findsOneWidget);
    expect(
      find.text('Speak with a licensed doctor, without an appointment'),
      findsOneWidget,
    );
    expect(find.text('Licensed doctors'), findsOneWidget);
    expect(find.text('No appointment needed'), findsOneWidget);
    expect(find.text('Private and secure'), findsOneWidget);
    for (var i = 1; i <= 6; i++) {
      expect(find.text('Doctor support 0$i'), findsOneWidget);
    }

    await tester.tap(find.text('Doctor support 01'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));

    expect(copiedText, salamaBrandConfig.strings.supportPhoneInsideUae);
    expect(
      find.text(
        'Copied ${salamaBrandConfig.strings.supportPhoneInsideUae} to clipboard',
      ),
      findsOneWidget,
    );
  });

  testWidgets(
    'HomeScreen navigates to TalkToDoctorScreen from quick action and banner',
    (tester) async {
      tester.view.physicalSize = const Size(376 * 3, 812 * 3);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.reset);

      final router = AppRouter.instance;
      await tester.pumpWidget(
        TheResponsiveBuilder(
          baselineWidth: 376,
          baselineHeight: 812,
          builder: (context, orientation, screenType) {
            return MaterialApp.router(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              theme: ThemeData.light().copyWith(
                extensions: const [BrandColors.base],
              ),
              routerConfig: router.config(
                deepLinkBuilder: (_) => DeepLink([BottomNavigationRoute()]),
              ),
            );
          },
        ),
      );
      await tester.pumpAndSettle();

      // Quick action navigation
      await tester.tap(find.text('Talk to\ndoctor'));
      await tester.pumpAndSettle();
      expect(find.byType(TalkToDoctorScreen), findsOneWidget);

      // Navigate back to HomeScreen
      router.maybePop();
      await tester.pumpAndSettle();
      expect(find.byType(HomeScreen), findsOneWidget);

      // Banner CTA navigation
      await tester.ensureVisible(find.text('Call now'));
      await tester.tap(find.text('Call now'));
      await tester.pumpAndSettle();
      expect(find.byType(TalkToDoctorScreen), findsOneWidget);
    },
  );
}
