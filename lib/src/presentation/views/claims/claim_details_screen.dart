import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/claim_documents_card.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/claim_key_value_card.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/claim_member_card.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/claim_status_badge.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/views/claims/models/claim_models.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/claim_status_card.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/models/submit_claim_form_data.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Detail view for a Reimbursement claim.
@RoutePage()
class ClaimDetailsScreen extends StatefulWidget {
  const ClaimDetailsScreen({super.key, required this.record});

  final ClaimRecord record;

  @override
  State<ClaimDetailsScreen> createState() => _ClaimDetailsScreenState();
}

class _ClaimDetailsScreenState extends State<ClaimDetailsScreen> {
  final ValueNotifier<ClaimDocumentCategory> _selectedDocTab = ValueNotifier(
    ClaimDocumentCategory.medicalReport,
  );

  @override
  void dispose() {
    _selectedDocTab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final record = widget.record;

    return Scaffold(
      backgroundColor: colors.canvasBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: l10n.claimDetailsPrefix,
            titleEmphasis: l10n.detailsEmphasis,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                30.dp,
                24.dp,
                24.dp + context.bottomSafeArea,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClaimStatusCard(
                    item: ClaimSummaryItem(
                      title: record.title,
                      claimId: record.id,
                      amount: record.summaryAmount,
                      receivedDate: record.receivedDate,
                    ),
                    trailing: ClaimStatusBadge(status: record.status),
                  ),
                  Gap(12.dp),
                  ClaimMemberCard(
                    title: l10n.claimMemberTitle,
                    initials: record.memberInitials,
                    name: record.memberName,
                    subtitle:
                        '${record.memberRelation} · ${record.memberMaskedId}',
                  ),
                  Gap(12.dp),
                  ClaimKeyValueCard(
                    title: l10n.claimDetailsCardTitle,
                    showBottomBorderOnLastRow: true,
                    rows: [
                      (
                        label: l10n.claimTypeLabel,
                        value: l10n.claimsTabReimbursement,
                      ),
                      (
                        label: l10n.reviewDateOfVisit,
                        value: record.dateOfVisit,
                      ),
                      (label: l10n.reviewWhere, value: record.where),
                      (label: l10n.reviewDoctor, value: record.doctor),
                      (label: l10n.reviewAmountPaid, value: record.amountPaid),
                      (
                        label: l10n.claimAmountApprovedLabel,
                        value: record.amountApproved,
                      ),
                    ],
                  ),
                  Gap(12.dp),
                  ClaimDocumentsCard(
                    uploadedFiles: record.documents,
                    selectedDocTab: _selectedDocTab,
                    onDownloadTap: (_) {},
                  ),
                  Gap(12.dp),
                  PrimaryButtonWidget(
                    label: l10n.downloadAllDocumentsAction,
                    minHeight: 44.dp,
                    leadingIconAsset: AppImages.icDownload,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
