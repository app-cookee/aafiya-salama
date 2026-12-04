import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/views/talk_to_doctor/widgets/doctor_support_card.dart';
import 'package:aafiya_salama/src/presentation/views/talk_to_doctor/widgets/talk_to_doctor_hero_card.dart';
import 'package:aafiya_salama/src/presentation/views/talk_to_doctor/widgets/talk_to_doctor_highlights_card.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Telehealth screen presenting benefits and doctor support contact lines.
@RoutePage()
class TalkToDoctorScreen extends StatelessWidget {
  const TalkToDoctorScreen({super.key});

  static const List<String> _supportLineNumbers = [
    '01',
    '02',
    '03',
    '04',
    '05',
    '06',
  ];

  Future<void> _copyAndNotify(BuildContext context, String phone) async {
    await Clipboard.setData(ClipboardData(text: phone));
    if (!context.mounted) return;
    CustomToast.show(context, message: context.l10n.copiedToClipboard(phone));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;
    final brandStrings = getIt<BrandConfig>().strings;
    final supportPhone = brandStrings.supportPhoneInsideUae;

    return Scaffold(
      backgroundColor: colors.canvasBg,
      body: Column(
        children: [
          Gap(6.h),
          CustomPageHeader(
            titlePrefix: l10n.talkToADoctorTitle,
            titleEmphasis: '',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.fromSTEB(
                24.dp,
                20.dp,
                24.dp,
                24.dp + context.bottomSafeArea,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TalkToDoctorHeroCard(
                    title: brandStrings.talkToDoctorHeroTitle.resolve(context),
                  ),
                  Gap(18.dp),
                  Text(
                    l10n.talkToDoctorSubtitle,
                    style: AppTypography.regular(context).copyWith(
                      fontSize: 13.sp,
                      height: 20 / 13,
                      letterSpacing: (-0.003 * 13).sp,
                      color: colors.textSecondary,
                    ),
                  ),
                  Gap(18.dp),
                  TalkToDoctorHighlightsCard(
                    items: [
                      l10n.talkToDoctorLicensed,
                      l10n.talkToDoctorNoAppointment,
                      l10n.talkToDoctorPrivateSecure,
                    ],
                  ),
                  Gap(18.dp),
                  for (var i = 0; i < _supportLineNumbers.length; i++) ...[
                    if (i > 0) Gap(12.dp),
                    DoctorSupportCard(
                      label: l10n.doctorSupportLine(_supportLineNumbers[i]),
                      onTap: () => _copyAndNotify(context, supportPhone),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
