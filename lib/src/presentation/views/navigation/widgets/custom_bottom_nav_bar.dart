import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_colors.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Item descriptor for [CustomBottomNavBar].
@immutable
class BottomNavItem {
  const BottomNavItem({required this.label, required this.iconAsset});

  final String label;
  final String iconAsset;
}

/// Floating pill bottom navigation bar matching the Salama Figma spec.
class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  final List<BottomNavItem> items;
  final ValueNotifier<int> selectedIndex;
  final ValueChanged<int> onItemSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final bottomInset = context.bottomSafeArea;
    final bottomMargin = bottomInset > 0 ? bottomInset : 16.dp;

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(12.dp, 0, 12.dp, bottomMargin),
      child: Container(
        width: double.infinity,
        padding: EdgeInsetsDirectional.symmetric(
          //  horizontal: 0.dp,
          vertical: 8.dp,
        ),
        decoration: BoxDecoration(
          color: colors.cardBg,
          borderRadius: BorderRadius.circular(99.dp),
          boxShadow: [
            BoxShadow(
              color: colors.shadowColor.withValues(alpha: 0.12),
              offset: Offset(0, 8.dp),
              blurRadius: 24.dp,
            ),
          ],
        ),
        child: ValueListenableBuilder<int>(
          valueListenable: selectedIndex,
          builder: (context, currentIndex, _) {
            return Row(
              children: List.generate(items.length, (index) {
                final item = items[index];
                final isSelected = currentIndex == index;

                return Expanded(
                  child: TapScale(
                    onTap: () => onItemSelected(index),
                    pressedScale: 0.94,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          curve: Curves.easeOutCubic,
                          width: 40.dp,
                          height: 40.dp,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSelected
                                ? colors.primary
                                : AppColors.transparent,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              item.iconAsset,
                              width: 24.dp,
                              height: 24.dp,
                              colorFilter: ColorFilter.mode(
                                isSelected ? colors.onPrimary : colors.primary,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                        Gap(4.dp),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.dp),
                          child: Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: AppTypography.medium(context).copyWith(
                              fontSize: 12.sp,
                              height: 18 / 12,
                              color: isSelected
                                  ? colors.textPrimary
                                  : colors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ),
    );
  }
}
