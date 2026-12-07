import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_family/models/family_member_item.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_family/widgets/family_member_card.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Displays linked family members accessible from Profile -> My Family.
@RoutePage()
class MyFamilyScreen extends StatelessWidget {
  const MyFamilyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    const members = FamilyMemberPresets.members;

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: l10n.myFamilyTitlePrefix,
            titleEmphasis: l10n.myFamilyTitleEmphasis,
          ),
          Gap(12.dp),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                4.dp,
                24.dp,
                12.dp + context.bottomSafeArea,
              ),
              itemCount: members.length,
              separatorBuilder: (_, _) => Gap(12.dp),
              itemBuilder: (context, index) {
                final member = members[index];
                return FamilyMemberCard(
                  member: member,
                  onTap: () => context.router.push(
                    MyPolicyRoute(
                      memberName: member.name,
                      memberId: member.memberId,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
