import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/filter_pill_button.dart';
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
            child: FilterPillButton(
              label: item.label,
              isSelected: isSelected,
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 14.dp,
                vertical: 8.dp,
              ),
              onTap: () => onChanged(item.filter),
            ),
          );
        }),
      ),
    );
  }
}
