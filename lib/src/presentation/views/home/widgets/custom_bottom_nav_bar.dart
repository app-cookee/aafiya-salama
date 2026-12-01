import 'dart:ui';

import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Item descriptor for [CustomBottomNavBar].
@immutable
class BottomNavItem {
  const BottomNavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
}

/// Edge-to-edge bottom navigation bar matching the `ayma_gold` pattern:
/// `76.dp + context.bottomSafeArea`, upward elevation shadow, rounded top
/// corners, and automatic bottom inset padding for gesture/3-button nav bars.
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

    return SizedBox(
      height: 76.dp + bottomInset,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: colors.shadowColor.withValues(alpha: 0.04),
                    blurRadius: 36,
                    offset: const Offset(0, -12),
                  ),
                  BoxShadow(
                    color: colors.shadowColor.withValues(alpha: 0.08),
                    blurRadius: 18,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16.dp)),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: EdgeInsets.only(bottom: bottomInset),
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16.dp),
                    ),
                  ),
                  child: ValueListenableBuilder<int>(
                    valueListenable: selectedIndex,
                    builder: (context, currentIndex, _) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: List.generate(items.length, (index) {
                          final item = items[index];
                          final isSelected = currentIndex == index;
                          final itemColor = isSelected
                              ? colors.onPrimary
                              : colors.paleTeal.withValues(alpha: 0.72);

                          return Expanded(
                            child: InkWell(
                              onTap: () => onItemSelected(index),
                              borderRadius: BorderRadius.circular(10.dp),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    isSelected ? item.activeIcon : item.icon,
                                    size: 24.dp,
                                    color: itemColor,
                                  ),
                                  Gap(6.dp),
                                  Text(
                                    item.label,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTypography.medium(context)
                                        .copyWith(
                                          fontSize: 12.sp,
                                          height: 16 / 12,
                                          color: itemColor,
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
              ),
            ),
          ),
        ],
      ),
    );
  }
}
