import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/claims/models/claim_models.dart';
import 'package:flutter/material.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Horizontal row of status filter chips (All, In review, Approved, Declined).
class ClaimFilterChips extends StatelessWidget {
  const ClaimFilterChips({
    super.key,
    required this.selectedFilter,
    required this.onChanged,
  });

  final ClaimFilter selectedFilter;
  final ValueChanged<ClaimFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    final filters = [
      (filter: ClaimFilter.all, label: l10n.claimFilterAll),
      (filter: ClaimFilter.inReview, label: l10n.claimStepInReview),
      (filter: ClaimFilter.approved, label: l10n.claimStatusApproved),
      (filter: ClaimFilter.declined, label: l10n.claimStatusDeclined),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
      child: Row(
        children: List.generate(filters.length, (index) {
          final item = filters[index];
          final isSelected = item.filter == selectedFilter;

          return Padding(
            padding: EdgeInsetsDirectional.only(
              end: index < filters.length - 1 ? 7.dp : 0,
            ),
            child: TapScale(
              onTap: () => onChanged(item.filter),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                constraints: BoxConstraints(minHeight: 36.dp),
                alignment: Alignment.center,
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 14.dp,
                  vertical: 8.dp,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? colors.primary : colors.cardBg,
                  borderRadius: BorderRadius.circular(999.dp),
                  border: isSelected
                      ? null
                      : Border.all(color: colors.border, width: 1.dp),
                ),
                child: Text(
                  item.label,
                  style: AppTypography.semiBold(context).copyWith(
                    fontSize: 12.sp,
                    height: 16 / 12,
                    letterSpacing: (-0.036).sp,
                    color: isSelected ? colors.onPrimary : colors.textPrimary,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
