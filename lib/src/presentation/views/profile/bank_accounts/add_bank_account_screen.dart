import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_dropdown_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_text_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/success_bottom_sheet.dart';
import 'package:aafiya_salama/src/presentation/views/profile/bank_accounts/models/bank_account_item.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/models/submit_claim_form_data.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Form screen to add a new bank account from Profile -> Bank Accounts.
@RoutePage()
class AddBankAccountScreen extends StatefulWidget {
  const AddBankAccountScreen({super.key});

  @override
  State<AddBankAccountScreen> createState() => _AddBankAccountScreenState();
}

class _AddBankAccountScreenState extends State<AddBankAccountScreen> {
  final ValueNotifier<String?> _selectedCountry = ValueNotifier<String?>(
    SubmitClaimPresets.countries.first,
  );
  final ValueNotifier<String?> _selectedBankName = ValueNotifier<String?>(null);

  final TextEditingController _accountHolderController =
      TextEditingController();
  final TextEditingController _currencyController = TextEditingController(
    text: 'AED',
  );
  final TextEditingController _bankBranchController = TextEditingController();
  final TextEditingController _ibanController = TextEditingController();
  final TextEditingController _accountNoController = TextEditingController();
  final TextEditingController _swiftCodeController = TextEditingController();

  static const Map<String, String> _countryCurrencyMap = {
    'United Arab Emirates': 'AED',
    'Saudi Arabia': 'SAR',
    'Qatar': 'QAR',
    'Kuwait': 'KWD',
    'Bahrain': 'BHD',
    'Oman': 'OMR',
  };

  @override
  void dispose() {
    _selectedCountry.dispose();
    _selectedBankName.dispose();
    _accountHolderController.dispose();
    _currencyController.dispose();
    _bankBranchController.dispose();
    _ibanController.dispose();
    _accountNoController.dispose();
    _swiftCodeController.dispose();
    super.dispose();
  }

  void _onCountryChanged(String country) {
    _selectedCountry.value = country;
    _currencyController.text = _countryCurrencyMap[country] ?? 'AED';
  }

  Future<void> _onSave() async {
    final l10n = context.l10n;
    final country = _selectedCountry.value?.trim() ?? '';
    final accountHolder = _accountHolderController.text.trim();
    final bankName = _selectedBankName.value?.trim() ?? '';
    final branch = _bankBranchController.text.trim();
    final iban = _ibanController.text.trim();
    final accountNo = _accountNoController.text.trim();

    if (country.isEmpty ||
        accountHolder.isEmpty ||
        bankName.isEmpty ||
        branch.isEmpty ||
        iban.isEmpty ||
        accountNo.isEmpty) {
      CustomToast.show(
        context,
        message: l10n.validationRequiredField,
        isError: true,
      );
      return;
    }

    final newAccount = BankAccountItem(
      id: 'bank_${DateTime.now().millisecondsSinceEpoch}',
      country: country,
      bankName: bankName,
      accountHolder: accountHolder,
      currency: _currencyController.text.trim(),
      bankBranch: branch,
      iban: iban,
      maskedAccountNo: BankAccountItem.maskNumber(accountNo),
      accountNo: accountNo,
      swiftCode: _swiftCodeController.text.trim(),
    );

    FocusManager.instance.primaryFocus?.unfocus();
    if (MediaQuery.viewInsetsOf(context).bottom > 0) {
      await Future<void>.delayed(const Duration(milliseconds: 150));
      if (!mounted) return;
    }

    await showSuccessBottomSheet(
      context: context,
      titlePrefix: l10n.bankAccountAddedTitlePrefix,
      titleEmphasis: l10n.bankAccountAddedTitleEmphasis,
      subtitle: l10n.bankAccountAddedSubtitle,
      buttonLabel: l10n.doneAction,
      buttonLeadingIconAsset: AppImages.icCheck,
      matchButtonIconDirection: false,
      onButtonTap: () => Navigator.of(context).pop(),
    );

    if (mounted) {
      context.router.maybePop(newAccount);
    }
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
            titlePrefix: l10n.addBankAccountTitlePrefix,
            titleEmphasis: l10n.addBankAccountTitleEmphasis,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                12.dp,
                24.dp,
                12.dp + context.bottomSafeArea,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ValueListenableBuilder<String?>(
                    valueListenable: _selectedCountry,
                    builder: (context, value, _) {
                      return CustomDropdownField<String>(
                        label: l10n.claimCountryLabel,
                        isRequired: true,
                        hintText: l10n.claimCountryHint,
                        sheetTitle: l10n.claimCountryLabel,
                        options: SubmitClaimPresets.countries,
                        selectedValue: value,
                        labelBuilder: (item) => item,
                        onChanged: _onCountryChanged,
                      );
                    },
                  ),
                  Gap(18.dp),
                  CustomTextField(
                    controller: _accountHolderController,
                    label: l10n.bankAccountHolderLabel,
                    isRequired: true,
                    hintText: l10n.bankAccountHolderHint,
                    textInputAction: TextInputAction.next,
                  ),
                  Gap(18.dp),
                  ValueListenableBuilder<String?>(
                    valueListenable: _selectedBankName,
                    builder: (context, value, _) {
                      return CustomDropdownField<String>(
                        label: l10n.bankNameLabel,
                        isRequired: true,
                        hintText: l10n.bankNameHint,
                        sheetTitle: l10n.bankNameLabel,
                        options: SubmitClaimPresets.banks,
                        selectedValue: value,
                        labelBuilder: (item) => item,
                        onChanged: (item) => _selectedBankName.value = item,
                      );
                    },
                  ),
                  Gap(18.dp),
                  CustomTextField(
                    controller: _currencyController,
                    label: l10n.currencyLabel,
                    readOnly: true,
                    backgroundColor: colors.disabledSurface,
                  ),
                  Gap(18.dp),
                  CustomTextField(
                    controller: _bankBranchController,
                    label: l10n.bankBranchLabel,
                    isRequired: true,
                    hintText: l10n.bankBranchHint,
                    textInputAction: TextInputAction.next,
                  ),
                  Gap(18.dp),
                  CustomTextField(
                    controller: _ibanController,
                    label: l10n.ibanLabel,
                    isRequired: true,
                    hintText: l10n.ibanHint,
                    textInputAction: TextInputAction.next,
                  ),
                  Gap(18.dp),
                  CustomTextField(
                    controller: _accountNoController,
                    label: l10n.accountNoFieldLabel,
                    isRequired: true,
                    hintText: l10n.accountNoHint,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                  ),
                  Gap(18.dp),
                  CustomTextField(
                    controller: _swiftCodeController,
                    label: l10n.swiftCodeLabel,
                    hintText: l10n.swiftCodeHint,
                    textInputAction: TextInputAction.done,
                  ),
                  Gap(24.dp),
                  PrimaryButtonWidget(
                    label: l10n.saveBankAccountAction,
                    leadingIconAsset: AppImages.icCheck,
                    matchIconDirection: false,
                    onTap: _onSave,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
