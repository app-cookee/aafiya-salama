import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Interactive human verification card matching the registration Figma layout.
class CaptchaVerificationCard extends StatelessWidget {
  const CaptchaVerificationCard({super.key, required this.captchaChecked});

  final ValueNotifier<bool> captchaChecked;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return ValueListenableBuilder<bool>(
      valueListenable: captchaChecked,
      builder: (context, checked, _) {
        return TapScale(
          onTap: () => captchaChecked.value = !checked,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6.dp),
            child: AspectRatio(
              aspectRatio: 290 / 66,
              child: Stack(
                alignment: AlignmentDirectional.centerStart,
                children: [
                  Image.asset(
                    AppImages.recaptchaBadge,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  if (checked)
                    Positioned.fill(
                      child: Container(
                        color: colors.primary.withValues(alpha: 0.08),
                        alignment: AlignmentDirectional.centerEnd,
                        padding: EdgeInsetsDirectional.only(end: 14.dp),
                        child: Icon(
                          Icons.verified,
                          size: 22.dp,
                          color: colors.primary,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
