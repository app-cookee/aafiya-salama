import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_text_field.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/success_bottom_sheet.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Two-step Change Password screen (current password -> new & confirm).
@RoutePage()
class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final ValueNotifier<bool> _isNewPasswordStep = ValueNotifier<bool>(false);
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _isNewPasswordStep.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (_currentPasswordController.text.trim().isEmpty) {
      CustomToast.show(
        context,
        message: context.l10n.validationRequiredField,
        isError: true,
      );
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    _isNewPasswordStep.value = true;
  }

  Future<void> _onSavePassword() async {
    final l10n = context.l10n;
    final nextPassword = _newPasswordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    if (nextPassword.isEmpty || confirmPassword.isEmpty) {
      CustomToast.show(
        context,
        message: l10n.validationRequiredField,
        isError: true,
      );
      return;
    }

    if (nextPassword != confirmPassword) {
      CustomToast.show(
        context,
        message: l10n.validationPasswordsDoNotMatch,
        isError: true,
      );
      return;
    }

    FocusManager.instance.primaryFocus?.unfocus();
    if (MediaQuery.viewInsetsOf(context).bottom > 0) {
      await Future<void>.delayed(const Duration(milliseconds: 150));
      if (!mounted) return;
    }

    await showSuccessBottomSheet(
      context: context,
      titlePrefix: l10n.passwordUpdatedTitlePrefix,
      titleEmphasis: l10n.passwordUpdatedTitleEmphasis,
      subtitle: l10n.passwordUpdatedSubtitle,
      buttonLabel: l10n.doneAction,
      buttonLeadingIconAsset: AppImages.icCheck,
      matchButtonIconDirection: false,
      onButtonTap: () => Navigator.of(context).pop(),
    );

    if (mounted) {
      context.router.pop();
    }
  }

  void _handleBack() {
    if (_isNewPasswordStep.value) {
      _isNewPasswordStep.value = false;
      return;
    }
    context.router.maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return ValueListenableBuilder<bool>(
      valueListenable: _isNewPasswordStep,
      builder: (context, isNewPasswordStep, child) {
        return PopScope(
          canPop: !isNewPasswordStep,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && isNewPasswordStep) {
              _handleBack();
            }
          },
          child: child!,
        );
      },
      child: Scaffold(
        backgroundColor: colors.scaffoldBg,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Gap(6.h),
            CustomPageHeader(
              titlePrefix: l10n.changePasswordTitlePrefix,
              titleEmphasis: l10n.changePasswordTitleEmphasis,
              onBack: _handleBack,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsetsDirectional.fromSTEB(
                  24.dp,
                  12.dp,
                  24.dp,
                  12.dp + context.bottomSafeArea,
                ),
                child: ValueListenableBuilder<bool>(
                  valueListenable: _isNewPasswordStep,
                  builder: (context, isNewPasswordStep, _) {
                    if (!isNewPasswordStep) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CustomTextField(
                            controller: _currentPasswordController,
                            label: l10n.currentPasswordLabel,
                            isRequired: true,
                            isPassword: true,
                            hintText: l10n.currentPasswordHint,
                            textInputAction: TextInputAction.done,
                          ),
                          Gap(20.dp),
                          PrimaryButtonWidget(
                            label: l10n.continueAction,
                            leadingIconAsset: AppImages.icArrowRight,
                            onTap: _onContinue,
                          ),
                        ],
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CustomTextField(
                          controller: _newPasswordController,
                          label: l10n.newPasswordLabel,
                          isPassword: true,
                          hintText: l10n.enterNewPasswordHint,
                          textInputAction: TextInputAction.next,
                        ),
                        Gap(20.dp),
                        CustomTextField(
                          controller: _confirmPasswordController,
                          label: l10n.confirmPasswordLabel,
                          isRequired: true,
                          isPassword: true,
                          hintText: l10n.enterPasswordHint,
                          textInputAction: TextInputAction.done,
                        ),
                        Gap(20.dp),
                        PrimaryButtonWidget(
                          label: l10n.changePasswordAction,
                          leadingIconAsset: AppImages.icCheck,
                          matchIconDirection: false,
                          onTap: _onSavePassword,
                        ),
                      ],
                    );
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
