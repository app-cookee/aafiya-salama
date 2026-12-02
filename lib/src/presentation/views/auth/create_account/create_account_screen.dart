import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/views/auth/create_account/widgets/create_account_form.dart';
import 'package:aafiya_salama/src/presentation/views/auth/otp_verification/otp_verification_screen.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

enum DocumentType { memberId, emiratesId }

enum RegistrationCountry { uae, saudiArabia, kuwait, bahrain, oman, qatar }

@RoutePage()
class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final ValueNotifier<RegistrationCountry> _selectedCountry =
      ValueNotifier<RegistrationCountry>(RegistrationCountry.uae);
  final ValueNotifier<DocumentType> _selectedDocType =
      ValueNotifier<DocumentType>(DocumentType.memberId);
  final ValueNotifier<bool> _acceptedTerms = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _captchaChecked = ValueNotifier<bool>(false);

  final TextEditingController _docNumberController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _selectedCountry.dispose();
    _selectedDocType.dispose();
    _acceptedTerms.dispose();
    _captchaChecked.dispose();
    _docNumberController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _dobController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String _countryLabel(BuildContext context, RegistrationCountry country) {
    final l10n = context.l10n;
    return switch (country) {
      RegistrationCountry.uae => l10n.countryUae,
      RegistrationCountry.saudiArabia => l10n.countrySaudiArabia,
      RegistrationCountry.kuwait => l10n.countryKuwait,
      RegistrationCountry.bahrain => l10n.countryBahrain,
      RegistrationCountry.oman => l10n.countryOman,
      RegistrationCountry.qatar => l10n.countryQatar,
    };
  }

  Future<void> _pickDateOfBirth() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2002, 12, 30),
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),
    );
    if (picked != null && mounted) {
      _dobController.text = DateFormat('dd-MM-yyyy').format(picked);
    }
  }

  void _onRegister() {
    final l10n = context.l10n;
    final doc = _docNumberController.text.trim();
    final email = _emailController.text.trim();
    final phone = _mobileController.text.trim();
    final dob = _dobController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (doc.isEmpty ||
        email.isEmpty ||
        phone.isEmpty ||
        dob.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      CustomToast.show(
        context,
        message: l10n.validationRequiredField,
        isError: true,
      );
      return;
    }

    if (password != confirmPassword) {
      CustomToast.show(
        context,
        message: l10n.validationPasswordsDoNotMatch,
        isError: true,
      );
      return;
    }

    if (!_captchaChecked.value) {
      CustomToast.show(
        context,
        message: l10n.validationCompleteCaptcha,
        isError: true,
      );
      return;
    }

    if (!_acceptedTerms.value) {
      CustomToast.show(
        context,
        message: l10n.validationAcceptTerms,
        isError: true,
      );
      return;
    }

    context.router.push(
      OtpVerificationRoute(
        flow: OtpFlow.registerEmail,
        emailDestination: email,
        phoneDestination: '+971 $phone',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brandConfig = getIt<BrandConfig>();
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: Column(
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: l10n.createAccountTitlePrefix,
            titleEmphasis: l10n.createAccountTitleEmphasis,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.fromSTEB(
                20.dp,
                30.dp,
                24.dp,
                24.dp + context.bottomSafeArea,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    brandConfig.strings.registrationSubtitle.resolve(context),
                    style: AppTypography.regular(context).copyWith(
                      fontSize: 14.sp,
                      height: 21 / 14,
                      color: colors.textSecondary,
                    ),
                  ),
                  Gap(12.dp),
                  CreateAccountForm(
                    selectedCountry: _selectedCountry,
                    selectedDocType: _selectedDocType,
                    acceptedTerms: _acceptedTerms,
                    captchaChecked: _captchaChecked,
                    docNumberController: _docNumberController,
                    emailController: _emailController,
                    mobileController: _mobileController,
                    dobController: _dobController,
                    passwordController: _passwordController,
                    confirmPasswordController: _confirmPasswordController,
                    countryLabelBuilder: _countryLabel,
                    onPickDateOfBirth: _pickDateOfBirth,
                    onRegister: _onRegister,
                    onSignIn: () => context.router.maybePop(),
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
