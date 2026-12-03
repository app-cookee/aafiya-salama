import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/views/claims/models/claim_models.dart';
import 'package:flutter/material.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Pill status badge used on claim cards and claim detail headers.
class ClaimStatusBadge extends StatelessWidget {
  const ClaimStatusBadge({super.key, required this.status});

  final ClaimStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    final (label, bgColor, textColor) = switch (status) {
      ClaimStatus.inReview => (
        l10n.claimStepInReview,
        colors.tealAccent,
        colors.textPrimary,
      ),
      ClaimStatus.declined => (
        l10n.claimStatusDeclined,
        colors.error,
        colors.onPrimary,
      ),
      ClaimStatus.approved => (
        l10n.claimStatusApproved,
        colors.primary,
        colors.onPrimary,
      ),
    };

    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 10.dp,
        vertical: 4.dp,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(999.dp),
      ),
      child: Text(
        label,
        style: AppTypography.semiBold(context).copyWith(
          fontSize: 12.sp,
          height: 16 / 12,
          letterSpacing: (-0.036).sp,
          color: textColor,
        ),
      ),
    );
  }
}
