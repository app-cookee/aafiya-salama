import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/views/claims/models/claim_models.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/claim_status_card.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/models/submit_claim_form_data.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/claims_section.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/e_card_dialog.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/home_header.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/home_quick_actions.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/membership_card.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/talk_to_doctor_banner.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Home tab screen rendered inside [BottomNavigationScreen].
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onViewAllClaims,
    required this.onFindCare,
    required this.onProfileTap,
  });

  final VoidCallback onViewAllClaims;
  final VoidCallback onFindCare;
  final VoidCallback onProfileTap;

  void _showFeatureNotice(BuildContext context, String label) {
    final cleanLabel = label.replaceAll('\n', ' ');
    CustomToast.show(
      context,
      message: context.l10n.comingSoonMessage(cleanLabel),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    final claims = [
      ClaimSummaryItem(
        title: l10n.claimDentalCheckup,
        claimId: 'CLM-10482',
        amount: 'AED 500',
        receivedDate: '12 Oct 2026',
      ),
      ClaimSummaryItem(
        title: l10n.claimMedicalConsultation,
        claimId: 'CLM-10482',
        amount: 'AED 500',
        receivedDate: '12 Oct 2026',
      ),
    ];

    return Scaffold(
      backgroundColor: colors.canvasBg,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Gap(6.h),
            HomeHeader(
              firstName: l10n.homeSampleFirstName,
              initials: l10n.homeSampleInitials,
              unreadCount: 2,
              onAvatarTap: onProfileTap,
              onNotificationsTap: () =>
                  _showFeatureNotice(context, l10n.notificationsTitle),
            ),
            Gap(16.dp),
            MembershipCard(
              memberName: l10n.homeSampleFullName,
              memberId: l10n.memberIdHint,
              validToDate: '31 Dec 2027',
              tierLabel: l10n.privilegeBadge,
              onECardTap: () => ECardDialog.show(context),
            ),
            HomeQuickActions(
              onFindCareTap: onFindCare,
              onSubmitClaimTap: () =>
                  context.router.push(const SubmitClaimRoute()),
              onYourPolicyTap: () =>
                  _showFeatureNotice(context, l10n.quickActionYourPolicy),
              onTalkToDoctorTap: () =>
                  _showFeatureNotice(context, l10n.quickActionTalkToDoctor),
            ),
            ClaimsSection(
              claims: claims,
              onViewAllTap: onViewAllClaims,
              onClaimTap: (item) => context.router.push(
                ClaimDetailsRoute(
                  record: ClaimRecord(
                    id: item.claimId,
                    title: item.title,
                    clinicName: l10n.sampleClinicName,
                    summaryAmount: item.amount,
                    listAmount: 'AED 260',
                    receivedDate: item.receivedDate,
                    dateOfVisit: '04 Oct 2026',
                    where: l10n.sampleHospitalName,
                    doctor: l10n.sampleDoctorShortName,
                    amountPaid: 'AED 180',
                    amountApproved: l10n.claimNotYetDecided,
                    category: ClaimCategoryTab.reimbursement,
                    status: ClaimStatus.inReview,
                    iconType: ClaimIconType.medical,
                    memberName: l10n.sampleMemberSpouseName,
                    memberInitials: 'AK',
                    memberRelation: l10n.sampleMemberSpouseRelation,
                    memberMaskedId: '•••• 8031',
                    documents: const [
                      UploadedClaimFile(
                        id: 'home-doc-1',
                        name: 'Name_of_document.pdf',
                        sizeBytes: 204800,
                        extensionLabel: 'PDF',
                        category: ClaimDocumentCategory.medicalReport,
                        status: ClaimUploadStatus.complete,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            TalkToDoctorBanner(
              onCallNowTap: () =>
                  _showFeatureNotice(context, l10n.talkToADoctorTitle),
            ),
            Gap(110.dp + context.bottomSafeArea),
          ],
        ),
      ),
    );
  }
}
