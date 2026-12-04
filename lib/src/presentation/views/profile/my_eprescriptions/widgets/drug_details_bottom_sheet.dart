import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_bottomsheet_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/views/profile/my_eprescriptions/models/eprescription_models.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Modal bottom sheet showing the prescribed medicines and dosages.
class DrugDetailsBottomSheet extends StatelessWidget {
  const DrugDetailsBottomSheet({super.key, required this.drugs});

  final List<PrescribedDrugItem> drugs;

  static Future<void> show(
    BuildContext context, {
    required List<PrescribedDrugItem> drugs,
  }) {
    return showCustomBottomSheet<void>(
      context: context,
      padding: EdgeInsetsDirectional.fromSTEB(24.dp, 12.dp, 24.dp, 12.dp),
      child: DrugDetailsBottomSheet(drugs: drugs),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: l10n.drugDetailsTitlePrefix,
                style: AppTypography.light(context).copyWith(
                  fontSize: 18.sp,
                  height: 26 / 18,
                  letterSpacing: (-0.054).sp,
                  color: colors.textPrimary,
                ),
              ),
              TextSpan(
                text: l10n.drugDetailsTitleEmphasis,
                style: AppTypography.semiBold(context).copyWith(
                  fontSize: 18.sp,
                  height: 26 / 18,
                  letterSpacing: (-0.054).sp,
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        Gap(10.dp),
        for (var i = 0; i < drugs.length; i++) ...[
          Container(
            padding: EdgeInsetsDirectional.symmetric(vertical: 12.dp),
            decoration: i < drugs.length - 1
                ? BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: colors.border, width: 1.dp),
                    ),
                  )
                : null,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    drugs[i].name,
                    style: AppTypography.medium(context).copyWith(
                      fontSize: 14.sp,
                      height: 20 / 14,
                      letterSpacing: (-0.042).sp,
                      color: colors.textSecondary,
                    ),
                  ),
                ),
                Gap(12.dp),
                Text(
                  drugs[i].dosage,
                  style: AppTypography.semiBold(context).copyWith(
                    fontSize: 14.sp,
                    height: 20 / 14,
                    letterSpacing: (-0.042).sp,
                    color: colors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
        Gap(10.dp),
        PrimaryButtonWidget(
          label: l10n.closeAction,
          leadingIconAsset: AppImages.icClose,
          matchIconDirection: false,
          onTap: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
