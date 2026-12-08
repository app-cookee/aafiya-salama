import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

/// Shared helper to open the device phone dialer or email client, falling back
/// to copying the contact value to clipboard if no handler is available.
class ContactLauncherHelper {
  const ContactLauncherHelper._();

  static Future<void> launchPhoneDialer(
    BuildContext context,
    String phone,
  ) async {
    final sanitized = phone.replaceAll(RegExp(r'[^\d+]'), '');
    final uri = Uri(scheme: 'tel', path: sanitized);
    await _launchOrCopy(context, uri: uri, fallbackValue: phone);
  }

  static Future<void> launchEmailApp(BuildContext context, String email) async {
    final uri = Uri(scheme: 'mailto', path: email);
    await _launchOrCopy(context, uri: uri, fallbackValue: email);
  }

  static Future<void> launchWebUrl(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    await _launchOrCopy(context, uri: uri, fallbackValue: url);
  }

  static Future<void> _launchOrCopy(
    BuildContext context, {
    required Uri uri,
    required String fallbackValue,
  }) async {
    var launched = false;
    try {
      launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      launched = false;
    }
    if (!launched && context.mounted) {
      await Clipboard.setData(ClipboardData(text: fallbackValue));
      if (!context.mounted) return;
      CustomToast.show(
        context,
        title: context.l10n.toastCopiedTitle,
        message: context.l10n.copiedToClipboard(fallbackValue),
        type: ToastType.success,
      );
    }
  }
}
