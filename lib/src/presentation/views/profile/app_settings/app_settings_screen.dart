import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/constants/storage_constants.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/services/biometric_service.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/app_confirmation_dialog.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toggle_switch.dart';
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/widgets/language_selector_sheet.dart';
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/widgets/settings_address_section.dart';
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/widgets/settings_section_card.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// App settings screen opened from the Profile screen's settings icon.
@RoutePage()
class AppSettingsScreen extends StatefulWidget {
  const AppSettingsScreen({super.key});

  @override
  State<AppSettingsScreen> createState() => _AppSettingsScreenState();
}

class _AppSettingsScreenState extends State<AppSettingsScreen> {
  final ValueNotifier<bool> _useBiometrics = ValueNotifier<bool>(
    BiometricService.isEnabled,
  );
  final ValueNotifier<bool> _biometricsSupported = ValueNotifier<bool>(
    BiometricService.isSupportedCached,
  );
  final ValueNotifier<bool> _isEditingAddress = ValueNotifier<bool>(false);
  late final TextEditingController _addressController;
  final FocusNode _addressFocusNode = FocusNode();
  bool _addressInitialized = false;

  @override
  void initState() {
    super.initState();
    _loadBiometricSupport();
  }

  Future<void> _loadBiometricSupport() async {
    final supported = await BiometricService.isSupported(forceRefresh: true);
    if (!mounted || supported == _biometricsSupported.value) return;
    _biometricsSupported.value = supported;
  }

  Future<void> _onBiometricsChanged(bool next) async {
    if (!next) {
      await BiometricService.setEnabled(false);
      if (mounted) _useBiometrics.value = false;
      return;
    }

    final savedPin = LocalStorage.getString(StorageKey.appPin);
    final hasPin = savedPin != null && savedPin.length == 4;
    if (!hasPin) {
      final l10n = context.l10n;
      final shouldSetPin = await AppConfirmationDialog.show(
        context,
        title: l10n.setPinRequiredTitle,
        message: l10n.setPinRequiredMessage,
        cancelLabel: l10n.cancelAction,
        confirmLabel: l10n.setPinAction,
      );
      if (shouldSetPin == true && mounted) {
        context.router.push(const ChangePinRoute());
      }
      return;
    }

    final authenticated = await BiometricService.authenticate(
      context.l10n.biometricEnableReason,
    );
    if (!mounted) return;
    if (authenticated) {
      await BiometricService.setEnabled(true);
      if (mounted) _useBiometrics.value = true;
    } else {
      CustomToast.show(
        context,
        message: context.l10n.biometricVerificationFailed,
        type: ToastType.error,
      );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_addressInitialized) {
      _addressController = TextEditingController(
        text: context.l10n.sampleAddress,
      );
      _addressInitialized = true;
    }
  }

  @override
  void dispose() {
    _useBiometrics.dispose();
    _biometricsSupported.dispose();
    _isEditingAddress.dispose();
    _addressController.dispose();
    _addressFocusNode.dispose();
    super.dispose();
  }

  void _toggleAddressEdit() {
    final nextEditing = !_isEditingAddress.value;
    _isEditingAddress.value = nextEditing;
    if (nextEditing) {
      _addressFocusNode.requestFocus();
    } else {
      FocusManager.instance.primaryFocus?.unfocus();
      CustomToast.show(
        context,
        message: context.l10n.addressSavedMessage,
        type: ToastType.success,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final localeService = getIt<LocaleService>();

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: l10n.appSettingsTitlePrefix,
            titleEmphasis: l10n.appSettingsTitleEmphasis,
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
                  ValueListenableBuilder<Locale>(
                    valueListenable: localeService.localeNotifier,
                    builder: (context, locale, _) {
                      final languageLabel = locale.languageCode == 'ar'
                          ? l10n.arabicLanguageName
                          : l10n.englishLanguageName;

                      return SettingsSectionCard(
                        title: l10n.generalSettingsSectionTitle,
                        items: [
                          SettingsRowItem(
                            label: l10n.appLanguageLabel,
                            iconAsset: AppImages.icTranslate,
                            trailingText: languageLabel,
                            onTap: () => showLanguageSelectorSheet(context),
                          ),
                          SettingsRowItem(
                            label: l10n.changeMobileNoItem,
                            iconAsset: AppImages.icPhone,
                            onTap: () =>
                                context.router.push(const ChangeMobileRoute()),
                          ),
                          SettingsRowItem(
                            label: l10n.changeEmailIdItem,
                            iconAsset: AppImages.icMail,
                            onTap: () =>
                                context.router.push(const ChangeEmailRoute()),
                          ),
                        ],
                      );
                    },
                  ),
                  Gap(24.dp),
                  ValueListenableBuilder<bool>(
                    valueListenable: _biometricsSupported,
                    builder: (context, isSupported, _) {
                      return ValueListenableBuilder<bool>(
                        valueListenable: _useBiometrics,
                        builder: (context, useBiometrics, _) {
                          return SettingsSectionCard(
                            title: l10n.securitySettingsSectionTitle,
                            items: [
                              SettingsRowItem(
                                label: l10n.changePasswordItem,
                                iconAsset: AppImages.icLock,
                                onTap: () => context.router.push(
                                  const ChangePasswordRoute(),
                                ),
                              ),
                              SettingsRowItem(
                                label: l10n.setChangeAppPinItem,
                                iconAsset: AppImages.icPasscode,
                                onTap: () =>
                                    context.router.push(const ChangePinRoute()),
                              ),
                              if (isSupported)
                                SettingsRowItem(
                                  label: l10n.useBiometricsLabel,
                                  iconAsset: AppImages.icFaceId,
                                  trailingWidget: CustomToggleSwitch(
                                    value: useBiometrics,
                                    onChanged: _onBiometricsChanged,
                                  ),
                                  onTap: () =>
                                      _onBiometricsChanged(!useBiometrics),
                                ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                  Gap(24.dp),
                  ValueListenableBuilder<bool>(
                    valueListenable: _isEditingAddress,
                    builder: (context, isEditing, _) {
                      return SettingsAddressSection(
                        controller: _addressController,
                        focusNode: _addressFocusNode,
                        isEditing: isEditing,
                        onToggleEdit: _toggleAddressEdit,
                      );
                    },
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
