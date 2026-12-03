import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_card_container.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_dropdown_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_text_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/models/submit_claim_form_data.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/claim_step_actions_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Step 3 of Submit a Claim: Previously Saved Bank Accounts + Bank form.
class BankDetailsStep extends StatelessWidget {
  const BankDetailsStep({
    super.key,
    required this.savedBankPageController,
    required this.activeSavedBankIndex,
    required this.selectedBankCountry,
    required this.accountHolderController,
    required this.selectedBankName,
    required this.selectedCurrency,
    required this.bankBranchController,
    required this.ibanController,
    required this.accountNoController,
    required this.swiftCodeController,
    required this.onUseSavedBank,
    required this.onBack,
    required this.onNext,
  });

  final PageController savedBankPageController;
  final ValueNotifier<int> activeSavedBankIndex;
  final ValueNotifier<String?> selectedBankCountry;
  final TextEditingController accountHolderController;
  final ValueNotifier<String?> selectedBankName;
  final ValueNotifier<String?> selectedCurrency;
  final TextEditingController bankBranchController;
  final TextEditingController ibanController;
  final TextEditingController accountNoController;
  final TextEditingController swiftCodeController;
  final ValueChanged<SavedBankAccount> onUseSavedBank;
  final VoidCallback onBack;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    const savedBanks = SubmitClaimPresets.savedBanks;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.savedBankAccountsTitle,
          style: AppTypography.semiBold(context).copyWith(
            fontSize: 16.sp,
            height: 24 / 16,
            letterSpacing: (-0.048).sp,
            color: colors.textPrimary,
          ),
        ),
        Gap(4.dp),
        Text(
          l10n.savedBankAccountsSubtitle,
          style: AppTypography.regular(context).copyWith(
            fontSize: 12.sp,
            height: 18 / 12,
            letterSpacing: (-0.036).sp,
            color: colors.textSecondary,
          ),
        ),
        Gap(12.dp),
        Container(
          clipBehavior: .none,
          color: colors.scaffoldBg,
          height: 178.dp,
          child: PageView.builder(
            clipBehavior: .none,
            controller: savedBankPageController,
            itemCount: savedBanks.length,
            onPageChanged: (index) => activeSavedBankIndex.value = index,
            itemBuilder: (context, index) {
              final bank = savedBanks[index];
              return _SavedBankCard(
                bank: bank,
                onUseTap: () => onUseSavedBank(bank),
              );
            },
          ),
        ),
        Gap(11.dp),
        ValueListenableBuilder<int>(
          valueListenable: activeSavedBankIndex,
          builder: (context, activeIndex, _) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(savedBanks.length, (index) {
                final isSelected = index == activeIndex;
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 2.dp),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: isSelected ? 6.dp : 4.dp,
                    height: isSelected ? 6.dp : 4.dp,
                    decoration: BoxDecoration(
                      color: isSelected ? colors.primary : colors.paleTeal,
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              }),
            );
          },
        ),
        Gap(24.dp),
        ValueListenableBuilder<String?>(
          valueListenable: selectedBankCountry,
          builder: (context, value, _) {
            return CustomDropdownField<String>(
              label: l10n.claimCountryLabel,
              isRequired: true,
              hintText: l10n.claimCountryHint,
              sheetTitle: l10n.claimCountryLabel,
              options: SubmitClaimPresets.countries,
              selectedValue: value,
              labelBuilder: (item) => item,
              onChanged: (item) => selectedBankCountry.value = item,
            );
          },
        ),
        Gap(18.dp),
        CustomTextField(
          controller: accountHolderController,
          label: l10n.bankAccountHolderLabel,
          isRequired: true,
          hintText: l10n.bankAccountHolderHint,
          textInputAction: TextInputAction.next,
        ),
        Gap(18.dp),
        ValueListenableBuilder<String?>(
          valueListenable: selectedBankName,
          builder: (context, value, _) {
            return CustomDropdownField<String>(
              label: l10n.bankNameLabel,
              isRequired: true,
              hintText: l10n.bankNameHint,
              sheetTitle: l10n.bankNameLabel,
              options: SubmitClaimPresets.banks,
              selectedValue: value,
              labelBuilder: (item) => item,
              onChanged: (item) => selectedBankName.value = item,
            );
          },
        ),
        Gap(18.dp),
        ValueListenableBuilder<String?>(
          valueListenable: selectedCurrency,
          builder: (context, value, _) {
            return CustomDropdownField<String>(
              label: l10n.currencyLabel,
              isRequired: true,
              hintText: l10n.currencyHint,
              sheetTitle: l10n.currencyLabel,
              options: SubmitClaimPresets.currencies,
              selectedValue: value,
              labelBuilder: (item) => item,
              onChanged: (item) => selectedCurrency.value = item,
            );
          },
        ),
        Gap(18.dp),
        CustomTextField(
          controller: bankBranchController,
          label: l10n.bankBranchLabel,
          isRequired: true,
          hintText: l10n.bankBranchHint,
          textInputAction: TextInputAction.next,
        ),
        Gap(18.dp),
        CustomTextField(
          controller: ibanController,
          label: l10n.ibanLabel,
          isRequired: true,
          hintText: l10n.ibanHint,
          textInputAction: TextInputAction.next,
        ),
        Gap(18.dp),
        CustomTextField(
          controller: accountNoController,
          label: l10n.accountNoFieldLabel,
          isRequired: true,
          hintText: l10n.accountNoHint,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
        ),
        Gap(18.dp),
        CustomTextField(
          controller: swiftCodeController,
          label: l10n.swiftCodeLabel,
          hintText: l10n.swiftCodeHint,
          textInputAction: TextInputAction.done,
        ),
        Gap(18.dp),
        ClaimStepActionsRow(
          onBack: onBack,
          primaryLabel: l10n.nextAction,
          primaryLeadingIconAsset: AppImages.icArrowRight,
          onPrimaryTap: onNext,
        ),
      ],
    );
  }
}

