import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/e_card_dialog.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/membership_card.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_policy/widgets/policy_details_card.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_policy/widgets/what_is_covered_card.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Displays the member's active insurance card, policy details, covered
/// benefits, and policy document downloads.
@RoutePage()
class MyPolicyScreen extends StatefulWidget {
  const MyPolicyScreen({super.key, this.memberName, this.memberId});

  final String? memberName;
  final String? memberId;

  @override
  State<MyPolicyScreen> createState() => _MyPolicyScreenState();
}

class _MyPolicyScreenState extends State<MyPolicyScreen> {
  final ValueNotifier<bool> _isPolicyDetailsExpanded = ValueNotifier<bool>(
    true,
  );
  final ValueNotifier<bool> _isCoverageExpanded = ValueNotifier<bool>(true);

  @override
  void dispose() {
    _isPolicyDetailsExpanded.dispose();
    _isCoverageExpanded.dispose();
    super.dispose();
  }

  void _onDownloadTap(BuildContext context, String documentLabel) {
    CustomToast.show(
      context,
      title: context.l10n.toastDownloadingTitle,
      message: context.l10n.downloadingDocumentMessage(documentLabel),
      type: ToastType.info,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final insurerName = getIt<BrandConfig>().strings.appName
        .resolve(context)
        .toUpperCase();

    final buttonTextStyle = AppTypography.semiBold(context)
        .copyWith(fontSize: 14.sp, height: 20 / 14, color: colors.onPrimary);
    final trimmedName = widget.memberName?.trim();
    final hasMemberName = trimmedName != null && trimmedName.isNotEmpty;
    final firstName = hasMemberName
        ? trimmedName.split(RegExp(r'\s+')).first
        : '';

    return Scaffold(
      backgroundColor: colors.canvasBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: hasMemberName
                ? l10n.memberPolicyTitlePrefix(firstName)
                : l10n.myPolicyTitlePrefix,
            titleEmphasis: hasMemberName
                ? l10n.memberPolicyTitleEmphasis(firstName)
                : l10n.myPolicyTitleEmphasis,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.fromSTEB(
                0,
                26.dp,
                0,
                24.dp + context.bottomSafeArea,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MembershipCard(
                    memberName: hasMemberName
                        ? trimmedName
                        : l10n.homeSampleFullName,
                    memberId: widget.memberId ?? l10n.memberIdHint,
                    validToDate: '31 Dec 2027',
                    tierLabel: l10n.privilegeBadge,
                    onECardTap: () => ECardDialog.show(context),
                  ),
                  Gap(12.dp),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        PolicyDetailsCard(
                          title: l10n.policyDetailsTitle,
                          isExpandedNotifier: _isPolicyDetailsExpanded,
                          rows: [
                            (
                              label: l10n.policyNumberLabel,
                              value: '987 9541 04888',
                              valueWidget: null,
                            ),
                            (
                              label: l10n.memberIdLabel,
                              value: widget.memberId ?? 'SAL-784 784804',
                              valueWidget: null,
                            ),
                            (
                              label: l10n.membershipStatusLabel,
                              value: null,
                              valueWidget: Container(
                                padding: EdgeInsetsDirectional.symmetric(
                                  horizontal: 10.dp,
                                  vertical: 4.dp,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.tealAccent,
                                  borderRadius: BorderRadius.circular(999.dp),
                                ),
                                child: Text(
                                  l10n.statusAssigned,
                                  style: AppTypography.semiBold(context)
                                      .copyWith(
                                        fontSize: 12.sp,
                                        height: 16 / 12,
                                        letterSpacing: (-0.003 * 12).sp,
                                        color: colors.textPrimary,
                                      ),
                                ),
                              ),
                            ),
                            (
                              label: l10n.coverStartedLabel,
                              value: '31 Dec 2026',
                              valueWidget: null,
                            ),
                            (
                              label: l10n.validUntilLabel,
                              value: '3 Jan 2027',
                              valueWidget: null,
                            ),
                            (
                              label: l10n.tierLabel,
                              value: l10n.carePrivilegeTier,
                              valueWidget: null,
                            ),
                            (
                              label: l10n.whereCoveredLabel,
                              value: l10n.uaeAndGcc,
                              valueWidget: null,
                            ),
                            (
                              label: l10n.insurerLabel,
                              value: insurerName,
                              valueWidget: null,
                            ),
                            (
                              label: l10n.yourFamilyLabel,
                              value: l10n.linkedMembersCount(2),
                              valueWidget: null,
                            ),
                          ],
                        ),
                        Gap(12.dp),
                        WhatIsCoveredCard(
                          title: l10n.whatIsCoveredTitle,
                          isExpandedNotifier: _isCoverageExpanded,
                          items: [
                            (label: l10n.coverageInpatient, isCovered: true),
                            (label: l10n.coverageOutpatient, isCovered: true),
                            (
                              label: l10n.coverageEmergencyServices,
                              isCovered: true,
                            ),
                          ],
                        ),
                        Gap(12.dp),
                        PrimaryButtonWidget(
                          label: l10n.downloadTableOfBenefitsAction,
                          minHeight: 40.dp,
                          borderRadius: 99.dp,
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 16.dp,
                            vertical: 8.dp,
                          ),
                          leadingIconAsset: AppImages.icDownload,
                          textStyle: buttonTextStyle,
                          onTap: () => _onDownloadTap(
                            context,
                            l10n.downloadTableOfBenefitsAction,
                          ),
                        ),
                        Gap(10.dp),
                        PrimaryButtonWidget(
                          label: l10n.downloadPolicyDocumentAction,
                          minHeight: 40.dp,
                          borderRadius: 99.dp,
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 16.dp,
                            vertical: 8.dp,
                          ),
                          leadingIconAsset: AppImages.icDownload,
                          textStyle: buttonTextStyle,
                          onTap: () => _onDownloadTap(
                            context,
                            l10n.downloadPolicyDocumentAction,
                          ),
                        ),
                      ],
                    ),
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
