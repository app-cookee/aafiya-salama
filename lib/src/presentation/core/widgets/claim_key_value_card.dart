import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Reusable summary card rendering a titled list of key-value rows with dividers.
class ClaimKeyValueCard extends StatelessWidget {
  const ClaimKeyValueCard({
    super.key,
    required this.title,
    required this.rows,
    this.showBottomBorderOnLastRow = false,
  });

  final String title;
  final List<({String label, String value})> rows;
  final bool showBottomBorderOnLastRow;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return AppCardContainer(
      width: double.infinity,
      borderRadius: 24.dp,
      elevation: CardElevation.low,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.all(16.dp),
            child: Text(
              title,
              style: AppTypography.medium(context).copyWith(
                fontSize: 16.sp,
                height: 24 / 16,
                letterSpacing: (-0.048).sp,
                color: colors.textPrimary,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.dp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < rows.length; i++)
                  Container(
                    padding: EdgeInsetsDirectional.symmetric(vertical: 12.dp),
                    decoration: BoxDecoration(
                      border: (showBottomBorderOnLastRow || i < rows.length - 1)
                          ? Border(
                              bottom: BorderSide(
                                color: colors.border,
                                width: 1.dp,
                              ),
                            )
                          : null,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(
                            rows[i].label,
                            style: AppTypography.medium(context).copyWith(
                              fontSize: 14.sp,
                              height: 20 / 14,
                              letterSpacing: (-0.042).sp,
                              color: colors.textSecondary,
                            ),
                          ),
                        ),
                        Gap(12.dp),
                        Expanded(
                          flex: 3,
                          child: Text(
                            rows[i].value,
                            textAlign: TextAlign.end,
                            style: AppTypography.semiBold(context).copyWith(
                              fontSize: 14.sp,
                              height: 20 / 14,
                              letterSpacing: (-0.042).sp,
                              color: colors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
