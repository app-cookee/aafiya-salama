import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/flavors/brands/salama_brand.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/l10n/app_localizations.dart';
import 'package:aafiya_salama/src/presentation/core/utils/document_picker_helper.dart';
import 'package:aafiya_salama/src/presentation/views/notifications/notifications_screen.dart';
import 'package:aafiya_salama/src/presentation/views/profile/enquiries_complaints/add_enquiry_complaint_screen.dart';
import 'package:aafiya_salama/src/presentation/views/profile/enquiries_complaints/enquiries_complaints_screen.dart';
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
      name: 'Supporting_Document.pdf',
      extensionLabel: 'PDF',
      sizeBytes: 420000,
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

  testWidgets('EnquiriesComplaintsScreen renders enquiries and action button', (
    tester,
  ) async {
    await tester.pumpWidget(wrapWithApp(const EnquiriesComplaintsScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Issue with Claim'), findsNWidgets(3));
    expect(find.text('Inreview'), findsNWidgets(2));
    expect(find.text('Resolved'), findsOneWidget);
    expect(find.text('2 Docs'), findsNWidgets(3));
    expect(find.text('Add enquiry/complaint'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'AddEnquiryComplaintScreen validates, attaches doc, and submits',
    (tester) async {
      await tester.pumpWidget(wrapWithApp(const AddEnquiryComplaintScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Submit enquiry/complaint'));
      await tester.pump();
      expect(
        find.text('Please fill in this required field.'),
        findsNWidgets(2),
      );

      await tester.enterText(
        find.widgetWithText(TextField, 'Enter a subject'),
        'Billing Question',
      );
      await tester.enterText(
        find.widgetWithText(
          TextField,
          'Provide details of your complaint or enquiry',
        ),
        'Need clarification on invoice amount.',
      );

      await tester.ensureVisible(find.text('Attach supporting docs'));
      await tester.tap(find.text('Attach supporting docs'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Files'));
      await tester.pumpAndSettle();

      expect(find.text('Supporting_Document.pdf'), findsOneWidget);

      await tester.tap(find.text('Submit enquiry/complaint'));
      await tester.pumpAndSettle();
      expect(find.text('Enquiry Submitted'), findsOneWidget);
      expect(find.text('Done'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'NotificationsScreen filters unread, marks single & all as read',
    (tester) async {
      await tester.pumpWidget(wrapWithApp(const NotificationsScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Notifications'), findsOneWidget);
      expect(find.text('Unread(2)'), findsOneWidget);
      expect(find.text('Today'), findsOneWidget);
      expect(find.text('Previous'), findsOneWidget);
      expect(find.text('Claim Approved'), findsNWidgets(4));

      // Switch to Unread(2) filter -> shows 2 Today unread cards.
      await tester.tap(find.text('Unread(2)'));
      await tester.pumpAndSettle();
      expect(find.text('Claim Approved'), findsNWidgets(2));
      expect(find.text('Previous'), findsNothing);

      // Mark all as read -> switches to empty state under Unread(0).
      await tester.tap(find.text('Mark all as read'));
      await tester.pumpAndSettle();
      expect(find.text('Unread(0)'), findsOneWidget);
      expect(find.text('No notifications'), findsOneWidget);

      // Switch back to All -> shows all 4 read cards.
      await tester.tap(find.text('All'));
      await tester.pumpAndSettle();
      expect(find.text('Claim Approved'), findsNWidgets(4));
      expect(tester.takeException(), isNull);
    },
  );
}
