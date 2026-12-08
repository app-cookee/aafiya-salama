import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/constants/storage_constants.dart';
import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/services/biometric_service.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/language_switch_pill.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/otp_code_input.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/auth/otp_verification/otp_verification_screen.dart';
import 'package:aafiya_salama/src/presentation/views/auth/sign_in/widgets/sign_in_brand_header.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// App PIN unlock screen shown on app launch when the user is logged in and
/// has created a 4-digit PIN in App Settings.
@RoutePage()
class PinLockScreen extends StatefulWidget {
  const PinLockScreen({super.key});

  @override
  State<PinLockScreen> createState() => _PinLockScreenState();
}

class _PinLockScreenState extends State<PinLockScreen> {
  final ValueNotifier<bool> _showBiometrics = ValueNotifier<bool>(
    BiometricService.isSupportedCached && BiometricService.isEnabled,
  );

  @override
  void initState() {
    super.initState();
    _checkBiometrics();
  }

  @override
  void dispose() {
    _showBiometrics.dispose();
    super.dispose();
  }

  Future<void> _checkBiometrics() async {
    final supported = await BiometricService.isSupported(forceRefresh: true);
    final shouldShow = supported && BiometricService.isEnabled;
    if (!mounted || shouldShow == _showBiometrics.value) return;
    _showBiometrics.value = shouldShow;
  }

  Future<void> _onBiometricUnlock() async {
    final authenticated = await BiometricService.authenticate(
      context.l10n.biometricAuthReason,
    );
    if (!mounted) return;
    if (authenticated) {
      context.router.replaceAll([BottomNavigationRoute()]);
    } else {
      CustomToast.show(
        context,
        message: context.l10n.biometricVerificationFailed,
        type: ToastType.error,
      );
    }
  }

  void _verifyPin(BuildContext context, String enteredPin) {
    if (enteredPin.length < 4) return;
    final savedPin = LocalStorage.getString(StorageKey.appPin);
    if (savedPin != null && enteredPin == savedPin) {
      context.router.replaceAll([BottomNavigationRoute()]);
      return;
    }

    CustomToast.show(
      context,
      title: context.l10n.toastIncorrectPinTitle,
      message: context.l10n.validationIncorrectPin,
      type: ToastType.error,
    );
  }

