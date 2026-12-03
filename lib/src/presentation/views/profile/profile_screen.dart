import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/profile/widgets/profile_details_card.dart';
import 'package:aafiya_salama/src/presentation/views/profile/widgets/profile_identity_header.dart';
import 'package:aafiya_salama/src/presentation/views/profile/widgets/profile_menu_card.dart';
import 'package:aafiya_salama/src/presentation/views/profile/widgets/profile_settings_sheet.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Profile tab body inside [BottomNavigationScreen].
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.onSignOut});

  final VoidCallback onSignOut;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ValueNotifier<bool> _showDetails = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _showDetails.dispose();
    super.dispose();
  }

  void _showComingSoon(BuildContext context, String feature) {
    CustomToast.show(context, message: context.l10n.profileComingSoon(feature));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final aboutCareTitle = getIt<BrandConfig>().strings.aboutCareTitle.resolve(
      context,
    );

    final menuItems = [
      ProfileMenuItem(
        label: l10n.profileMyFamily,
        iconAsset: AppImages.icFamily,
        onTap: () => _showComingSoon(context, l10n.profileMyFamily),
      ),
      ProfileMenuItem(
        label: l10n.profileMyPolicy,
        iconAsset: AppImages.icHeart,
        onTap: () => _showComingSoon(context, l10n.profileMyPolicy),
      ),
      ProfileMenuItem(
        label: l10n.profileBankAccounts,
        iconAsset: AppImages.icBank,
        onTap: () => _showComingSoon(context, l10n.profileBankAccounts),
      ),
      ProfileMenuItem(
        label: l10n.profileDownloadCenter,
        iconAsset: AppImages.icDownloadCenter,
        onTap: () => _showComingSoon(context, l10n.profileDownloadCenter),
      ),
      ProfileMenuItem(
        label: l10n.profileMyEPrescriptions,
        iconAsset: AppImages.icEPrescription,
        onTap: () => _showComingSoon(context, l10n.profileMyEPrescriptions),
      ),
      ProfileMenuItem(
        label: l10n.profileEnquiriesComplaints,
        iconAsset: AppImages.icEnquiries,
        onTap: () => _showComingSoon(context, l10n.profileEnquiriesComplaints),
      ),
      ProfileMenuItem(
        label: l10n.profileContactUs,
        iconAsset: AppImages.icContactUs,
        onTap: () => context.router.push(const GetHelpRoute()),
      ),
      ProfileMenuItem(
        label: aboutCareTitle,
        iconAsset: AppImages.icAboutCare,
        onTap: () => _showComingSoon(context, aboutCareTitle),
      ),
      ProfileMenuItem(
        label: l10n.profileLogOut,
        iconAsset: AppImages.icLogout,
        isDestructive: true,
        onTap: widget.onSignOut,
      ),
    ];

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Gap(6.h),
            CustomPageHeader(
              showBackButton: false,
              titlePrefix: l10n.profileHeaderTitle,
              titleEmphasis: '',
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                2.dp,
                24.dp,
                16.dp,
              ),
              trailing: TapScale(
                key: const Key('profile_settings_button'),
                onTap: () => showProfileSettingsSheet(context),
                child: Container(
                  width: 42.dp,
                  height: 42.dp,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.cardBg,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: colors.shadowColor.withValues(alpha: 0.12),
                        offset: Offset(0, 10.5.dp),
                        blurRadius: 31.5.dp,
                      ),
                    ],
                  ),
                  child: SvgPicture.asset(
                    AppImages.icSettings,
                    width: 21.dp,
                    height: 21.dp,
                    colorFilter: ColorFilter.mode(
                      colors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 16.dp),
              child: Column(
                children: [
                  Gap(12.dp),
                  ProfileIdentityHeader(
                    initials: l10n.homeSampleInitials,
                    fullName: l10n.homeSampleFullName,
                    memberNumber: l10n.profileMemberNumber,
                  ),
                  Gap(20.dp),
                  ValueListenableBuilder<bool>(
                    valueListenable: _showDetails,
                    builder: (context, showDetails, _) {
                      return ProfileDetailsCard(
                        showDetails: showDetails,
                        onToggleDetails: () {
                          _showDetails.value = !_showDetails.value;
                        },
                      );
                    },
                  ),
                  Gap(20.dp),
                  ProfileMenuCard(items: menuItems),
                ],
              ),
            ),
            Gap(110.dp + context.bottomSafeArea),
          ],
        ),
      ),
    );
  }
}
