import 'package:flutter/material.dart';

class AppTypography {
  const AppTypography._();

  static String fontFamilyForLocale(Locale locale) =>
      locale.languageCode == 'ar' ? 'Cairo' : 'Poppins';

  static TextStyle light(BuildContext context) => TextStyle(
    fontFamily: fontFamilyForLocale(Localizations.localeOf(context)),
    fontWeight: FontWeight.w300,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static TextStyle regular(BuildContext context) => TextStyle(
    fontFamily: fontFamilyForLocale(Localizations.localeOf(context)),
    fontWeight: FontWeight.w400,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static TextStyle medium(BuildContext context) => TextStyle(
    fontFamily: fontFamilyForLocale(Localizations.localeOf(context)),
    fontWeight: FontWeight.w500,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static TextStyle semiBold(BuildContext context) => TextStyle(
    fontFamily: fontFamilyForLocale(Localizations.localeOf(context)),
    fontWeight: FontWeight.w600,
    leadingDistribution: TextLeadingDistribution.even,
  );

  static TextStyle bold(BuildContext context) => TextStyle(
    fontFamily: fontFamilyForLocale(Localizations.localeOf(context)),
    fontWeight: FontWeight.w700,
    leadingDistribution: TextLeadingDistribution.even,
  );
}
