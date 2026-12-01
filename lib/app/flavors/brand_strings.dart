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
    this.supportEmail = 'support@salamacare.com',
  });

  final LocalizedText appName;
  final LocalizedText splashTagline;
  final String supportEmail;

  BrandStrings copyWith({
    LocalizedText? appName,
    LocalizedText? splashTagline,
    String? supportEmail,
  }) {
    return BrandStrings(
      appName: appName ?? this.appName,
      splashTagline: splashTagline ?? this.splashTagline,
      supportEmail: supportEmail ?? this.supportEmail,
    );
  }
}
