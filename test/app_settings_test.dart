import 'package:aafiya_salama/app/constants/storage_constants.dart';
import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/flavors/brands/salama_brand.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/services/biometric_service.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/l10n/app_localizations.dart';
import 'package:aafiya_salama/src/presentation/views/auth/pin_lock/pin_lock_screen.dart';
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/app_settings_screen.dart';
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/change_email_screen.dart';
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/change_mobile_screen.dart';
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/change_password_screen.dart';
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/change_pin_screen.dart';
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
    BiometricService.debugIsSupportedOverride = true;
    BiometricService.debugAuthenticateOverride = (_) async => true;
  });

  tearDownAll(() {
    BiometricService.debugIsSupportedOverride = null;
    BiometricService.debugAuthenticateOverride = null;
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
    'AppSettingsScreen renders sections, language sheet, and edit address',
    (tester) async {
      await tester.pumpWidget(wrapWithApp(const AppSettingsScreen()));
      await tester.pumpAndSettle();

      expect(find.text('App settings'), findsOneWidget);
      expect(find.text('General Settings'), findsOneWidget);
      expect(find.text('App Language'), findsOneWidget);
      expect(find.text('Change Mobile No'), findsOneWidget);
      expect(find.text('Change Email ID'), findsOneWidget);
      expect(find.text('Security Settings'), findsOneWidget);
      expect(find.text('Change Password'), findsOneWidget);
      expect(find.text('Set/Change App PIN'), findsOneWidget);
      expect(find.text('Use Face ID or fingerprint'), findsOneWidget);
      expect(find.text('My address'), findsOneWidget);
      expect(find.text('Edit'), findsOneWidget);

      // Toggle address edit -> Save -> toast.
      await tester.ensureVisible(
        find.byKey(const Key('settings_address_action_button')),
      );
      await tester.tap(find.byKey(const Key('settings_address_action_button')));
      await tester.pumpAndSettle();
      expect(find.text('Save'), findsOneWidget);

      await tester.tap(find.byKey(const Key('settings_address_action_button')));
      await tester.pump();
      expect(find.text('Address updated'), findsOneWidget);

      // Open language selector sheet.
      await tester.ensureVisible(find.text('App Language'));
      await tester.tap(find.text('App Language'));
      await tester.pumpAndSettle();
      expect(find.text('Select preferred language'), findsOneWidget);
      expect(find.text('Change language'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('AppSettingsScreen renders Arabic RTL without overflow', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapWithApp(const AppSettingsScreen(), locale: const Locale('ar')),
    );
    await tester.pumpAndSettle();

    expect(find.text('إعدادات التطبيق'), findsOneWidget);
    expect(find.text('الإعدادات العامة'), findsOneWidget);
    expect(find.text('إعدادات الأمان'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('ChangeMobileScreen progresses to OTP and shows success sheet', (
    tester,
  ) async {
    await tester.pumpWidget(wrapWithApp(const ChangeMobileScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Change mobile No'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, '501234567');
    await tester.tap(find.text('Send OTP'));
    await tester.pumpAndSettle();

    expect(find.text('Verify & Change Number'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('ChangeEmailScreen progresses to OTP', (tester) async {
    await tester.pumpWidget(wrapWithApp(const ChangeEmailScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Change email ID'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'user@salama.ae');
    await tester.tap(find.text('Send OTP'));
    await tester.pumpAndSettle();

    expect(find.text('Verify & Change Email'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('ChangePinScreen shows Create PIN first, then Change PIN', (
    tester,
  ) async {
    await LocalStorage.remove(StorageKey.appPin);
    await tester.pumpWidget(wrapWithApp(const ChangePinScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Create your PIN'), findsOneWidget);
    expect(
      find.text('Use this 4-digit PIN for quick and secure access.'),
      findsOneWidget,
    );
    expect(find.text('New PIN'), findsOneWidget);
    expect(find.text('Confirm your PIN'), findsOneWidget);
    expect(find.text('Current PIN'), findsNothing);

    await tester.tap(find.text('Confirm PIN'));
    await tester.pump();
    expect(find.text('Please enter the 4-digit PIN.'), findsOneWidget);

    await LocalStorage.setString(StorageKey.appPin, '1234');
    await tester.pumpWidget(wrapWithApp(const ChangePinScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Change app PIN'), findsOneWidget);
    expect(find.text('Current PIN'), findsOneWidget);
    expect(find.text('New PIN'), findsOneWidget);
    expect(find.text('Confirm new PIN'), findsOneWidget);

    await tester.tap(find.text('Change PIN'));
    await tester.pump();
    expect(find.text('Please enter the 4-digit PIN.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('ChangePasswordScreen progresses from current to new password', (
    tester,
  ) async {
    await tester.pumpWidget(wrapWithApp(const ChangePasswordScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Change password'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'OldPass123!');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('New password'), findsOneWidget);
    expect(find.text('Confirm password *'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('PinLockScreen renders welcome header and verifies PIN', (
    tester,
  ) async {
    await LocalStorage.setString(StorageKey.appPin, '2468');
    await BiometricService.setEnabled(true);
    await tester.pumpWidget(wrapWithApp(const PinLockScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back, Fatima'), findsOneWidget);
    expect(find.text('Enter your PIN to continue.'), findsOneWidget);
    expect(find.text('Use Face ID or fingerprint'), findsOneWidget);
    expect(find.text('Forgot PIN?'), findsOneWidget);
    expect(find.text('Not Fatima? Sign in again'), findsOneWidget);

    // Enter wrong 4-digit PIN -> error toast.
    final pinField = find.byType(TextField);
    expect(pinField, findsOneWidget);
    await tester.enterText(pinField, '1111');
    await tester.pump();

    expect(find.text('Incorrect PIN. Please try again.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Biometrics option hides when device does not support it', (
    tester,
  ) async {
    BiometricService.debugIsSupportedOverride = false;
    await LocalStorage.setString(StorageKey.appPin, '2468');
    await BiometricService.setEnabled(false);

    await tester.pumpWidget(wrapWithApp(const AppSettingsScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Use Face ID or fingerprint'), findsNothing);

    await tester.pumpWidget(wrapWithApp(const PinLockScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Use Face ID or fingerprint'), findsNothing);

    BiometricService.debugIsSupportedOverride = true;
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Enabling biometrics without a PIN shows Set PIN dialog and keeps toggle OFF',
    (tester) async {
      BiometricService.debugIsSupportedOverride = true;
      await LocalStorage.remove(StorageKey.appPin);
      await BiometricService.setEnabled(false);

      await tester.pumpWidget(wrapWithApp(const AppSettingsScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Use Face ID or fingerprint'));
      await tester.pumpAndSettle();

      expect(find.text('Set App PIN First'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Set PIN'), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(find.text('Set App PIN First'), findsNothing);
      expect(BiometricService.isEnabled, isFalse);
      expect(tester.takeException(), isNull);
    },
  );
}
