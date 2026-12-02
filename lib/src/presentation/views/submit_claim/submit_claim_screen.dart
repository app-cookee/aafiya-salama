import 'dart:async';
import 'dart:io';

import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/models/submit_claim_form_data.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/bank_details_step.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/claim_details_step.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/claim_disclaimer_bottom_sheet.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/claim_stepper_header.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/claim_success_bottom_sheet.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/review_submit_step.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/supporting_docs_step.dart';
import 'package:aafiya_salama/src/presentation/views/submit_claim/widgets/upload_option_bottom_sheet.dart';
import 'package:auto_route/auto_route.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

@RoutePage()
class SubmitClaimScreen extends StatefulWidget {
  const SubmitClaimScreen({super.key});

  @override
  State<SubmitClaimScreen> createState() => _SubmitClaimScreenState();
}

class _SubmitClaimScreenState extends State<SubmitClaimScreen> {
  static const int _maxFileBytes = 5 * 1024 * 1024;

  final ValueNotifier<int> _currentStep = ValueNotifier<int>(0);
  final ScrollController _scrollController = ScrollController();

  // Step 1: Claim Details
  final ValueNotifier<String?> _selectedCountry = ValueNotifier<String?>(
    SubmitClaimPresets.countries.first,
  );
  final ValueNotifier<ClaimMemberOption?> _selectedMember =
      ValueNotifier<ClaimMemberOption?>(SubmitClaimPresets.members.first);
  final ValueNotifier<String?> _selectedCareType = ValueNotifier<String?>(
    SubmitClaimPresets.careTypes.first,
  );
  final TextEditingController _hospitalController = TextEditingController();
  final TextEditingController _doctorController = TextEditingController();
  final TextEditingController _dateOfVisitController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  DateTime? _selectedVisitDate;

  // Step 2: Supporting Docs
  final ValueNotifier<List<UploadedClaimFile>> _uploadedFiles =
      ValueNotifier<List<UploadedClaimFile>>([]);
  final ImagePicker _imagePicker = ImagePicker();

  // Step 3: Bank Details
  final PageController _savedBankPageController = PageController();
  final ValueNotifier<int> _activeSavedBankIndex = ValueNotifier<int>(0);
  final ValueNotifier<String?> _selectedBankCountry = ValueNotifier<String?>(
    SubmitClaimPresets.countries.first,
  );
  final TextEditingController _accountHolderController =
      TextEditingController();
  final ValueNotifier<String?> _selectedBankName = ValueNotifier<String?>(null);
  final ValueNotifier<String?> _selectedCurrency = ValueNotifier<String?>(
    SubmitClaimPresets.currencies.first,
  );
  final TextEditingController _bankBranchController = TextEditingController();
  final TextEditingController _ibanController = TextEditingController();
  final TextEditingController _accountNoController = TextEditingController();
  final TextEditingController _swiftCodeController = TextEditingController();

  // Step 4: Review & Submit
  final ValueNotifier<ClaimDocumentCategory> _selectedReviewDocTab =
      ValueNotifier<ClaimDocumentCategory>(ClaimDocumentCategory.medicalReport);
  final ValueNotifier<bool> _acceptedDisclaimer = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _currentStep.dispose();
    _scrollController.dispose();
    _selectedCountry.dispose();
    _selectedMember.dispose();
    _selectedCareType.dispose();
    _hospitalController.dispose();
    _doctorController.dispose();
    _dateOfVisitController.dispose();
    _amountController.dispose();
    _uploadedFiles.dispose();
    _savedBankPageController.dispose();
    _activeSavedBankIndex.dispose();
    _selectedBankCountry.dispose();
    _accountHolderController.dispose();
    _selectedBankName.dispose();
    _selectedCurrency.dispose();
    _bankBranchController.dispose();
    _ibanController.dispose();
    _accountNoController.dispose();
    _swiftCodeController.dispose();
    _selectedReviewDocTab.dispose();
    _acceptedDisclaimer.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _goBackStep() {
    if (_currentStep.value > 0) {
      _currentStep.value = _currentStep.value - 1;
      _scrollToTop();
    } else {
      context.router.maybePop();
    }
  }

