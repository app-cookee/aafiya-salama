import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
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

    final docCategories = [
      (
        category: ClaimDocumentCategory.medicalReport,
        label: l10n.docTabMedicalReport,
      ),
      (
        category: ClaimDocumentCategory.prescription,
        label: l10n.docTabPrescription,
      ),
      (category: ClaimDocumentCategory.receipt, label: l10n.docTabReceipt),
      (
        category: ClaimDocumentCategory.labResults,
        label: l10n.docTabLabResults,
      ),
      (category: ClaimDocumentCategory.other, label: l10n.docTabOther),
    ];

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
        AppCardContainer(
          width: double.infinity,
          padding: EdgeInsets.all(16.dp),
          elevation: CardElevation.low,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.reviewTreatmentReceivedBy,
                style: AppTypography.semiBold(context).copyWith(
                  fontSize: 16.sp,
                  height: 24 / 16,
                  letterSpacing: (-0.048).sp,
                  color: colors.textPrimary,
                ),
              ),
              Gap(16.dp),
              Row(
                children: [
                  Container(
                    width: 44.dp,
                    height: 44.dp,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.paleTeal,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      member?.initials ?? 'FA',
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 14.sp,
                        height: 20 / 14,
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                  Gap(8.dp),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          member?.name ?? '-',
                          style: AppTypography.semiBold(context).copyWith(
                            fontSize: 14.sp,
                            height: 20 / 14,
                            color: colors.textPrimary,
                          ),
                        ),
                        Gap(2.dp),
                        Text(
                          '${member?.relation ?? ''} • ${member?.maskedId ?? ''}',
                          style: AppTypography.regular(context).copyWith(
                            fontSize: 12.sp,
                            height: 18 / 12,
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Gap(12.dp),
        _KeyValueSummaryCard(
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
        _KeyValueSummaryCard(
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
        AppCardContainer(
          width: double.infinity,
          borderRadius: 24.dp,
          elevation: CardElevation.medium,
          child: ValueListenableBuilder<ClaimDocumentCategory>(
            valueListenable: selectedDocTab,
            builder: (context, activeCategory, _) {
              final filteredFiles = uploadedFiles
                  .where((f) => f.category == activeCategory)
                  .toList();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      16.dp,
                      16.dp,
                      16.dp,
                      12.dp,
                    ),
                    child: Text(
                      l10n.reviewDocumentsTitle,
                      style: AppTypography.medium(context).copyWith(
                        fontSize: 16.sp,
                        height: 24 / 16,
                        letterSpacing: (-0.048).sp,
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 16.dp),
                    child: Row(
                      children: List.generate(docCategories.length, (index) {
                        final item = docCategories[index];
                        final isSelected = item.category == activeCategory;
                        return Padding(
                          padding: EdgeInsetsDirectional.only(
                            end: index < docCategories.length - 1 ? 7.dp : 0,
                          ),
                          child: TapScale(
                            onTap: () => selectedDocTab.value = item.category,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 160),
                              constraints: BoxConstraints(minHeight: 36.dp),
                              alignment: Alignment.center,
                              padding: EdgeInsetsDirectional.symmetric(
                                horizontal: 20.dp,
                                vertical: 10.dp,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? colors.primary
                                    : colors.cardBg,
                                borderRadius: BorderRadius.circular(999.dp),
                                border: isSelected
                                    ? null
                                    : Border.all(
                                        color: colors.border,
                                        width: 1.dp,
                                      ),
                              ),
                              child: Text(
                                item.label,
                                style: AppTypography.semiBold(context).copyWith(
                                  fontSize: 12.sp,
                                  height: 16 / 12,
                                  letterSpacing: (-0.036).sp,
                                  color: isSelected
                                      ? colors.onPrimary
                                      : colors.textPrimary,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(16.dp),
                    child: filteredFiles.isEmpty
                        ? Text(
                            '-',
                            style: AppTypography.regular(context).copyWith(
                              fontSize: 14.sp,
                              height: 22 / 14,
                              color: colors.textMuted,
                            ),
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              for (
                                var i = 0;
                                i < filteredFiles.length;
                                i++
                              ) ...[
                                _ReviewDocTile(file: filteredFiles[i]),
                                if (i < filteredFiles.length - 1) Gap(12.dp),
                              ],
                            ],
                          ),
                  ),
                ],
              );
            },
          ),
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
          onPrimaryTap: onSubmit,
        ),
      ],
    );
  }
}

class _KeyValueSummaryCard extends StatelessWidget {
  const _KeyValueSummaryCard({required this.title, required this.rows});

  final String title;
  final List<({String label, String value})> rows;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return AppCardContainer(
      width: double.infinity,
      borderRadius: 24.dp,
      elevation: CardElevation.low,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.all(16.dp),
            child: Text(
              title,
              style: AppTypography.medium(context).copyWith(
                fontSize: 16.sp,
                height: 24 / 16,
                letterSpacing: (-0.048).sp,
                color: colors.textPrimary,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.dp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < rows.length; i++)
                  Container(
                    padding: EdgeInsetsDirectional.symmetric(vertical: 12.dp),
                    decoration: BoxDecoration(
                      border: i < rows.length - 1
                          ? Border(
                              bottom: BorderSide(
                                color: colors.border,
                                width: 1.dp,
                              ),
                            )
                          : null,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(
                            rows[i].label,
                            style: AppTypography.medium(context).copyWith(
                              fontSize: 14.sp,
                              height: 20 / 14,
                              letterSpacing: (-0.042).sp,
                              color: colors.textSecondary,
                            ),
                          ),
                        ),
                        Gap(12.dp),
                        Expanded(
                          flex: 3,
                          child: Text(
                            rows[i].value,
                            textAlign: TextAlign.end,
                            style: AppTypography.semiBold(context).copyWith(
                              fontSize: 14.sp,
                              height: 20 / 14,
                              letterSpacing: (-0.042).sp,
                              color: colors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewDocTile extends StatelessWidget {
  const _ReviewDocTile({required this.file});

  final UploadedClaimFile file;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final fileIconAsset = switch (file.extensionLabel.toUpperCase()) {
      'PDF' => AppImages.icPdfFile,
      'JPG' || 'JPEG' => AppImages.icJpgFile,
      _ => AppImages.icPngFile,
    };

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.dp),
      decoration: BoxDecoration(
        color: colors.cardBg,
        borderRadius: BorderRadius.circular(12.dp),
        border: Border.all(color: colors.border, width: 1.dp),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            fileIconAsset,
            width: 40.dp,
            height: 40.dp,
            fit: BoxFit.contain,
          ),
          Gap(12.dp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  file.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.regular(context).copyWith(
                    fontSize: 14.sp,
                    height: 22 / 14,
                    color: colors.textPrimary,
                  ),
                ),
                Gap(2.dp),
                Text(
                  file.formattedSize,
                  style: AppTypography.medium(context).copyWith(
                    fontSize: 14.sp,
                    height: 20 / 14,
                    letterSpacing: (-0.042).sp,
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
