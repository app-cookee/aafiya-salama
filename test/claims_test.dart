import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/l10n/app_localizations.dart';
import 'package:aafiya_salama/src/presentation/views/claims/approval_details_screen.dart';
import 'package:aafiya_salama/src/presentation/views/claims/claim_details_screen.dart';
import 'package:aafiya_salama/src/presentation/views/claims/claims_screen.dart';
import 'package:aafiya_salama/src/presentation/views/claims/models/claim_models.dart';
import 'package:aafiya_salama/src/presentation/views/claims/widgets/claim_list_card.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/models/submit_claim_form_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

void main() {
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

  ClaimRecord buildRecord({
    ClaimCategoryTab category = ClaimCategoryTab.reimbursement,
  }) {
    return ClaimRecord(
      id: 'CLM-10482',
      title: 'Dental check-up',
      clinicName: 'Family dental clinic',
      summaryAmount: 'AED 500',
      listAmount: 'AED 260',
      receivedDate: '12 Oct 2026',
      dateOfVisit: '04 Oct 2026',
      where: 'Medical Clinic',
      doctor: 'Ahmed',
      amountPaid: 'AED 180',
      amountApproved: 'Not yet decided',
      category: category,
      status: ClaimStatus.inReview,
      iconType: ClaimIconType.medical,
      memberName: 'Aisha Khalid',
      memberInitials: 'AK',
      memberRelation: 'Spouse',
      memberMaskedId: '•••• 8031',
      documents: const [
        UploadedClaimFile(
          id: 'doc-1',
          name: 'Name_of_document.pdf',
          sizeBytes: 204800,
          extensionLabel: 'PDF',
          category: ClaimDocumentCategory.medicalReport,
          status: ClaimUploadStatus.complete,
        ),
      ],
    );
  }

  testWidgets('ClaimsScreen switches tabs and filters cards', (tester) async {
    tester.view.physicalSize = const Size(376 * 3, 812 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(wrapWithApp(const ClaimsScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Submit a claim'), findsOneWidget);
    expect(find.byType(ClaimListCard), findsNWidgets(3));
    expect(find.text('AED 260'), findsNWidgets(3));

    await tester.tap(find.text('Approved').first);
    await tester.pumpAndSettle();
    expect(find.byType(ClaimListCard), findsOneWidget);

    await tester.tap(find.text('All').first);
    await tester.pumpAndSettle();
    expect(find.byType(ClaimListCard), findsNWidgets(3));

    await tester.tap(find.text('Pre-approvals'));
    await tester.pumpAndSettle();
    expect(find.text('Submit a claim'), findsNothing);
    expect(find.text('AED 260'), findsNothing);
    expect(find.byType(ClaimListCard), findsNWidgets(3));
  });

  testWidgets('ClaimDetailsScreen renders claim details and documents', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(376 * 3, 812 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      wrapWithApp(ClaimDetailsScreen(record: buildRecord())),
    );
    await tester.pumpAndSettle();

    expect(find.text('Dental check-up'), findsOneWidget);
    expect(find.text('Aisha Khalid'), findsOneWidget);
    expect(find.text('Reimbursement'), findsOneWidget);
    expect(find.text('Not yet decided'), findsOneWidget);
    expect(find.text('Name_of_document.pdf'), findsOneWidget);
    expect(find.text('Download all documents'), findsOneWidget);
  });

  testWidgets('ApprovalDetailsScreen renders approval details', (tester) async {
    tester.view.physicalSize = const Size(376 * 3, 812 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      wrapWithApp(
        ApprovalDetailsScreen(
          record: buildRecord(category: ClaimCategoryTab.preApprovals),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Dental check-up'), findsOneWidget);
    expect(find.text('Aisha Khalid'), findsOneWidget);
    expect(find.text('Pre-approval'), findsOneWidget);
    expect(find.text('Download approval details'), findsOneWidget);
  });
}
