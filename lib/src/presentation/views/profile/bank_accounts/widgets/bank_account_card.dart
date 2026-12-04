import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/profile/bank_accounts/models/bank_account_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Card displaying a saved bank account with status pill and delete action.
class BankAccountCard extends StatelessWidget {
  const BankAccountCard({
    super.key,
    required this.account,
    required this.onDelete,
  });

  final BankAccountItem account;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final isActive = account.status == BankAccountStatus.active;
    final statusLabel = isActive
        ? l10n.bankAccountStatusActive
        : l10n.bankAccountStatusExpired;

    return AppCardContainer(
      width: double.infinity,
      borderRadius: 24.dp,
      elevation: CardElevation.low,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.all(16.dp),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44.dp,
                  height: 44.dp,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.paleTeal,
                    shape: BoxShape.circle,
                  ),
                  child: SvgPicture.asset(
                    AppImages.icBank,
                    width: 20.dp,
                    height: 20.dp,
                    colorFilter: ColorFilter.mode(
                      colors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                Gap(12.dp),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        account.bankName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.semiBold(context).copyWith(
                          fontSize: 16.sp,
                          height: 24 / 16,
                          letterSpacing: (-0.048).sp,
                          color: colors.textPrimary,
                        ),
                      ),
                      Gap(2.dp),
                      Text(
                        account.accountHolder,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.regular(context).copyWith(
                          fontSize: 12.sp,
                          height: 16 / 12,
                          letterSpacing: (-0.036).sp,
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(12.dp),
                Container(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 10.dp,
                    vertical: 4.dp,
                  ),
                  decoration: BoxDecoration(
                    color: isActive ? colors.tealAccent : colors.error,
                    borderRadius: BorderRadius.circular(999.dp),
                  ),
                  child: Text(
                    statusLabel,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 12.sp,
                      height: 16 / 12,
                      letterSpacing: (-0.036).sp,
                      color: isActive ? colors.textPrimary : colors.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            color: colors.subtleSurface,
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 16.dp,
              vertical: 8.dp,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    account.maskedAccountNo,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.semiBold(context).copyWith(
                      fontSize: 16.sp,
                      height: 24 / 16,
                      letterSpacing: (-0.048).sp,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                Gap(12.dp),
                TapScale(
                  key: Key('delete_bank_account_${account.id}'),
                  onTap: onDelete,
                  child: Container(
                    width: 28.dp,
                    height: 28.dp,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.error.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(
                      AppImages.icTrash,
                      width: 14.dp,
                      height: 14.dp,
                      colorFilter: ColorFilter.mode(
                        colors.error,
                        BlendMode.srcIn,
                      ),
                    ),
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
