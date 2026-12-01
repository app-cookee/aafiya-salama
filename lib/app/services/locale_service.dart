import 'package:aafiya_salama/app/constants/storage_constants.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LocaleService {
  LocaleService()
    : localeNotifier = ValueNotifier<Locale>(
        Locale(LocalStorage.getString(StorageKey.localeCode) ?? 'en'),
      );

  final ValueNotifier<Locale> localeNotifier;

  Future<void> setLocale(Locale locale) async {
    if (localeNotifier.value == locale) return;
    localeNotifier.value = locale;
    await LocalStorage.setString(StorageKey.localeCode, locale.languageCode);
  }
}
