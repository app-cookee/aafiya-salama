import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Coverage benefit item displayed inside [WhatIsCoveredCard].
typedef PolicyCoverageItem = ({String label, bool isCovered});

/// Collapsible card listing covered and excluded policy benefits.
class WhatIsCoveredCard extends StatelessWidget {
  const WhatIsCoveredCard({
    super.key,
    required this.title,
    required this.items,
    required this.isExpandedNotifier,
  });

  final String title;
  final List<PolicyCoverageItem> items;
  final ValueNotifier<bool> isExpandedNotifier;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return AppCardContainer(
      width: double.infinity,
      borderRadius: 24.dp,
      elevation: CardElevation.low,
      child: ValueListenableBuilder<bool>(
        valueListenable: isExpandedNotifier,
        builder: (context, isExpanded, _) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => isExpandedNotifier.value = !isExpanded,
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    16.dp,
                    16.dp,
                    16.dp,
                    isExpanded ? 12.dp : 16.dp,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: AppTypography.medium(context).copyWith(
                            fontSize: 16.sp,
                            height: 24 / 16,
                            letterSpacing: (-0.003 * 16).sp,
                            color: colors.textPrimary,
                          ),
                        ),
                      ),
                      Gap(12.dp),
                      AnimatedRotation(
                        turns: isExpanded ? 0.5 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeInOut,
                        child: SvgPicture.asset(
                          AppImages.icChevronDown,
                          width: 24.dp,
                          height: 24.dp,
                          colorFilter: ColorFilter.mode(
                            colors.primary,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeInOut,
                alignment: Alignment.topCenter,
                child: isExpanded
                    ? Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                          16.dp,
                          0,
                          16.dp,
                          16.dp,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: 8.dp,
                          children: [
                            for (final item in items)
                              Row(
                                children: [
                                  Container(
                                    width: 24.dp,
                                    height: 24.dp,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: item.isCovered
                                          ? colors.tealAccent
                                          : colors.error.withValues(alpha: 0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: SvgPicture.asset(
                                      item.isCovered
                                          ? AppImages.icCheck
                                          : AppImages.icClose,
                                      width: 16.dp,
                                      height: 16.dp,
                                      colorFilter: ColorFilter.mode(
                                        item.isCovered
                                            ? colors.primary
                                            : colors.error,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ),
                                  Gap(8.dp),
                                  Expanded(
                                    child: Text(
                                      item.label,
                                      style: AppTypography.medium(context)
                                          .copyWith(
                                            fontSize: 14.sp,
                                            height: 20 / 14,
                                            letterSpacing: (-0.003 * 14).sp,
                                            color: colors.textPrimary,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      )
                    : const SizedBox(width: double.infinity),
              ),
            ],
          );
        },
      ),
    );
  }
}
