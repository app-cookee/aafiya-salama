import 'package:flutter/widgets.dart';

@immutable
class LocalizedText {
  const LocalizedText({required this.en, required this.ar});

  final String en;
  final String ar;

  String resolve(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    return code == 'ar' ? ar : en;
  }
}

@immutable
class BrandStrings {
  const BrandStrings({
    this.appName = const LocalizedText(en: 'Salama', ar: 'سلامة'),
    this.splashTagline = const LocalizedText(
      en: 'Cover and care. Connected.',
      ar: 'تغطية ورعاية. متصلة.',
    ),
    this.signInTagline = const LocalizedText(
      en: 'Cover and care.\nConnected.',
      ar: 'تغطية ورعاية.\nمتصلة.',
    ),
    this.registrationSubtitle = const LocalizedText(
      en: 'Use the details linked to your active SALAMA membership.',
      ar: 'استخدم البيانات المرتبطة بعضويتك النشطة في سلامة.',
    ),
    this.getHelpSubtitle = const LocalizedText(
      en: 'You do not need to sign in to reach the SALAMA Care team We are here for support, day and night',
      ar: 'لا تحتاج إلى تسجيل الدخول للتواصل مع فريق رعاية سلامة، نحن هنا لدعمك ليلاً ونهاراً',
    ),
    this.supportEmail = 'salamacare@salama.ae',
    this.supportPhoneInsideUae = '+971 800 339 0000',
    this.supportPhoneOutsideUae = '+971 800 339 0000',
    this.careAcceptedTitle = const LocalizedText(
      en: 'Salama Care Accepted',
      ar: 'يقبل تأمين سلامة كير',
    ),
    this.aboutCareTitle = const LocalizedText(
      en: 'About SALAMA Care',
      ar: 'حول سلامة كير',
    ),
    this.aboutCareUrl = 'https://salama.ae/about/about-salama/',
    this.talkToDoctorHeroTitle = const LocalizedText(
      en: 'Connect with a SALAMA Care doctor.',
      ar: 'تواصل مع طبيب سلامة كير.',
    ),
  });

  final LocalizedText appName;
  final LocalizedText splashTagline;
  final LocalizedText signInTagline;
  final LocalizedText registrationSubtitle;
  final LocalizedText getHelpSubtitle;
  final String supportEmail;
  final String supportPhoneInsideUae;
  final String supportPhoneOutsideUae;
  final LocalizedText careAcceptedTitle;
  final LocalizedText aboutCareTitle;
  final String aboutCareUrl;
  final LocalizedText talkToDoctorHeroTitle;

  BrandStrings copyWith({
    LocalizedText? appName,
    LocalizedText? splashTagline,
    LocalizedText? signInTagline,
    LocalizedText? registrationSubtitle,
    LocalizedText? getHelpSubtitle,
    String? supportEmail,
    String? supportPhoneInsideUae,
    String? supportPhoneOutsideUae,
    LocalizedText? careAcceptedTitle,
    LocalizedText? aboutCareTitle,
    String? aboutCareUrl,
    LocalizedText? talkToDoctorHeroTitle,
  }) {
    return BrandStrings(
      appName: appName ?? this.appName,
      splashTagline: splashTagline ?? this.splashTagline,
      signInTagline: signInTagline ?? this.signInTagline,
      registrationSubtitle: registrationSubtitle ?? this.registrationSubtitle,
      getHelpSubtitle: getHelpSubtitle ?? this.getHelpSubtitle,
      supportEmail: supportEmail ?? this.supportEmail,
      supportPhoneInsideUae:
          supportPhoneInsideUae ?? this.supportPhoneInsideUae,
      supportPhoneOutsideUae:
          supportPhoneOutsideUae ?? this.supportPhoneOutsideUae,
      careAcceptedTitle: careAcceptedTitle ?? this.careAcceptedTitle,
      aboutCareTitle: aboutCareTitle ?? this.aboutCareTitle,
      aboutCareUrl: aboutCareUrl ?? this.aboutCareUrl,
      talkToDoctorHeroTitle:
          talkToDoctorHeroTitle ?? this.talkToDoctorHeroTitle,
    );
  }
}
