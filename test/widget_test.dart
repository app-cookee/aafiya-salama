import 'package:aafiya_salama/app/app.dart';
import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brands/salama_brand.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/services/api_services/environment/env_config.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/src/presentation/views/splash/widgets/medical_pulse_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<void> pumpSplash(WidgetTester tester, {String locale = 'en'}) async {
    tester.view.physicalSize = const Size(376 * 3, 812 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({'localeCode': locale});
    await LocalStorage.init();
    EnvConfiguration().init(Env.staging);
    await getIt.reset();
    getIt.registerSingleton<BrandConfig>(salamaBrandConfig);
    configureDependencies();

    await tester.pumpWidget(MyApp());
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 1500));
  }

  testWidgets('SplashScreen renders logo, tagline, and animated ECG pulse', (
    tester,
  ) async {
    await pumpSplash(tester, locale: 'en');

    expect(find.text('Cover and care. Connected.'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.byType(MedicalPulseLine), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('SplashScreen renders Arabic tagline in RTL without errors', (
    tester,
  ) async {
    await pumpSplash(tester, locale: 'ar');

    expect(getIt<LocaleService>().localeNotifier.value, const Locale('ar'));
    expect(find.text('تغطية ورعاية. متصلة.'), findsOneWidget);
    expect(find.byType(MedicalPulseLine), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
