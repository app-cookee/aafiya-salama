import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/flavors/brands/salama_brand.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/l10n/app_localizations.dart';
import 'package:aafiya_salama/src/presentation/core/utils/document_picker_helper.dart';
import 'package:aafiya_salama/src/presentation/views/profile/download_center/download_center_screen.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_eprescriptions/my_eprescriptions_screen.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_eprescriptions/new_eprescription_screen.dart';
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
    DocumentPickerHelper.debugOverride = (source) async => const PickedDocument(
      name: 'mock_document.pdf',
      extensionLabel: 'PDF',
      sizeBytes: 204800,
    );
  });

  tearDownAll(() {
    DocumentPickerHelper.debugOverride = null;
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

  testWidgets('DownloadCenterScreen renders documents and shows toast on tap', (
    tester,
  ) async {
    await tester.pumpWidget(wrapWithApp(const DownloadCenterScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Download center'), findsOneWidget);
    expect(find.text('Table of benefits'), findsOneWidget);
    expect(find.text('Medical Form'), findsOneWidget);

    await tester.tap(find.text('Medical Form'));
    await tester.pump();
    expect(find.text('Downloading Medical Form...'), findsOneWidget);

    await tester.pumpWidget(
      wrapWithApp(const DownloadCenterScreen(), locale: const Locale('ar')),
    );
    await tester.pumpAndSettle();
    expect(find.text('مركز التنزيلات'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'MyEPrescriptionsScreen shows prescriptions, Drug details sheet, and Referrals empty state',
    (tester) async {
      await tester.pumpWidget(wrapWithApp(const MyEPrescriptionsScreen()));
      await tester.pumpAndSettle();

      expect(find.text('My ePrescriptions'), findsOneWidget);
      expect(find.text('Prescriptions'), findsOneWidget);
      expect(find.text('Referrals'), findsOneWidget);
      expect(find.text('Request RX-00000'), findsNWidgets(3));
      expect(find.text('In review'), findsNWidgets(2));
      expect(find.text('Approved'), findsOneWidget);
      expect(find.text('Request new medicine'), findsOneWidget);

      await tester.tap(find.text('Drugs').first);
      await tester.pumpAndSettle();
      expect(find.text('Drug details'), findsOneWidget);
      expect(find.text('Paracetamol 500 mg'), findsOneWidget);
      expect(find.text('Amoxicillin 500 mg'), findsOneWidget);

      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(find.text('Drug details'), findsNothing);

      await tester.tap(find.text('Referrals'));
      await tester.pumpAndSettle();
      expect(find.text('No referrals yet'), findsOneWidget);
      expect(
        find.text('Check back later for updates on your referrals.'),
        findsOneWidget,
      );
      expect(find.text('Request new medicine').hitTestable(), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('NewEPrescriptionScreen validates and shows success sheet', (
    tester,
  ) async {
    await tester.pumpWidget(wrapWithApp(const NewEPrescriptionScreen()));
    await tester.pumpAndSettle();

    expect(find.text('New ePrescription'), findsOneWidget);
    await tester.ensureVisible(find.text('Submit request'));
    await tester.tap(find.text('Submit request'));
    await tester.pump();
    expect(find.text('Please fill in this required field.'), findsOneWidget);

    final addressField = find.widgetWithText(
      TextField,
      'Building, street, area, city',
    );
    await tester.ensureVisible(addressField);
    await tester.enterText(addressField, 'Dubai Marina, Tower 2');

    // Attach prescription.
    await tester.ensureVisible(find.text('Attach prescription here'));
    await tester.tap(find.text('Attach prescription here'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Files'));
    await tester.pumpAndSettle();

    // Attach Emirates ID or insurance.
    await tester.ensureVisible(find.text('Emirates ID or insurance'));
    await tester.tap(find.text('Emirates ID or insurance'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Camera'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Submit request'));
    await tester.tap(find.text('Submit request'));
    await tester.pumpAndSettle();
    expect(find.text('Request Submitted Successfully'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
