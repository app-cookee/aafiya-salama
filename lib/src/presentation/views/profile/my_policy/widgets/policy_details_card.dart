import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Row item displayed inside [PolicyDetailsCard].
typedef PolicyDetailRow = ({String label, String? value, Widget? valueWidget});

/// Collapsible card showing key-value policy metadata rows.
class PolicyDetailsCard extends StatelessWidget {
  const PolicyDetailsCard({
    super.key,
    required this.title,
    required this.rows,
    required this.isExpandedNotifier,
  });

  final String title;
  final List<PolicyDetailRow> rows;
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
                        padding: EdgeInsetsDirectional.symmetric(
                          horizontal: 16.dp,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final row in rows)
                              Container(
                                padding: EdgeInsetsDirectional.symmetric(
                                  vertical: 12.dp,
                                ),
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: colors.border,
                                      width: 1.dp,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: .spaceBetween,
                                  children: [
                                    Text(
                                      row.label,
                                      style: AppTypography.medium(context)
                                          .copyWith(
                                            fontSize: 14.sp,
                                            height: 20 / 14,
                                            letterSpacing: -0.003 * 14,
                                            color: colors.textSecondary,
                                          ),
                                      maxLines: 1,
                                      overflow: .ellipsis,
                                    ),
                                    Gap(12.dp),
                                    if (row.valueWidget != null)
                                      row.valueWidget!
                                    else
                                      Text(
                                        row.value ?? '',
                                        textAlign: TextAlign.end,
                                        style: AppTypography.semiBold(context)
                                            .copyWith(
                                              fontSize: 14.sp,
                                              height: 20 / 14,
                                              letterSpacing: -0.003 * 14,
                                              color: colors.textPrimary,
                                            ),
                                      ),
                                  ],
                                ),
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
