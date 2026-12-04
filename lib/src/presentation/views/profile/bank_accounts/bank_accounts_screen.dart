import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/views/profile/bank_accounts/models/bank_account_item.dart';
import 'package:aafiya_salama/src/presentation/views/profile/bank_accounts/widgets/bank_account_card.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Bank accounts list screen accessible from Profile -> Bank Accounts.
@RoutePage()
class BankAccountsScreen extends StatefulWidget {
  const BankAccountsScreen({super.key});

  @override
  State<BankAccountsScreen> createState() => _BankAccountsScreenState();
}

class _BankAccountsScreenState extends State<BankAccountsScreen> {
  final ValueNotifier<List<BankAccountItem>> _accounts =
      ValueNotifier<List<BankAccountItem>>(BankAccountPresets.initialAccounts);

  @override
  void dispose() {
    _accounts.dispose();
    super.dispose();
  }

  Future<void> _openAddBankAccount() async {
    final added = await context.router.push<BankAccountItem?>(
      const AddBankAccountRoute(),
    );
    if (added != null && mounted) {
      _accounts.value = [added, ..._accounts.value];
    }
  }

  void _deleteAccount(BankAccountItem target) {
    _accounts.value = _accounts.value
        .where((item) => item.id != target.id)
        .toList();
    CustomToast.show(context, message: context.l10n.bankAccountRemovedMessage);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: l10n.bankAccountsTitlePrefix,
            titleEmphasis: l10n.bankAccountsTitleEmphasis,
          ),
          Gap(12.dp),
          Expanded(
            child: ValueListenableBuilder<List<BankAccountItem>>(
              valueListenable: _accounts,
              builder: (context, accounts, _) {
                if (accounts.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 32.dp,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 64.dp,
                            height: 64.dp,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: colors.subtleSurface,
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset(
                              AppImages.icBank,
                              width: 28.dp,
                              height: 28.dp,
                              colorFilter: ColorFilter.mode(
                                colors.primary,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                          Gap(16.dp),
                          Text(
                            l10n.bankAccountsEmptyTitle,
                            textAlign: TextAlign.center,
                            style: AppTypography.semiBold(context).copyWith(
                              fontSize: 16.sp,
                              height: 24 / 16,
                              color: colors.textPrimary,
                            ),
                          ),
                          Gap(4.dp),
                          Text(
                            l10n.bankAccountsEmptySubtitle,
                            textAlign: TextAlign.center,
                            style: AppTypography.regular(context).copyWith(
                              fontSize: 13.sp,
                              height: 18 / 13,
                              color: colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    24.dp,
                    4.dp,
                    24.dp,
                    24.dp,
                  ),
                  itemCount: accounts.length,
                  separatorBuilder: (_, _) => Gap(16.dp),
                  itemBuilder: (context, index) {
                    final account = accounts[index];
                    return BankAccountCard(
                      account: account,
                      onDelete: () => _deleteAccount(account),
                    );
                  },
                );
              },
            ),
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsetsDirectional.fromSTEB(
              24.dp,
              12.dp,
              24.dp,
              12.dp + context.bottomSafeArea,
            ),
            decoration: BoxDecoration(
              color: colors.cardBg,
              boxShadow: [
                BoxShadow(
                  color: colors.shadowColor.withValues(alpha: 0.12),
                  offset: Offset(0, -4.dp),
                  blurRadius: 16.dp,
                ),
              ],
            ),
            child: PrimaryButtonWidget(
              label: l10n.addBankAccountAction,
              leadingIconAsset: AppImages.icPlus,
              matchIconDirection: false,
              onTap: _openAddBankAccount,
            ),
          ),
        ],
      ),
    );
  }
}
