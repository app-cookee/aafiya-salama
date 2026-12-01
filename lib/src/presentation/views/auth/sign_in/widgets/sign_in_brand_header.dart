import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Top brand bar inside the SignIn bottom sheet showing the flavor logo and
/// localized brand tagline.
class SignInBrandHeader extends StatelessWidget {
  const SignInBrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final brandConfig = getIt<BrandConfig>();
    final colors = context.brandColors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 24.dp, vertical: 24.dp),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: colors.paleTeal, width: 1.dp),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            brandConfig.assets.brandLogo,
            width: 131.dp,
            height: 48.dp,
            fit: BoxFit.contain,
          ),
          Gap(12.dp),
          Flexible(
            child: Text(
              brandConfig.strings.signInTagline.resolve(context),
              textAlign: TextAlign.start,
              style: AppTypography.medium(context).copyWith(
                fontSize: 16.sp,
                height: 18 / 16,
                letterSpacing: (-0.048).sp,
                color: colors.primaryAccent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
