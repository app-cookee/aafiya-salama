import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/utils/contact_launcher_helper.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:aafiya_salama/src/presentation/views/providers/models/provider_models.dart';
import 'package:aafiya_salama/src/presentation/views/providers/widgets/provider_hero_card.dart';
import 'package:aafiya_salama/src/presentation/views/providers/widgets/provider_info_cards.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';
import 'package:url_launcher/url_launcher.dart';

/// Detailed view for a healthcare provider.
@RoutePage()
class ProviderDetailsScreen extends StatelessWidget {
  const ProviderDetailsScreen({super.key, required this.provider});

  final HealthcareProvider provider;

  static const double _dummyLatitude = 25.2048;
  static const double _dummyLongitude = 55.2708;

  Future<void> _openGoogleMaps(BuildContext context) async {
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$_dummyLatitude,$_dummyLongitude',
    );
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      CustomToast.show(context, message: provider.address, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: colors.canvasBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: provider.name,
            titleEmphasis: '',
            padding: EdgeInsetsDirectional.fromSTEB(24.dp, 4.dp, 24.dp, 4.dp),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                26.dp,
                24.dp,
                24.dp,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProviderHeroCard(provider: provider),
                  Gap(12.dp),
                  ProviderAddressCard(
                    address: provider.address,
                    onLocationTap: () => _openGoogleMaps(context),
                  ),
                  Gap(12.dp),
                  ProviderContactHoursCard(provider: provider),
                  Gap(12.dp),
                  ProviderServicesCard(services: provider.services),
                  if (provider.acceptsInsurance) ...[
                    Gap(12.dp),
                    const ProviderAcceptanceCard(),
                  ],
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsetsDirectional.fromSTEB(
              24.dp,
              12.dp,
              24.dp,
              16.dp + context.bottomSafeArea,
            ),
            decoration: BoxDecoration(
              color: colors.cardBg,
              boxShadow: [
                BoxShadow(
                  color: colors.shadowColor.withValues(alpha: 0.12),
                  offset: Offset(0, -4.dp),
                  blurRadius: 24.dp,
                ),
              ],
            ),
            child: PrimaryButtonWidget(
              label: l10n.callProviderAction,
              leadingIconAsset: AppImages.icPhone,
              minHeight: 44.dp,
              onTap: () => ContactLauncherHelper.launchPhoneDialer(
                context,
                provider.phone,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