  Future<void> _pickVisitDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedVisitDate ?? now,
      firstDate: DateTime(now.year - 5),
      lastDate: now,
    );
    if (picked == null) return;
    _selectedVisitDate = picked;
    _dateOfVisitController.text = DateFormat('dd-MM-yyyy').format(picked);
  }

  void _onClaimDetailsNext() {
    final l10n = context.l10n;
    if (_selectedCountry.value == null ||
        _selectedMember.value == null ||
        _selectedCareType.value == null ||
        _hospitalController.text.trim().isEmpty ||
        _doctorController.text.trim().isEmpty ||
        _dateOfVisitController.text.trim().isEmpty ||
        _amountController.text.trim().isEmpty) {
      CustomToast.show(
        context,
        message: l10n.validationRequiredField,
        isError: true,
      );
      return;
    }
    _currentStep.value = 1;
    _scrollToTop();
  }

  Future<void> _onPickDocument(ClaimDocumentCategory category) async {
    final source = await UploadOptionBottomSheet.show(context);
    if (source == null || !mounted) return;

    try {
      final String fileName;
      final String? filePath;
      final int fileSize;

      if (source == UploadSourceOption.camera) {
        final photo = await _imagePicker.pickImage(
          source: ImageSource.camera,
          imageQuality: 85,
        );
        if (photo == null) return;
        fileName = photo.name;
        filePath = photo.path;
        fileSize = await File(photo.path).length();
      } else {
        final files = await FilePicker.pickFiles(
          type: FileType.custom,
          allowedExtensions: const ['pdf', 'jpg', 'jpeg', 'png'],
        );
        if (files.isEmpty) return;
        final picked = files.first;
        fileName = picked.name;
        filePath = picked.path;
        fileSize = filePath != null ? await File(filePath).length() : 0;
      }

      if (!mounted) return;
      if (fileSize > _maxFileBytes) {
        CustomToast.show(
          context,
          message: context.l10n.validationFileTooLarge,
          isError: true,
        );
        return;
      }

      final ext = fileName.contains('.')
          ? fileName.split('.').last.toUpperCase()
          : 'FILE';
      final id = '${DateTime.now().microsecondsSinceEpoch}_$fileName';
      final newFile = UploadedClaimFile(
        id: id,
        category: category,
        name: fileName,
        extensionLabel: ext,
        sizeBytes: fileSize,
        status: ClaimUploadStatus.uploading,
        progress: 0.35,
        path: filePath,
      );

      _uploadedFiles.value = [..._uploadedFiles.value, newFile];

      await Future<void>.delayed(const Duration(milliseconds: 350));
      if (!mounted) return;
      _uploadedFiles.value = _uploadedFiles.value
          .map(
            (f) => f.id == id
                ? f.copyWith(status: ClaimUploadStatus.complete, progress: 1.0)
                : f,
          )
          .toList();
    } catch (_) {
      if (!mounted) return;
      CustomToast.show(
        context,
        message: context.l10n.validationFileTooLarge,
        isError: true,
      );
    }
  }

  void _onRemoveFile(String id) {
    _uploadedFiles.value = _uploadedFiles.value
        .where((f) => f.id != id)
        .toList();
  }

  void _onSupportingDocsNext() {
    final files = _uploadedFiles.value;
    final hasMedicalReport = files.any(
      (f) =>
          f.category == ClaimDocumentCategory.medicalReport &&
          f.status == ClaimUploadStatus.complete,
    );
    final hasReceipt = files.any(
      (f) =>
          f.category == ClaimDocumentCategory.receipt &&
          f.status == ClaimUploadStatus.complete,
    );

    if (!hasMedicalReport || !hasReceipt) {
      CustomToast.show(
        context,
        message: context.l10n.validationUploadRequiredDocs,
        isError: true,
      );
      return;
    }

    _currentStep.value = 2;
    _scrollToTop();
  }

  void _onUseSavedBank(SavedBankAccount bank) {
    _selectedBankCountry.value = bank.country;
    _accountHolderController.text = bank.accountHolder;
    _selectedBankName.value = bank.bankName;
    _selectedCurrency.value = bank.currency;
    _bankBranchController.text = bank.bankBranch;
    _ibanController.text = bank.iban;
    _accountNoController.text = bank.accountNo;
    _swiftCodeController.text = bank.swiftCode;
  }

  void _onBankDetailsNext() {
    if (_selectedBankCountry.value == null ||
        _accountHolderController.text.trim().isEmpty ||
        _selectedBankName.value == null ||
        _selectedCurrency.value == null ||
        _bankBranchController.text.trim().isEmpty ||
        _ibanController.text.trim().isEmpty ||
        _accountNoController.text.trim().isEmpty) {
      CustomToast.show(
        context,
        message: context.l10n.validationRequiredField,
        isError: true,
      );
      return;
    }

    _currentStep.value = 3;
    _scrollToTop();
  }

  void _onSubmitClaim() {
    if (!_acceptedDisclaimer.value) {
      CustomToast.show(
        context,
        message: context.l10n.validationAcceptDisclaimer,
        isError: true,
      );
      return;
    }

    ClaimSuccessBottomSheet.show(
      context,
      onBackToHome: () {
        if (mounted) {
          context.router.maybePop();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return ValueListenableBuilder<int>(
      valueListenable: _currentStep,
      builder: (context, step, child) {
        return PopScope(
          canPop: step == 0,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && _currentStep.value > 0) {
              _goBackStep();
            }
          },
          child: child!,
        );
      },
      child: Scaffold(
        backgroundColor: colors.scaffoldBg,
        body: Column(
          children: [
            Gap(6.h),
            CustomPageHeader(
              titlePrefix: l10n.submitClaimTitlePrefix,
              titleEmphasis: l10n.submitClaimTitleEmphasis,
              onBack: _goBackStep,
            ),
            Gap(26.dp),
            ValueListenableBuilder<int>(
              valueListenable: _currentStep,
              builder: (context, step, _) {
                return ClaimStepperHeader(currentStep: step);
              },
            ),
            Gap(4.dp),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: EdgeInsetsDirectional.fromSTEB(
                  24.dp,
                  8.dp,
                  24.dp,
                  24.dp + context.bottomSafeArea,
                ),
                child: ValueListenableBuilder<int>(
                  valueListenable: _currentStep,
                  builder: (context, step, _) {
                    return switch (step) {
                      0 => ClaimDetailsStep(
                        selectedCountry: _selectedCountry,
                        selectedMember: _selectedMember,
                        selectedCareType: _selectedCareType,
                        hospitalController: _hospitalController,
                        doctorController: _doctorController,
                        dateOfVisitController: _dateOfVisitController,
                        amountController: _amountController,
                        onPickDate: _pickVisitDate,
                        onNext: _onClaimDetailsNext,
                      ),
                      1 => SupportingDocsStep(
                        uploadedFiles: _uploadedFiles,
                        onPickCategory: _onPickDocument,
                        onRemoveFile: _onRemoveFile,
                        onBack: _goBackStep,
                        onNext: _onSupportingDocsNext,
                      ),
                      2 => BankDetailsStep(
                        savedBankPageController: _savedBankPageController,
                        activeSavedBankIndex: _activeSavedBankIndex,
                        selectedBankCountry: _selectedBankCountry,
                        accountHolderController: _accountHolderController,
                        selectedBankName: _selectedBankName,
                        selectedCurrency: _selectedCurrency,
                        bankBranchController: _bankBranchController,
                        ibanController: _ibanController,
                        accountNoController: _accountNoController,
                        swiftCodeController: _swiftCodeController,
                        onUseSavedBank: _onUseSavedBank,
                        onBack: _goBackStep,
                        onNext: _onBankDetailsNext,
                      ),
                      _ => ReviewSubmitStep(
                        member: _selectedMember.value,
                        dateOfVisit: _dateOfVisitController.text.trim(),
                        country: _selectedCountry.value ?? '-',
                        careType: _selectedCareType.value ?? '-',
                        hospitalName: _hospitalController.text.trim(),
                        doctorName: _doctorController.text.trim(),
                        amountPaid: _amountController.text.trim(),
                        bankCountry: _selectedBankCountry.value ?? '-',
                        accountHolder: _accountHolderController.text.trim(),
                        bankName: _selectedBankName.value ?? '-',
                        currency: _selectedCurrency.value ?? 'AED',
                        bankBranch: _bankBranchController.text.trim(),
                        iban: _ibanController.text.trim(),
                        accountNo: _accountNoController.text.trim(),
                        swiftCode: _swiftCodeController.text.trim(),
                        uploadedFiles: _uploadedFiles.value,
                        selectedDocTab: _selectedReviewDocTab,
                        acceptedDisclaimer: _acceptedDisclaimer,
                        onReadMoreTap: () =>
                            ClaimDisclaimerBottomSheet.show(context),
                        onBack: _goBackStep,
                        onSubmit: _onSubmitClaim,
                      ),
                    };
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
