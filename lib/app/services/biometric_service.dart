import 'package:aafiya_salama/app/constants/storage_constants.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:local_auth/local_auth.dart';

/// Helper for checking device biometric support, persisting user preference,
/// and prompting Face ID / fingerprint authentication.
class BiometricService {
  const BiometricService._();

  static final LocalAuthentication _auth = LocalAuthentication();
  static bool? _cachedIsSupported;

  @visibleForTesting
  static bool? debugIsSupportedOverride;

  @visibleForTesting
  static Future<bool> Function(String reason)? debugAuthenticateOverride;

  static bool get isEnabled =>
      LocalStorage.getBool(StorageKey.useBiometrics) ?? false;

  static Future<bool> setEnabled(bool enabled) =>
      LocalStorage.setBool(StorageKey.useBiometrics, enabled);

  /// Synchronously returns the last known biometric support state (cached at
  /// app startup) so screens render without first-frame layout pop-in.
  static bool get isSupportedCached =>
      debugIsSupportedOverride ?? _cachedIsSupported ?? false;

  static Future<bool> isSupported({bool forceRefresh = false}) async {
    if (debugIsSupportedOverride != null) {
      return debugIsSupportedOverride!;
    }
    if (!forceRefresh && _cachedIsSupported != null) {
      return _cachedIsSupported!;
    }
    try {
      final canCheck = await _auth.canCheckBiometrics;
      final isDeviceSupported = await _auth.isDeviceSupported();
      if (!canCheck || !isDeviceSupported) {
        _cachedIsSupported = false;
        return false;
      }
      final available = await _auth.getAvailableBiometrics();
      final supported = available.isNotEmpty;
      _cachedIsSupported = supported;
      return supported;
    } catch (_) {
      _cachedIsSupported = false;
      return false;
    }
  }

  static Future<bool> authenticate(String localizedReason) async {
    if (debugAuthenticateOverride != null) {
      return debugAuthenticateOverride!(localizedReason);
    }
    try {
      return await _auth.authenticate(
        localizedReason: localizedReason,
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );
    } catch (_) {
      return false;
    }
  }
}
