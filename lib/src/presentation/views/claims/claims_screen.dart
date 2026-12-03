import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_segmented_tabs.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/views/claims/models/claim_models.dart';
import 'package:aafiya_salama/src/presentation/views/claims/widgets/claim_filter_chips.dart';
import 'package:aafiya_salama/src/presentation/views/claims/widgets/claim_list_card.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/models/submit_claim_form_data.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Claims & Pre-approvals tab body inside [BottomNavigationScreen].
class ClaimsScreen extends StatefulWidget {
  const ClaimsScreen({super.key});

  @override
  State<ClaimsScreen> createState() => _ClaimsScreenState();
}

class _ClaimsScreenState extends State<ClaimsScreen> {
  final ValueNotifier<ClaimCategoryTab> _selectedTab = ValueNotifier(
    ClaimCategoryTab.reimbursement,
  );
  final ValueNotifier<ClaimFilter> _selectedFilter = ValueNotifier(
    ClaimFilter.all,
  );

  @override
  void dispose() {
    _selectedTab.dispose();
    _selectedFilter.dispose();
    super.dispose();
  }

  List<ClaimRecord> _buildSampleRecords(BuildContext context) {
    final l10n = context.l10n;
    const sampleDocs = [
      UploadedClaimFile(
        id: 'doc-1',
        name: 'Name_of_document.pdf',
        sizeBytes: 204800,
        extensionLabel: 'PDF',
        category: ClaimDocumentCategory.medicalReport,
        status: ClaimUploadStatus.complete,
      ),
      UploadedClaimFile(
        id: 'doc-2',
        name: 'Name_of_document.pdf',
        sizeBytes: 204800,
        extensionLabel: 'PDF',
        category: ClaimDocumentCategory.medicalReport,
        status: ClaimUploadStatus.complete,
      ),
      UploadedClaimFile(
        id: 'doc-3',
        name: 'Name_of_document.pdf',
        sizeBytes: 204800,
        extensionLabel: 'PDF',
        category: ClaimDocumentCategory.medicalReport,
        status: ClaimUploadStatus.complete,
      ),
      UploadedClaimFile(
        id: 'doc-4',
        name: 'Prescription_note.pdf',
        sizeBytes: 153600,
        extensionLabel: 'PDF',
        category: ClaimDocumentCategory.prescription,
        status: ClaimUploadStatus.complete,
      ),
      UploadedClaimFile(
        id: 'doc-5',
        name: 'Clinic_receipt.pdf',
        sizeBytes: 128000,
        extensionLabel: 'PDF',
        category: ClaimDocumentCategory.receipt,
        status: ClaimUploadStatus.complete,
      ),
    ];

    const statuses = [
      (status: ClaimStatus.inReview, icon: ClaimIconType.medical),
      (status: ClaimStatus.declined, icon: ClaimIconType.dental),
      (status: ClaimStatus.approved, icon: ClaimIconType.optical),
    ];

    return [
      for (final tab in ClaimCategoryTab.values)
        for (final entry in statuses)
          ClaimRecord(
            id: 'CLM-10482',
            title: l10n.claimDentalCheckup,
            clinicName: l10n.sampleClinicName,
            summaryAmount: 'AED 500',
            listAmount: 'AED 260',
            receivedDate: '12 Oct 2026',
            dateOfVisit: '04 Oct 2026',
            where: l10n.sampleHospitalName,
            doctor: l10n.sampleDoctorShortName,
            amountPaid: 'AED 180',
            amountApproved: entry.status == ClaimStatus.approved
                ? 'AED 500'
                : l10n.claimNotYetDecided,
            category: tab,
            status: entry.status,
            iconType: entry.icon,
            memberName: l10n.sampleMemberSpouseName,
            memberInitials: 'AK',
            memberRelation: l10n.sampleMemberSpouseRelation,
            memberMaskedId: '•••• 8031',
            documents: sampleDocs,
          ),
    ];
  }

