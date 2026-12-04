import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/views/profile/enquiries_complaints/models/enquiry_complaint_item.dart';
import 'package:aafiya_salama/src/presentation/views/profile/enquiries_complaints/widgets/enquiry_complaint_card.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Lists the user's submitted enquiries and complaints with an action to add one.
@RoutePage()
class EnquiriesComplaintsScreen extends StatefulWidget {
  const EnquiriesComplaintsScreen({super.key});

  @override
  State<EnquiriesComplaintsScreen> createState() =>
      _EnquiriesComplaintsScreenState();
}

class _EnquiriesComplaintsScreenState extends State<EnquiriesComplaintsScreen> {
  final ValueNotifier<List<EnquiryComplaintItem>> _items =
      ValueNotifier<List<EnquiryComplaintItem>>([]);
  bool _seeded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_seeded) return;
    _seeded = true;
    final l10n = context.l10n;
    _items.value = [
      EnquiryComplaintItem(
        id: 'enq-1',
        title: l10n.sampleEnquiryTitle,
        description: l10n.sampleEnquiryDescription,
        docsCount: 2,
        dateLabel: '12 Oct 2026',
        status: EnquiryComplaintStatus.inReview,
      ),
      EnquiryComplaintItem(
        id: 'enq-2',
        title: l10n.sampleEnquiryTitle,
        description: l10n.sampleEnquiryDescription,
        docsCount: 2,
        dateLabel: '12 Oct 2026',
        status: EnquiryComplaintStatus.resolved,
      ),
      EnquiryComplaintItem(
        id: 'enq-3',
        title: l10n.sampleEnquiryTitle,
        description: l10n.sampleEnquiryDescription,
        docsCount: 2,
        dateLabel: '12 Oct 2026',
        status: EnquiryComplaintStatus.inReview,
      ),
    ];
  }

  @override
  void dispose() {
    _items.dispose();
    super.dispose();
  }

  Future<void> _onAddPressed() async {
    final created = await context.router.push<EnquiryComplaintItem>(
      const AddEnquiryComplaintRoute(),
    );
    if (created != null && mounted) {
      _items.value = [created, ..._items.value];
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: Column(
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: l10n.enquiriesComplaintsTitlePrefix,
            titleEmphasis: l10n.enquiriesComplaintsTitleEmphasis,
            padding: EdgeInsetsDirectional.fromSTEB(24.dp, 0, 24.dp, 12.dp),
          ),
          Expanded(
            child: ValueListenableBuilder<List<EnquiryComplaintItem>>(
              valueListenable: _items,
              builder: (context, items, _) {
                if (items.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 32.dp,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 72.dp,
                            height: 72.dp,
                            decoration: BoxDecoration(
                              color: colors.subtleSurface,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: SvgPicture.asset(
                              AppImages.icMessageChatCircle,
                              width: 32.dp,
                              height: 32.dp,
                              colorFilter: ColorFilter.mode(
                                colors.primary,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                          Gap(16.dp),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: l10n.noEnquiriesTitlePrefix,
                                  style: AppTypography.light(context).copyWith(
                                    fontSize: 18.sp,
                                    color: colors.textPrimary,
                                  ),
                                ),
                                TextSpan(
                                  text: l10n.noEnquiriesTitleEmphasis,
                                  style: AppTypography.semiBold(context)
                                      .copyWith(
                                        fontSize: 18.sp,
                                        color: colors.textPrimary,
                                      ),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Gap(6.dp),
                          Text(
                            l10n.noEnquiriesSubtitle,
                            textAlign: TextAlign.center,
                            style: AppTypography.regular(context).copyWith(
                              fontSize: 13.sp,
                              color: colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    24.dp,
                    4.dp,
                    24.dp,
                    24.dp,
                  ),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => Gap(16.dp),
                  itemBuilder: (context, index) =>
                      EnquiryComplaintCard(item: items[index]),
                );
              },
            ),
          ),
          Container(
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
              label: l10n.addEnquiryComplaintAction,
              leadingIconAsset: AppImages.icPlus,
              matchIconDirection: false,
              onTap: _onAddPressed,
            ),
          ),
        ],
      ),
    );
  }
}
