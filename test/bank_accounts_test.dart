import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/flavors/brands/salama_brand.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/l10n/app_localizations.dart';
import 'package:aafiya_salama/src/presentation/views/profile/bank_accounts/add_bank_account_screen.dart';
import 'package:aafiya_salama/src/presentation/views/profile/bank_accounts/bank_accounts_screen.dart';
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

  testWidgets('BankAccountsScreen renders accounts and deletes one', (
    tester,
  ) async {
    await tester.pumpWidget(wrapWithApp(const BankAccountsScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Saudi National Bank'), findsNWidgets(3));
    expect(find.text('Mohammed Farseen'), findsNWidgets(3));
    expect(find.text('Active'), findsNWidgets(2));
    expect(find.text('Expired'), findsOneWidget);
    expect(find.text('•••• •••• 4821'), findsNWidgets(3));
    expect(find.text('Add bank account'), findsOneWidget);

    await tester.tap(find.byKey(const Key('delete_bank_account_bank_1')));
    await tester.pumpAndSettle();
    expect(find.text('Saudi National Bank'), findsNWidgets(2));
    expect(find.text('Bank account removed'), findsOneWidget);

    expect(tester.takeException(), isNull);
  });

  testWidgets('BankAccountsScreen renders Arabic RTL without overflow', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapWithApp(const BankAccountsScreen(), locale: const Locale('ar')),
    );
    await tester.pumpAndSettle();

    expect(find.text('الحسابات البنكية'), findsOneWidget);
    expect(find.text('إضافة حساب بنكي'), findsOneWidget);
    expect(find.text('نشط'), findsNWidgets(2));
    expect(find.text('منتهي الصلاحية'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'AddBankAccountScreen validates required fields and shows success sheet',
    (tester) async {
      await tester.pumpWidget(wrapWithApp(const AddBankAccountScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Add bank account'), findsOneWidget);
      expect(find.text('United Arab Emirates'), findsOneWidget);
      expect(find.text('AED'), findsOneWidget);

      // Attempt save with empty fields -> shows validation toast.
      await tester.ensureVisible(find.text('Save bank account'));
      await tester.tap(find.text('Save bank account'));
      await tester.pump();
      expect(find.text('Please fill in this required field.'), findsOneWidget);

      // Fill required fields.
      final holderField = find.widgetWithText(
        TextField,
        'Name as it appears on the account',
      );
      await tester.ensureVisible(holderField);
      await tester.enterText(holderField, 'Mohammed Farseen');

      final bankField = find.widgetWithText(TextField, 'Select bank');
      await tester.ensureVisible(bankField);
      await tester.tap(bankField);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Emirates NBD'));
      await tester.pumpAndSettle();

      final branchField = find.widgetWithText(TextField, 'Branch name');
      await tester.ensureVisible(branchField);
      await tester.enterText(branchField, 'Dubai Main');

      final ibanField = find.widgetWithText(
        TextField,
        'AE00 0000 0000 0000 0000 000',
      );
      await tester.ensureVisible(ibanField);
      await tester.enterText(ibanField, 'AE07 0331 2345 6789 0123 4821');

      final accountNoField = find.widgetWithText(
        TextField,
        '0000 0000 0000 000',
      );
      await tester.ensureVisible(accountNoField);
      await tester.enterText(accountNoField, '1234567890124821');

      await tester.ensureVisible(find.text('Save bank account'));
      await tester.tap(find.text('Save bank account'));
      await tester.pumpAndSettle();

      expect(find.text('Bank Account Added Successfully'), findsOneWidget);
      expect(find.text('Done'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
