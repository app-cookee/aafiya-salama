import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// White-label digital insurance membership card displayed on [HomeScreen].
class MembershipCard extends StatelessWidget {
  const MembershipCard({
    super.key,
    required this.memberName,
    required this.memberId,
    required this.validToDate,
    required this.tierLabel,
    required this.onECardTap,
  });

  final String memberName;
  final String memberId;
  final String validToDate;
  final String tierLabel;
  final VoidCallback onECardTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final brandConfig = getIt<BrandConfig>();

    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
      child: AppCardContainer(
        width: double.infinity,
        elevation: CardElevation.medium,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.dp, 16.dp, 16.dp, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    brandConfig.assets.brandLogo,
                    width: 87.dp,
                    height: 32.dp,
                    fit: BoxFit.contain,
                  ),
                  Container(
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: 12.dp,
                      vertical: 4.dp,
                    ),
                    decoration: BoxDecoration(
                      color: colors.accent,
                      borderRadius: BorderRadius.circular(32.dp),
                    ),
                    child: Text(
                      tierLabel,
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 12.sp,
                        height: 16 / 12,
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gap(12.dp),
            SvgPicture.asset(
              AppImages.cardPulseLine,
              width: double.infinity,
              height: 21.dp,
              fit: BoxFit.fill,
            ),
            Gap(12.dp),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.dp, 0, 16.dp, 16.dp),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          memberName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.semiBold(context).copyWith(
                            fontSize: 16.sp,
                            height: 24 / 16,
                            letterSpacing: (-0.048).sp,
                            color: colors.textPrimary,
                          ),
                        ),
                        Gap(2.dp),
                        Text(
                          memberId,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.regular(context).copyWith(
                            fontSize: 12.sp,
                            height: 16 / 12,
                            letterSpacing: (-0.036).sp,
                            color: colors.textSecondary,
                          ),
                        ),
                        Gap(12.dp),
                        Text(
                          l10n.validToPrefix(validToDate),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.regular(context).copyWith(
                            fontSize: 12.sp,
                            height: 16 / 12,
                            letterSpacing: (-0.036).sp,
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(12.dp),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 148.dp),
                    child: TapScale(
                      onTap: onECardTap,
                      child: Container(
                        padding: EdgeInsetsDirectional.symmetric(
                          horizontal: 16.dp,
                          vertical: 8.dp,
                        ),
                        decoration: BoxDecoration(
                          color: colors.primary,
                          borderRadius: BorderRadius.circular(999.dp),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(
                              AppImages.icQrCode,
                              width: 24.dp,
                              height: 24.dp,
                            ),
                            Gap(8.dp),
                            Flexible(
                              child: Text(
                                l10n.eCardAction,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.semiBold(context).copyWith(
                                  fontSize: 16.sp,
                                  height: 24 / 16,
                                  letterSpacing: (-0.048).sp,
                                  color: colors.onPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
