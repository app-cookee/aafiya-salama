import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/language_switch_pill.dart';
import 'package:aafiya_salama/src/presentation/views/auth/otp_verification/otp_verification_screen.dart';
import 'package:aafiya_salama/src/presentation/views/auth/sign_in/widgets/sign_in_brand_header.dart';
import 'package:aafiya_salama/src/presentation/views/auth/sign_in/widgets/sign_in_form_section.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

enum SignInMethod { memberId, emiratesId, emailAddress }

@RoutePage()
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final ValueNotifier<SignInMethod> _selectedMethod =
      ValueNotifier<SignInMethod>(SignInMethod.memberId);
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _selectedMethod.dispose();
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onMethodChanged(SignInMethod method) {
    if (_selectedMethod.value == method) return;
    _selectedMethod.value = method;
    _identifierController.clear();
  }

  void _onContinue() {
    final l10n = context.l10n;
    final identifier = _identifierController.text.trim();
    if (identifier.isEmpty || _passwordController.text.isEmpty) {
      CustomToast.show(
        context,
        message: l10n.validationRequiredField,
        isError: true,
      );
      return;
    }

    final emailDisplay = _selectedMethod.value == SignInMethod.emailAddress
        ? identifier
        : 'jhxxxx@gmail.com';

    context.router.push(
      OtpVerificationRoute(
        flow: OtpFlow.signInEmail,
        emailDestination: emailDisplay,
        phoneDestination: '+971 985xxxxxxx',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brandConfig = getIt<BrandConfig>();
    final localeService = getIt<LocaleService>();
    final colors = context.brandColors;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: colors.scaffoldBg,
        body: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 373.dp,
              child: Image.asset(
                brandConfig.assets.loginHero,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
            SingleChildScrollView(
              child: Column(
                children: [
                  Gap(6.65.h),
                  Gap(2.dp),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: ValueListenableBuilder<Locale>(
                        valueListenable: localeService.localeNotifier,
                        builder: (context, locale, _) {
                          return LanguageSwitchPill(
                            currentLocale: locale,
                            onLocaleSelected: localeService.setLocale,
                          );
                        },
                      ),
                    ),
                  ),
                  Gap(119.dp),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: colors.scaffoldBg,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(40.dp),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SignInBrandHeader(),
                        SignInFormSection(
                          selectedMethod: _selectedMethod,
                          identifierController: _identifierController,
                          passwordController: _passwordController,
                          onMethodChanged: _onMethodChanged,
                          onContinue: _onContinue,
                          onForgotPassword: () => context.router.push(
                            OtpVerificationRoute(
                              flow: OtpFlow.forgotPasswordEmail,
                              emailDestination: 'jhxxxx@gmail.com',
                              phoneDestination: '+971 985xxxxxxx',
                            ),
                          ),
                          onRegisterNow: () =>
                              context.router.push(const CreateAccountRoute()),
                          onGetHelp: () =>
                              context.router.push(const GetHelpRoute()),
                        ),
                        Gap(context.bottomSafeArea),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