class _SavedBankCard extends StatelessWidget {
  const _SavedBankCard({required this.bank, required this.onUseTap});

  final SavedBankAccount bank;
  final VoidCallback onUseTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return AppCardContainer(
      width: double.infinity,
      padding: EdgeInsets.all(16.dp),
      borderRadius: 24.dp,
      elevation: CardElevation.medium,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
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
              Gap(8.dp),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bank.bankName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.semiBold(context).copyWith(
                        fontSize: 16.sp,
                        height: 24 / 16,
                        letterSpacing: (-0.048).sp,
                        color: colors.textPrimary,
                      ),
                    ),
                    Text(
                      bank.accountHolder,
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
            ],
          ),
          Gap(13.dp),
          _CardMetaRow(label: l10n.ibanNoLabel, value: bank.maskedIban),
          Gap(4.dp),
          _CardMetaRow(label: l10n.accountNoLabel, value: bank.maskedAccountNo),
          Gap(14.dp),
          PrimaryButtonWidget(
            label: l10n.useThisBankAccountAction,
            leadingWidget: SvgPicture.asset(
              AppImages.icChevronRightThin,
              width: 16.dp,
              height: 16.dp,
              matchTextDirection: true,
              colorFilter: ColorFilter.mode(colors.onPrimary, BlendMode.srcIn),
            ),
            minHeight: 34.dp,
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 16.dp,
              vertical: 8.dp,
            ),
            textStyle: AppTypography.medium(context).copyWith(
              fontSize: 12.sp,
              height: 18 / 12,
              letterSpacing: (-0.036).sp,
              color: colors.onPrimary,
            ),
            onTap: onUseTap,
          ),
        ],
      ),
    );
  }
}

class _CardMetaRow extends StatelessWidget {
  const _CardMetaRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTypography.medium(context).copyWith(
            fontSize: 12.sp,
            height: 18 / 12,
            color: colors.textPrimary,
          ),
        ),
        Text(
          value,
          style: AppTypography.regular(context).copyWith(
            fontSize: 14.sp,
            height: 18 / 14,
            color: colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