  Future<void> _onSignInAgain(BuildContext context) async {
    await LocalStorage.setBool(StorageKey.isLoggedIn, false);
    await LocalStorage.remove(StorageKey.appPin);
    await LocalStorage.remove(StorageKey.useBiometrics);
    if (context.mounted) {
      context.router.replaceAll([const SignInRoute()]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final brandConfig = getIt<BrandConfig>();
    final localeService = getIt<LocaleService>();
    final colors = context.brandColors;
    final l10n = context.l10n;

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
            LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          Gap(6.65.h),
                          Gap(2.dp),
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(
                              horizontal: 24.dp,
                            ),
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
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: colors.scaffoldBg,
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(40.dp),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const SignInBrandHeader(),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      24.dp,
                                      24.dp,
                                      24.dp,
                                      24.dp + context.bottomSafeArea,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text.rich(
                                          TextSpan(
                                            children: [
                                              TextSpan(
                                                text: l10n.welcomeBackPrefix,
                                                style:
                                                    AppTypography.light(
                                                      context,
                                                    ).copyWith(
                                                      fontSize: 24.sp,
                                                      height: 32 / 24,
                                                      letterSpacing:
                                                          (-0.072).sp,
                                                      color: colors.textPrimary,
                                                    ),
                                              ),
                                              TextSpan(
                                                text: l10n.homeSampleFirstName,
                                                style:
                                                    AppTypography.semiBold(
                                                      context,
                                                    ).copyWith(
                                                      fontSize: 24.sp,
                                                      height: 32 / 24,
                                                      letterSpacing:
                                                          (-0.072).sp,
                                                      color: colors.textPrimary,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Gap(16.dp),
                                        Text(
                                          l10n.enterPinToContinue,
                                          style: AppTypography.medium(context)
                                              .copyWith(
                                                fontSize: 14.sp,
                                                height: 20 / 14,
                                                color: colors.textSecondary,
                                              ),
                                        ),
                                        Gap(16.dp),
                                        OtpCodeInput(
                                          length: 4,
                                          obscureText: true,
                                          autofocus: true,
                                          onChanged: (_) {},
                                          onCompleted: (pin) =>
                                              _verifyPin(context, pin),
                                        ),
                                        ValueListenableBuilder<bool>(
                                          valueListenable: _showBiometrics,
                                          builder: (context, showBiometrics, _) {
                                            if (!showBiometrics) {
                                              return const SizedBox.shrink();
                                            }
                                            return Padding(
                                              padding:
                                                  EdgeInsetsDirectional.only(
                                                    top: 16.dp,
                                                  ),
                                              child: TapScale(
                                                onTap: _onBiometricUnlock,
                                                child: Container(
                                                  padding:
                                                      EdgeInsetsDirectional.symmetric(
                                                        horizontal: 16.dp,
                                                        vertical: 8.dp,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: colors.cardBg,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12.dp,
                                                        ),
                                                    border: Border.all(
                                                      color:
                                                          colors.subtleSurface,
                                                      width: 1.dp,
                                                    ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: colors
                                                            .shadowColor
                                                            .withValues(
                                                              alpha: 0.08,
                                                            ),
                                                        offset: Offset(0, 2.dp),
                                                        blurRadius: 8.dp,
                                                      ),
                                                    ],
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Container(
                                                        width: 36.dp,
                                                        height: 36.dp,
                                                        decoration:
                                                            BoxDecoration(
                                                              color: colors
                                                                  .subtleSurface,
                                                              shape: BoxShape
                                                                  .circle,
                                                            ),
                                                        alignment:
                                                            Alignment.center,
                                                        child: SvgPicture.asset(
                                                          AppImages.icFaceId,
                                                          width: 16.dp,
                                                          height: 16.dp,
                                                          colorFilter:
                                                              ColorFilter.mode(
                                                                colors.primary,
                                                                BlendMode.srcIn,
                                                              ),
                                                        ),
                                                      ),
                                                      Gap(8.dp),
                                                      Text(
                                                        l10n.useBiometricsLabel,
                                                        style:
                                                            AppTypography.medium(
                                                              context,
                                                            ).copyWith(
                                                              fontSize: 14.sp,
                                                              letterSpacing:
                                                                  (-0.042).sp,
                                                              color: colors
                                                                  .textPrimary,
                                                            ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Spacer(),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      24.dp,
                                      8.dp,
                                      24.dp,
                                      24.dp + context.bottomSafeArea,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        TapScale(
                                          onTap: () => context.router.push(
                                            OtpVerificationRoute(
                                              flow: OtpFlow.forgotPasswordEmail,
                                              emailDestination:
                                                  'jhxxxx@gmail.com',
                                              phoneDestination:
                                                  '+971 985xxxxxxx',
                                            ),
                                          ),
                                          child: Text(
                                            l10n.forgotPin,
                                            style:
                                                AppTypography.regular(
                                                  context,
                                                ).copyWith(
                                                  fontSize: 12.sp,
                                                  height: 20 / 12,
                                                  color: colors.textSecondary,
                                                  decoration:
                                                      TextDecoration.underline,
                                                  decorationColor:
                                                      colors.textSecondary,
                                                ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.symmetric(
                                                horizontal: 7.dp,
                                              ),
                                          child: Text(
                                            '•',
                                            style:
                                                AppTypography.regular(
                                                  context,
                                                ).copyWith(
                                                  fontSize: 12.sp,
                                                  height: 20 / 12,
                                                  color: colors.textSecondary,
                                                ),
                                          ),
                                        ),
                                        TapScale(
                                          onTap: () => _onSignInAgain(context),
                                          child: Text(
                                            l10n.notUserSignInAgain(
                                              l10n.homeSampleFirstName,
                                            ),
                                            style:
                                                AppTypography.regular(
                                                  context,
                                                ).copyWith(
                                                  fontSize: 12.sp,
                                                  height: 20 / 12,
                                                  color: colors.textSecondary,
                                                  decoration:
                                                      TextDecoration.underline,
                                                  decorationColor:
                                                      colors.textSecondary,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
