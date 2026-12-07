import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/flavors/brands/salama_brand.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/l10n/app_localizations.dart';
import 'package:aafiya_salama/src/presentation/views/providers/models/provider_models.dart';
import 'package:aafiya_salama/src/presentation/views/providers/provider_details_screen.dart';
import 'package:aafiya_salama/src/presentation/views/providers/providers_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

Widget _buildTestApp(Widget child) {
  return TheResponsiveBuilder(
    enableTextScaleFactor: false,
    baselineHeight: 812,
    baselineWidth: 376,
    builder: (context, orientation, screenType) {
      return MaterialApp(
        theme: ThemeData.light().copyWith(extensions: const [BrandColors.base]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      );
    },
  );
}

void main() {
  setUpAll(() {
    if (!getIt.isRegistered<BrandConfig>()) {
      getIt.registerSingleton<BrandConfig>(salamaBrandConfig);
    }
  });

  testWidgets('ProvidersScreen filters by search and quick type chip', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(376 * 3, 812 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_buildTestApp(const ProvidersScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Crescent Hospital'), findsOneWidget);
    expect(find.text('Al Noor Family Clinic'), findsOneWidget);

    await tester.tap(find.text('Clinic'));
    await tester.pumpAndSettle();

    expect(find.text('Al Noor Family Clinic'), findsOneWidget);
    expect(find.text('Crescent Hospital'), findsNothing);
  });

  testWidgets('ProvidersScreen opens filter bottom sheet and applies filters', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(376 * 3, 812 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_buildTestApp(const ProvidersScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('providers_filter_button')));
    await tester.pumpAndSettle();

    expect(find.text('Apply filters'), findsOneWidget);
    expect(find.text('Clear filters'), findsOneWidget);

    await tester.tap(find.text('5 Km'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply filters'));
    await tester.pumpAndSettle();

    expect(find.text('5 Km'), findsOneWidget);
    expect(find.text('Crescent Hospital'), findsOneWidget);
  });

  testWidgets('ProviderDetailsScreen renders provider details and services', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(376 * 3, 812 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    const provider = HealthcareProvider(
      id: 'prov-2',
      name: 'Central hospital',
      type: ProviderType.hospital,
      specialty: 'General medicine',
      distanceKm: 4.5,
      country: 'United Arab Emirates',
      emirate: 'Dubai',
      address: 'Building 2458, King Fahd Road, Al Olaya District, Riyadh 12214, Kingdom of Saudi Arabia.',
      phone: '+971 4 000 0000',
      email: 'info@alnoor.ae',
      weekdaysHours: '24 hours',
      openingHours: '24 hours',
      fridayHours: '7am to 12pm',
      services: [
        'Emergency',
        'General Medicine',
        'Cardiology',
        'Dental & Orthodontics',
      ],
    );

    await tester.pumpWidget(
      _buildTestApp(const ProviderDetailsScreen(provider: provider)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Central hospital'), findsAtLeastNWidgets(1));
    expect(find.text('Hospital · General medicine'), findsOneWidget);
    expect(find.text('+971 4 000 0000'), findsOneWidget);
    expect(find.text('info@alnoor.ae'), findsOneWidget);
    expect(find.text('Dental & Orthodontics'), findsOneWidget);
    expect(find.text('Salama Care Accepted'), findsOneWidget);
    expect(find.text('Call Now'), findsOneWidget);

    String? launchedUrl;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/url_launcher'),
          (call) async {
            if (call.method == 'launchUrl' || call.method == 'launch') {
              launchedUrl = (call.arguments as Map)['url'] as String?;
              return true;
            }
            return true;
          },
        );
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/url_launcher'),
            null,
          );
    });

    await tester.tap(find.byKey(const Key('provider_location_pin_button')));
    await tester.pumpAndSettle();

    expect(
      launchedUrl,
      'https://www.google.com/maps/search/?api=1&query=25.2048,55.2708',
    );
  });
}
