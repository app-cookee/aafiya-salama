import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/views/auth/get_help/widgets/support_contact_card.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

@RoutePage()
class GetHelpScreen extends StatelessWidget {
  const GetHelpScreen({super.key});

  Future<void> _copyAndNotify(BuildContext context, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    CustomToast.show(context, message: context.l10n.copiedToClipboard(value));
  }

  @override
  Widget build(BuildContext context) {
    final brandStrings = getIt<BrandConfig>().strings;
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: colors.canvasBg,
      body: Column(
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: l10n.getHelpTitlePrefix,
            titleEmphasis: l10n.getHelpTitleEmphasis,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                26.dp,
                24.dp,
                24.dp + context.bottomSafeArea,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    brandStrings.getHelpSubtitle.resolve(context),
                    style: AppTypography.regular(context).copyWith(
                      fontSize: 13.sp,
                      height: 20 / 13,
                      color: colors.textSecondary,
                      letterSpacing: 0,
                    ),
                  ),
                  Gap(13.dp),
                  SupportContactCard(
                    iconAsset: AppImages.icPhone,
                    title: l10n.callUsInsideUae,
                    subtitle: brandStrings.supportPhoneInsideUae,
                    onTap: () => _copyAndNotify(
                      context,
                      brandStrings.supportPhoneInsideUae,
                    ),
                  ),
                  Gap(12.dp),
                  SupportContactCard(
                    iconAsset: AppImages.icPhone,
                    title: l10n.callUsOutsideUae,
                    subtitle: brandStrings.supportPhoneOutsideUae,
                    onTap: () => _copyAndNotify(
                      context,
                      brandStrings.supportPhoneOutsideUae,
                    ),
                  ),
                  Gap(12.dp),
                  SupportContactCard(
                    iconAsset: AppImages.icEmailOutline,
                    title: l10n.emailLabel,
                    subtitle: brandStrings.supportEmail,
                    onTap: () =>
                        _copyAndNotify(context, brandStrings.supportEmail),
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
