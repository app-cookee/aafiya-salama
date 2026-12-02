import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/claim_status_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Claims section header with top divider and horizontal carousel of claim cards.
class ClaimsSection extends StatelessWidget {
  const ClaimsSection({
    super.key,
    required this.claims,
    required this.onViewAllTap,
    required this.onClaimTap,
  });

  final List<ClaimSummaryItem> claims;
  final VoidCallback onViewAllTap;
  final ValueChanged<ClaimSummaryItem> onClaimTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsetsDirectional.fromSTEB(24.dp, 22.dp, 24.dp, 18.dp),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: colors.border, width: 1.dp),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  l10n.yourClaimsTitle,
                  style: AppTypography.semiBold(context).copyWith(
                    fontSize: 16.sp,
                    height: 20 / 16,
                    letterSpacing: (-0.048).sp,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              TapScale(
                onTap: onViewAllTap,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.viewAllAction,
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 16.sp,
                        height: 20 / 16,
                        letterSpacing: (-0.048).sp,
                        color: colors.primaryAccent,
                      ),
                    ),
                    Gap(2.dp),
                    SvgPicture.asset(
                      AppImages.icChevronRightAccent,
                      width: 24.dp,
                      height: 24.dp,
                      matchTextDirection: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(claims.length, (index) {
              final item = claims[index];
              return Padding(
                padding: EdgeInsetsDirectional.only(
                  end: index == claims.length - 1 ? 0 : 16.dp,
                ),
                child: ClaimStatusCard(
                  item: item,
                  width: 270.dp,
                  onTap: () => onClaimTap(item),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
