import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/claim_documents_card.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/claim_key_value_card.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/claim_member_card.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_checkbox_tile.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/models/submit_claim_form_data.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/claim_step_actions_row.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Step 4 of Submit a Claim: Review & Submit summary cards + disclaimer.
class ReviewSubmitStep extends StatelessWidget {
  const ReviewSubmitStep({
    super.key,
    required this.member,
    required this.dateOfVisit,
    required this.country,
    required this.careType,
    required this.hospitalName,
    required this.doctorName,
    required this.amountPaid,
    required this.bankCountry,
    required this.accountHolder,
    required this.bankName,
    required this.currency,
    required this.bankBranch,
    required this.iban,
    required this.accountNo,
    required this.swiftCode,
    required this.uploadedFiles,
    required this.selectedDocTab,
    required this.acceptedDisclaimer,
    required this.onReadMoreTap,
    required this.onBack,
    required this.onSubmit,
  });

  final ClaimMemberOption? member;
  final String dateOfVisit;
  final String country;
  final String careType;
  final String hospitalName;
  final String doctorName;
  final String amountPaid;
  final String bankCountry;
  final String accountHolder;
  final String bankName;
  final String currency;
  final String bankBranch;
  final String iban;
  final String accountNo;
  final String swiftCode;
  final List<UploadedClaimFile> uploadedFiles;
  final ValueNotifier<ClaimDocumentCategory> selectedDocTab;
  final ValueNotifier<bool> acceptedDisclaimer;
  final VoidCallback onReadMoreTap;
  final VoidCallback onBack;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.reviewAlmostThereTitle,
          style: AppTypography.semiBold(context).copyWith(
            fontSize: 16.sp,
            height: 24 / 16,
            letterSpacing: (-0.048).sp,
            color: colors.textPrimary,
          ),
        ),
        Gap(4.dp),
        Text(
          l10n.reviewAlmostThereSubtitle,
          style: AppTypography.regular(context).copyWith(
            fontSize: 12.sp,
            height: 18 / 12,
            letterSpacing: (-0.036).sp,
            color: colors.textSecondary,
          ),
        ),
        Gap(12.dp),
        ClaimMemberCard(
          title: l10n.reviewTreatmentReceivedBy,
          initials: member?.initials ?? 'FA',
          name: member?.name ?? '-',
          subtitle: '${member?.relation ?? ''} • ${member?.maskedId ?? ''}',
          avatarBackgroundColor: colors.paleTeal,
          avatarTextColor: colors.textPrimary,
          titleStyle: AppTypography.semiBold(context).copyWith(
            fontSize: 16.sp,
            height: 24 / 16,
            letterSpacing: (-0.048).sp,
            color: colors.textPrimary,
          ),
        ),
        Gap(12.dp),
        ClaimKeyValueCard(
          title: l10n.claimStepDetails,
          rows: [
            (label: l10n.reviewDateOfVisit, value: dateOfVisit),
            (label: l10n.claimCountryLabel, value: country),
            (label: l10n.reviewBenefit, value: careType),
            (label: l10n.reviewWhere, value: hospitalName),
            (label: l10n.reviewDoctor, value: doctorName),
            (label: l10n.reviewAmountPaid, value: '$currency $amountPaid'),
          ],
        ),
        Gap(12.dp),
        ClaimKeyValueCard(
          title: l10n.claimStepBankDetails,
          rows: [
            (label: l10n.claimCountryLabel, value: bankCountry),
            (label: l10n.reviewAccountHolder, value: accountHolder),
            (label: l10n.bankNameLabel, value: bankName),
            (label: l10n.currencyLabel, value: currency),
            (label: l10n.reviewBankBranch, value: bankBranch),
            (label: l10n.ibanLabel, value: iban),
            (label: l10n.accountNoFieldLabel, value: accountNo),
            if (swiftCode.isNotEmpty)
              (label: l10n.swiftCodeLabel, value: swiftCode),
          ],
        ),
        Gap(12.dp),
        ClaimDocumentsCard(
          uploadedFiles: uploadedFiles,
          selectedDocTab: selectedDocTab,
        ),
        Gap(16.dp),
        ValueListenableBuilder<bool>(
          valueListenable: acceptedDisclaimer,
          builder: (context, accepted, _) {
            return CustomCheckboxTile(
              value: accepted,
              onChanged: (val) => acceptedDisclaimer.value = val,
              labelWidget: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.reviewDisclaimerPrefix,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.regular(context).copyWith(
                        fontSize: 14.sp,
                        height: 20 / 14,
                        color: colors.textSecondary,
                      ),
                    ),
                  ),
                  Gap(8.dp),
                  TapScale(
                    onTap: onReadMoreTap,
                    child: Text(
                      l10n.readMoreAction,
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 14.sp,
                        height: 20 / 14,
                        color: colors.textPrimary,
                        decoration: TextDecoration.underline,
                        decorationColor: colors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        Gap(16.dp),
        ClaimStepActionsRow(
          onBack: onBack,
          primaryLabel: l10n.submitClaimAction,
          primaryLeadingIconAsset: AppImages.icCheck,
          matchPrimaryIconDirection: false,
          onPrimaryTap: onSubmit,
        ),
      ],
    );
  }
}
