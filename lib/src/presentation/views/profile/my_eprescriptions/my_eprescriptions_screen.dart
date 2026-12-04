import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_segmented_tabs.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_eprescriptions/models/eprescription_models.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_eprescriptions/widgets/drug_details_bottom_sheet.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_eprescriptions/widgets/eprescription_card.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// My ePrescriptions screen accessible from Profile -> My ePrescriptions.
@RoutePage()
class MyEPrescriptionsScreen extends StatefulWidget {
  const MyEPrescriptionsScreen({super.key});

  @override
  State<MyEPrescriptionsScreen> createState() => _MyEPrescriptionsScreenState();
}

class _MyEPrescriptionsScreenState extends State<MyEPrescriptionsScreen> {
  final ValueNotifier<EPrescriptionTab> _selectedTab =
      ValueNotifier<EPrescriptionTab>(EPrescriptionTab.prescriptions);
  final ValueNotifier<List<EPrescriptionItem>> _requests =
      ValueNotifier<List<EPrescriptionItem>>(
        EPrescriptionPresets.initialRequests,
      );

  @override
  void dispose() {
    _selectedTab.dispose();
    _requests.dispose();
    super.dispose();
  }

  Future<void> _openNewRequest() async {
    final created = await context.router.push<EPrescriptionItem?>(
      const NewEPrescriptionRoute(),
    );
    if (created != null && mounted) {
      _requests.value = [created, ..._requests.value];
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: l10n.myEPrescriptionsTitlePrefix,
            titleEmphasis: l10n.myEPrescriptionsTitleEmphasis,
          ),
          Gap(12.dp),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
            child: ValueListenableBuilder<EPrescriptionTab>(
              valueListenable: _selectedTab,
              builder: (context, selectedTab, _) {
                return CustomSegmentedTabs<EPrescriptionTab>(
                  options: [
                    SegmentTabOption(
                      value: EPrescriptionTab.prescriptions,
                      label: l10n.prescriptionsTab,
                    ),
                    SegmentTabOption(
                      value: EPrescriptionTab.referrals,
                      label: l10n.referralsTab,
                    ),
                  ],
                  selectedValue: selectedTab,
                  onChanged: (tab) => _selectedTab.value = tab,
                );
              },
            ),
          ),
          Gap(18.dp),
          Expanded(
            child: Stack(
              children: [
                ListenableBuilder(
                  listenable: Listenable.merge([_selectedTab, _requests]),
                  builder: (context, _) {
                    final items = _requests.value;
                    return IndexedStack(
                      index:
                          _selectedTab.value == EPrescriptionTab.prescriptions
                          ? 0
                          : 1,
                      children: [
                        ListView.separated(
                          padding: EdgeInsetsDirectional.fromSTEB(
                            24.dp,
                            4.dp,
                            24.dp,
                            96.dp + context.bottomSafeArea,
                          ),
                          itemCount: items.length,
                          separatorBuilder: (_, _) => Gap(16.dp),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return EPrescriptionCard(
                              item: item,
                              onDrugsTap: () => DrugDetailsBottomSheet.show(
                                context,
                                drugs: item.drugs,
                              ),
                            );
                          },
                        ),
                        Center(
                          child: Padding(
                            padding: EdgeInsetsDirectional.symmetric(
                              horizontal: 24.dp,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 86.dp,
                                  height: 86.dp,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: colors.cardBg,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: colors.shadowColor.withValues(
                                          alpha: 0.12,
                                        ),
                                        offset: Offset(0, 8.dp),
                                        blurRadius: 24.dp,
                                      ),
                                    ],
                                  ),
                                  child: SvgPicture.asset(
                                    AppImages.icFile,
                                    width: 34.dp,
                                    height: 34.dp,
                                    colorFilter: ColorFilter.mode(
                                      colors.primary,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                                Gap(18.dp),
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: l10n.noReferralsTitlePrefix,
                                        style: AppTypography.light(context)
                                            .copyWith(
                                              fontSize: 22.sp,
                                              height: 1.31,
                                              color: colors.textPrimary,
                                            ),
                                      ),
                                      TextSpan(
                                        text: l10n.noReferralsTitleEmphasis,
                                        style: AppTypography.semiBold(context)
                                            .copyWith(
                                              fontSize: 22.sp,
                                              height: 1.31,
                                              color: colors.textPrimary,
                                            ),
                                      ),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                Gap(4.dp),
                                Text(
                                  l10n.noReferralsSubtitle,
                                  textAlign: TextAlign.center,
                                  style: AppTypography.regular(context)
                                      .copyWith(
                                        fontSize: 12.sp,
                                        height: 18 / 12,
                                        letterSpacing: (-0.036).sp,
                                        color: colors.textSecondary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: ValueListenableBuilder<EPrescriptionTab>(
                    valueListenable: _selectedTab,
                    builder: (context, selectedTab, child) {
                      final isVisible =
                          selectedTab == EPrescriptionTab.prescriptions;
                      return IgnorePointer(
                        ignoring: !isVisible,
                        child: AnimatedSlide(
                          duration: const Duration(milliseconds: 240),
                          curve: Curves.easeOutCubic,
                          offset: isVisible ? Offset.zero : const Offset(0, 1),
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 200),
                            opacity: isVisible ? 1.0 : 0.0,
                            child: child,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsetsDirectional.fromSTEB(
                        24.dp,
                        12.dp,
                        24.dp,
                        12.dp + context.bottomSafeArea,
                      ),
                      decoration: BoxDecoration(
                        color: colors.cardBg,
                        boxShadow: [
                          BoxShadow(
                            color: colors.shadowColor.withValues(alpha: 0.12),
                            offset: Offset(0, -4.dp),
                            blurRadius: 16.dp,
                          ),
                        ],
                      ),
                      child: PrimaryButtonWidget(
                        label: l10n.requestNewMedicineAction,
                        leadingIconAsset: AppImages.icPlus,
                        matchIconDirection: false,
                        onTap: _openNewRequest,
                      ),
                    ),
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
