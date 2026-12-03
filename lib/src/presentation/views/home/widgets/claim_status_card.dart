import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Presentation model for a claim card in the Home carousel and Claims list.
@immutable
class ClaimSummaryItem {
  const ClaimSummaryItem({
    required this.title,
    required this.claimId,
    required this.amount,
    required this.receivedDate,
  });

  final String title;
  final String claimId;
  final String amount;
  final String receivedDate;
}

/// Claim progress card displaying summary metadata and a 3-step status stepper.
class ClaimStatusCard extends StatelessWidget {
  const ClaimStatusCard({
    super.key,
    required this.item,
    this.onTap,
    this.width,
    this.trailing,
  });

  final ClaimSummaryItem item;
  final VoidCallback? onTap;
  final double? width;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return AppCardContainer(
      width: width,
      borderRadius: 16.dp,
      borderColor: colors.cardBorder,
      elevation: CardElevation.none,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.dp, 16.dp, 16.dp, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.semiBold(context).copyWith(
                          fontSize: 16.sp,
                          height: 1.2,
                          letterSpacing: (-0.048).sp,
                          color: colors.textPrimary,
                        ),
                      ),
                      Gap(6.dp),
                      Text(
                        l10n.claimSummaryFormat(item.claimId, item.amount),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.regular(context).copyWith(
                          fontSize: 12.sp,
                          height: 1.2,
                          letterSpacing: (-0.036).sp,
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(8.dp),
                trailing ??
                    SvgPicture.asset(
                      AppImages.icChevronRightMuted,
                      width: 24.dp,
                      height: 24.dp,
                      matchTextDirection: true,
                    ),
              ],
            ),
          ),
          Gap(16.dp),
          Container(
            color: colors.subtleSurface,
            padding: EdgeInsets.symmetric(vertical: 12.dp),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final stepWidth = constraints.maxWidth / 3;
                final connectorWidth = (stepWidth - 28.dp).clamp(
                  20.dp,
                  stepWidth,
                );

                return Stack(
                  children: [
                    PositionedDirectional(
                      top: 9.5.dp,
                      start: stepWidth * 0.5 + 14.dp,
                      width: connectorWidth,
                      child: SvgPicture.asset(
                        AppImages.icClaimLineActive,
                        height: 1.dp,
                        fit: BoxFit.fill,
                      ),
                    ),
                    PositionedDirectional(
                      top: 9.5.dp,
                      start: stepWidth * 1.5 + 14.dp,
                      width: connectorWidth,
                      child: SvgPicture.asset(
                        AppImages.icClaimLineInactive,
                        height: 1.dp,
                        fit: BoxFit.fill,
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _ClaimStepColumn(
                            indicator: Container(
                              width: 20.dp,
                              height: 20.dp,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: colors.primary,
                              ),
                              alignment: Alignment.center,
                              child: SvgPicture.asset(
                                AppImages.icClaimCheck,
                                width: 12.dp,
                                height: 12.dp,
                              ),
                            ),
                            label: l10n.claimStepReceived,
                            subtitle: item.receivedDate,
                            labelColor: colors.textPrimary,
                          ),
                        ),
                        Expanded(
                          child: _ClaimStepColumn(
                            indicator: Container(
                              width: 20.dp,
                              height: 20.dp,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: colors.tealAccent,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '2',
                                style: AppTypography.medium(context).copyWith(
                                  fontSize: 11.sp,
                                  height: 16 / 11,
                                  letterSpacing: (-0.033).sp,
                                  color: colors.textPrimary,
                                ),
                              ),
                            ),
                            label: l10n.claimStepInReview,
                            subtitle: l10n.claimStepCurrent,
                            labelColor: colors.textPrimary,
                            highlightLabel: true,
                          ),
                        ),
                        Expanded(
                          child: _ClaimStepColumn(
                            indicator: Container(
                              width: 20.dp,
                              height: 20.dp,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: colors.disabledSurface,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '3',
                                style: AppTypography.medium(context).copyWith(
                                  fontSize: 11.sp,
                                  height: 16 / 11,
                                  letterSpacing: (-0.033).sp,
                                  color: colors.textSecondary,
                                ),
                              ),
                            ),
                            label: l10n.claimStepDecision,
                            subtitle: l10n.claimStepPending,
                            labelColor: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ClaimStepColumn extends StatelessWidget {
  const _ClaimStepColumn({
    required this.indicator,
    required this.label,
    required this.subtitle,
    required this.labelColor,
    this.highlightLabel = false,
  });

  final Widget indicator;
  final String label;
  final String subtitle;
  final Color labelColor;
  final bool highlightLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        indicator,
        Gap(6.dp),
        Container(
          padding: highlightLabel
              ? EdgeInsetsDirectional.symmetric(
                  horizontal: 6.dp,
                  vertical: 1.dp,
                )
              : EdgeInsets.zero,
          decoration: highlightLabel
              ? BoxDecoration(
                  color: colors.tealAccent.withValues(alpha: 0.17),
                  borderRadius: BorderRadius.circular(99.dp),
                )
              : null,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppTypography.medium(context).copyWith(
              fontSize: 12.sp,
              height: 1.2,
              letterSpacing: (-0.036).sp,
              color: labelColor,
            ),
          ),
        ),
        Gap(highlightLabel ? 3.dp : 4.dp),
        Text(
          subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: AppTypography.regular(
            context,
          ).copyWith(fontSize: 11.sp, height: 1.2, color: colors.textSecondary),
        ),
      ],
    );
  }
}