  List<ClaimRecord> _filterRecords(
    List<ClaimRecord> records,
    ClaimCategoryTab tab,
    ClaimFilter filter,
  ) {
    return records.where((record) {
      if (record.category != tab) return false;
      return switch (filter) {
        ClaimFilter.all => true,
        ClaimFilter.inReview => record.status == ClaimStatus.inReview,
        ClaimFilter.approved => record.status == ClaimStatus.approved,
        ClaimFilter.declined => record.status == ClaimStatus.declined,
      };
    }).toList();
  }

  void _openDetails(BuildContext context, ClaimRecord record) {
    if (record.category == ClaimCategoryTab.reimbursement) {
      context.router.push(ClaimDetailsRoute(record: record));
    } else {
      context.router.push(ApprovalDetailsRoute(record: record));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final allRecords = _buildSampleRecords(context);

    return Scaffold(
      backgroundColor: colors.canvasBg,
      body: ValueListenableBuilder<ClaimCategoryTab>(
        valueListenable: _selectedTab,
        builder: (context, activeTab, _) {
          final isReimbursement = activeTab == ClaimCategoryTab.reimbursement;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Gap(6.h),
                CustomPageHeader(
                  showBackButton: false,
                  titlePrefix: l10n.claimsHeaderPrefix,
                  titleEmphasis: isReimbursement
                      ? l10n.claimsHeaderClaimsEmphasis
                      : l10n.claimsHeaderPreApprovalsEmphasis,
                  padding: EdgeInsetsDirectional.fromSTEB(
                    24.dp,
                    2.dp,
                    24.dp,
                    32.dp,
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
                  child: CustomSegmentedTabs<ClaimCategoryTab>(
                    options: [
                      SegmentTabOption(
                        value: ClaimCategoryTab.reimbursement,
                        label: l10n.claimsTabReimbursement,
                      ),
                      SegmentTabOption(
                        value: ClaimCategoryTab.preApprovals,
                        label: l10n.claimsTabPreApprovals,
                      ),
                    ],
                    selectedValue: activeTab,
                    onChanged: (tab) => _selectedTab.value = tab,
                  ),
                ),
                Gap(19.dp),
                ValueListenableBuilder<ClaimFilter>(
                  valueListenable: _selectedFilter,
                  builder: (context, activeFilter, _) {
                    final visibleRecords = _filterRecords(
                      allRecords,
                      activeTab,
                      activeFilter,
                    );

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClaimFilterChips(
                          selectedFilter: activeFilter,
                          onChanged: (filter) => _selectedFilter.value = filter,
                        ),
                        if (isReimbursement) ...[
                          Gap(16.dp),
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(
                              horizontal: 24.dp,
                            ),
                            child: PrimaryButtonWidget(
                              label: l10n.submitAClaimAction,
                              minHeight: 44.dp,
                              leadingIconAsset: AppImages.icPlus,
                              onTap: () =>
                                  context.router.push(const SubmitClaimRoute()),
                            ),
                          ),
                        ],
                        Gap(16.dp),
                        Padding(
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 24.dp,
                          ),
                          child: visibleRecords.isEmpty
                              ? Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 32.dp,
                                  ),
                                  child: Text(
                                    l10n.claimsEmptyMessage,
                                    textAlign: TextAlign.center,
                                    style: AppTypography.regular(context)
                                        .copyWith(
                                          fontSize: 14.sp,
                                          height: 20 / 14,
                                          color: colors.textSecondary,
                                        ),
                                  ),
                                )
                              : Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    for (
                                      var i = 0;
                                      i < visibleRecords.length;
                                      i++
                                    ) ...[
                                      ClaimListCard(
                                        record: visibleRecords[i],
                                        onTap: () => _openDetails(
                                          context,
                                          visibleRecords[i],
                                        ),
                                      ),
                                      if (i < visibleRecords.length - 1)
                                        Gap(12.dp),
                                    ],
                                  ],
                                ),
                        ),
                      ],
                    );
                  },
                ),
                Gap(110.dp + context.bottomSafeArea),
              ],
            ),
          );
        },
      ),
    );
  }
}
