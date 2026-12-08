import 'package:aafiya_salama/app/app.dart';
import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brands/salama_brand.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/router/app_router.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/services/api_services/environment/env_config.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/app/theme/app_colors.dart';
import 'package:aafiya_salama/src/presentation/views/auth/create_account/create_account_screen.dart';
import 'package:aafiya_salama/src/presentation/views/auth/create_new_password/create_new_password_screen.dart';
import 'package:aafiya_salama/src/presentation/views/auth/get_help/get_help_screen.dart';
import 'package:aafiya_salama/src/presentation/views/auth/otp_verification/otp_verification_screen.dart';
import 'package:aafiya_salama/src/presentation/views/auth/sign_in/sign_in_screen.dart';
import 'package:aafiya_salama/src/presentation/views/home/home_screen.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/e_card_dialog.dart';
import 'package:aafiya_salama/src/presentation/views/navigation/bottom_navigation_screen.dart';
import 'package:aafiya_salama/src/presentation/views/navigation/widgets/custom_bottom_nav_bar.dart';
import 'package:aafiya_salama/src/presentation/views/splash/widgets/medical_pulse_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester, {String locale = 'en'}) async {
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
    await AppRouter.instance.replaceAll([const SplashRoute()]);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 1500));
  }

  Future<void> pumpPastSplash(WidgetTester tester) async {
    await pumpApp(tester);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  }

  Future<void> enterOtpDigits(WidgetTester tester, String code) async {
    final fields = find.byType(TextField);
    expect(fields, findsOneWidget);
    await tester.enterText(fields, code);
    await tester.pump();
  }

  testWidgets('SplashScreen renders logo, tagline, and animated ECG pulse', (
    tester,
  ) async {
    await pumpApp(tester, locale: 'en');

    expect(find.text('Cover and care. Connected.'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.byType(MedicalPulseLine), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('SplashScreen renders Arabic tagline in RTL without errors', (
    tester,
  ) async {
    await pumpApp(tester, locale: 'ar');

    expect(getIt<LocaleService>().localeNotifier.value, const Locale('ar'));
    expect(find.text('تغطية ورعاية. متصلة.'), findsOneWidget);
    expect(find.byType(MedicalPulseLine), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('SplashScreen auto-navigates to SignInScreen after 5 seconds', (
    tester,
  ) async {
    await pumpPastSplash(tester);

    expect(find.byType(SignInScreen), findsOneWidget);
    expect(find.text('Member ID'), findsOneWidget);
    expect(find.text('Emirates ID'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
  });

  testWidgets('SignInScreen switches language and login tabs', (tester) async {
    await pumpPastSplash(tester);

    await tester.tap(find.text('Emirates ID'));
    await tester.pump();
    expect(
      find.text(
        'Enter your Emirates ID to continue. We will send a code to your email',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Email Address'));
    await tester.pump();
    expect(
      find.text(
        'Enter your Email Address to continue. We will send a code to your email',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('عَرَبِيّ'));
    await tester.pumpAndSettle();
    expect(getIt<LocaleService>().localeNotifier.value, const Locale('ar'));
    expect(find.text('متابعة'), findsOneWidget);
  });

  testWidgets('SignIn -> Email OTP -> Phone OTP -> HomeScreen flow', (
    tester,
  ) async {
    await pumpPastSplash(tester);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'SC 1234 5678 90');
    await tester.enterText(fields.at(1), 'Secret123!');

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.byType(OtpVerificationScreen), findsOneWidget);
    expect(find.textContaining('jhxxxx@gmail.com'), findsOneWidget);

    await tester.tap(find.text('Get OTP via Phone +971 985xxxxxxx'));
    await tester.pumpAndSettle();
    expect(find.textContaining('+971 985xxxxxxx'), findsOneWidget);

    await enterOtpDigits(tester, '123456');
    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();

    expect(find.byType(BottomNavigationScreen), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(CustomBottomNavBar), findsOneWidget);
    expect(find.text('Fatima Ahmed'), findsOneWidget);
    expect(find.text('Privilege'), findsOneWidget);
    expect(find.text('Your claims'), findsOneWidget);
    expect(find.text('Talk to a doctor'), findsOneWidget);
    expect(find.text('Providers'), findsOneWidget);
  });

  testWidgets('BottomNavigationScreen switches tabs and opens E-Card sheet', (
    tester,
  ) async {
    await pumpApp(tester, locale: 'en');
    await AppRouter.instance.replaceAll([BottomNavigationRoute()]);
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Dental check-up'), findsOneWidget);

    await tester.tap(find.text('E-Card'));
    await tester.pumpAndSettle();
    expect(find.byType(ECardDialog), findsOneWidget);
    await tester.tapAt(const Offset(10, 10));
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.byType(ECardDialog), findsNothing);
    expect(find.byType(HomeScreen), findsOneWidget);

    await tester.tap(find.text('Claims'));
    await tester.pumpAndSettle();
    expect(
      find.text('Track your submitted reimbursements and pre-approvals.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Providers'));
    await tester.pumpAndSettle();
    expect(
      find.text('Search network hospitals, clinics, and pharmacies near you.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Log out'), findsOneWidget);
  });

  testWidgets('BottomNavigationScreen renders Arabic RTL without overflow', (
    tester,
  ) async {
    await pumpApp(tester, locale: 'ar');
    await AppRouter.instance.replaceAll([BottomNavigationRoute()]);
    await tester.pumpAndSettle();

    expect(find.text('فاطمة أحمد'), findsOneWidget);
    expect(find.text('مطالباتك'), findsOneWidget);
    expect(find.text('تحدث إلى طبيب'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Register Now -> CreateAccount -> Email OTP -> Mobile OTP -> Home',
    (tester) async {
      await pumpPastSplash(tester);

      await tester.tap(find.text('Register Now'));
      await tester.pumpAndSettle();
      expect(find.byType(CreateAccountScreen), findsOneWidget);

      final fields = find.byType(TextField);
      await tester.enterText(fields.at(1), 'SC 9999 0000 11');
      await tester.enterText(fields.at(2), 'member@salama.ae');
      await tester.enterText(fields.at(3), '501234567');
      await tester.tap(fields.at(4));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      await tester.enterText(fields.at(5), 'Pass123!');
      await tester.enterText(fields.at(6), 'Pass123!');

      final captchaFinder = find.text("I'm not a robot");
      await tester.ensureVisible(captchaFinder);
      await tester.tap(captchaFinder);
      await tester.pump(const Duration(milliseconds: 450));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Register'));
      await tester.tap(find.text('Register'));
      await tester.pumpAndSettle();

      expect(find.byType(OtpVerificationScreen), findsOneWidget);
      expect(find.textContaining('member@salama.ae'), findsOneWidget);

      await enterOtpDigits(tester, '654321');
      await tester.tap(find.text('Verify'));
      await tester.pumpAndSettle();

      expect(find.textContaining('+971 501234567'), findsOneWidget);

      await enterOtpDigits(tester, '112233');
      await tester.tap(find.text('Verify'));
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
    },
  );

  testWidgets('Forgot password -> New password -> Success sheet -> SignIn', (
    tester,
  ) async {
    await pumpPastSplash(tester);

    await tester.tap(find.text('Forget Password?'));
    await tester.pumpAndSettle();
    expect(find.byType(OtpVerificationScreen), findsOneWidget);

    await enterOtpDigits(tester, '123456');
    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();

    expect(find.byType(CreateNewPasswordScreen), findsOneWidget);
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'NewPass123!');
    await tester.enterText(fields.at(1), 'NewPass123!');
    await tester.tap(find.text('Reset password'));
    await tester.pumpAndSettle();

    expect(find.text('Back to login'), findsOneWidget);
    await tester.tap(find.text('Back to login'));
    await tester.pumpAndSettle();

    expect(find.byType(SignInScreen), findsOneWidget);
  });

  testWidgets('Get help without signing in navigates to GetHelpScreen', (
    tester,
  ) async {
    await pumpPastSplash(tester);

    final getHelpFinder = find.text('Get help without signing in');
    await tester.ensureVisible(getHelpFinder);
    await tester.pumpAndSettle();
    await tester.tap(getHelpFinder);
    await tester.pumpAndSettle();

    expect(find.byType(GetHelpScreen), findsOneWidget);
    expect(find.text('Call Us - Inside UAE'), findsOneWidget);
    expect(find.text('Call Us - Outside UAE'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
  });

  testWidgets('Error CustomToast appears from top using #8E2432', (
    tester,
  ) async {
    await pumpPastSplash(tester);

    await tester.tap(find.text('Continue'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final toastFinder = find.text('Please fill in this required field.');
    expect(toastFinder, findsOneWidget);
    final toastTop = tester.getTopLeft(toastFinder).dy;
    expect(toastTop, lessThan(140.0));

    final decoratedContainers = find.ancestor(
      of: toastFinder,
      matching: find.byWidgetPredicate((widget) {
        if (widget is Container &&
            widget.foregroundDecoration is BoxDecoration) {
          final border =
              (widget.foregroundDecoration as BoxDecoration).border as Border?;
          return border?.bottom.color == AppColors.red;
        }
        return false;
      }),
    );
    expect(decoratedContainers, findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(toastFinder, findsNothing);
  });
}
