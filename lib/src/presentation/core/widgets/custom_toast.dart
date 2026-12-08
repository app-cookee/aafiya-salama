import 'dart:async';

import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Semantic variant for [CustomToast].
enum ToastType { success, error, info }

/// Reusable top-overlay toast matching Figma (`1118:1867`) that slides down
/// from above the viewport with a tinted gradient, 4.dp bottom accent border,
/// 36.dp circular icon, bold title, and description.
class CustomToast {
  const CustomToast._();

  static OverlayEntry? _activeEntry;

  static void dismiss() {
    final entry = _activeEntry;
    _activeEntry = null;
    if (entry != null && entry.mounted) {
      entry.remove();
    }
  }

  static void show(
    BuildContext context, {
    required String message,
    String? title,
    bool isError = false,
    ToastType? type,
    Color? backgroundColor,
    Duration duration = const Duration(seconds: 3),
  }) {
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;

    dismiss();

    final resolvedType = type ?? (isError ? ToastType.error : ToastType.info);

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _TopToastBanner(
        title: title,
        message: message,
        type: resolvedType,
        backgroundColor: backgroundColor,
        duration: duration,
        onDismiss: () {
          if (identical(_activeEntry, entry)) {
            _activeEntry = null;
          }
          if (entry.mounted) {
            entry.remove();
          }
        },
      ),
    );

    _activeEntry = entry;
    overlay.insert(entry);
  }
}

class _TopToastBanner extends StatefulWidget {
  const _TopToastBanner({
    required this.message,
    required this.type,
    required this.duration,
    required this.onDismiss,
    this.title,
    this.backgroundColor,
  });

  final String? title;
  final String message;
  final ToastType type;
  final Color? backgroundColor;
  final Duration duration;
  final VoidCallback onDismiss;

  @override
  State<_TopToastBanner> createState() => _TopToastBannerState();
}

class _TopToastBannerState extends State<_TopToastBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  Timer? _dismissTimer;
  bool _isDismissing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
      reverseDuration: const Duration(milliseconds: 260),
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, -1.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Curves.easeOutCubic,
            reverseCurve: Curves.easeInCubic,
          ),
        );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
      reverseCurve: Curves.easeIn,
    );
    _scaleAnimation = Tween<double>(begin: 0.96, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      ),
    );

    _controller.forward();
    _dismissTimer = Timer(widget.duration, _dismissWithAnimation);
  }

  Future<void> _dismissWithAnimation() async {
    if (_isDismissing || !mounted) return;
    _isDismissing = true;
    _dismissTimer?.cancel();
    await _controller.reverse();
    if (mounted) {
      widget.onDismiss();
    }
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    final (
      Color accentColor,
      Color startTint,
      String iconAsset,
      String defaultTitle,
    ) = switch (widget.type) {
      ToastType.success => (
        colors.tealAccent,
        Color.lerp(colors.tealAccent, colors.cardBg, 0.88) ?? colors.cardBg,
        AppImages.icCheckCircle,
        l10n.toastSuccessTitle,
      ),
      ToastType.error => (
        colors.error,
        Color.lerp(colors.error, colors.cardBg, 0.90) ?? colors.cardBg,
        AppImages.icXCircle,
        l10n.toastErrorTitle,
      ),
      ToastType.info => (
        colors.primary,
        colors.cardBg,
        AppImages.icAlertCircle,
        l10n.toastInfoTitle,
      ),
    };

    final effectiveTitle = (widget.title != null && widget.title!.isNotEmpty)
        ? widget.title!
        : defaultTitle;

    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.dp, 6.h, 16.dp, 0),
        child: SlideTransition(
          position: _slideAnimation,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Material(
                color: Colors.transparent,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _dismissWithAnimation,
                  onVerticalDragEnd: (details) {
                    if ((details.primaryVelocity ?? 0) < -100) {
                      _dismissWithAnimation();
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: widget.backgroundColor ?? colors.cardBg,
                      gradient: widget.backgroundColor == null
                          ? LinearGradient(
                              begin: AlignmentDirectional.centerStart,
                              end: AlignmentDirectional.centerEnd,
                              colors: [startTint, colors.cardBg],
                            )
                          : null,
                      borderRadius: BorderRadius.circular(16.dp),
                      boxShadow: [
                        BoxShadow(
                          color: colors.shadowColor.withValues(alpha: 0.14),
                          offset: Offset(0, 8.dp),
                          blurRadius: 20.dp,
                        ),
                      ],
                    ),
                    foregroundDecoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.dp),
                      border: Border(
                        bottom: BorderSide(color: accentColor, width: 4.dp),
                      ),
                    ),
                    padding: EdgeInsetsDirectional.all(12.dp),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          iconAsset,
                          width: 36.dp,
                          height: 36.dp,
                          colorFilter: ColorFilter.mode(
                            accentColor,
                            BlendMode.srcIn,
                          ),
                        ),
                        Gap(8.dp),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                effectiveTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.semiBold(context).copyWith(
                                  fontSize: 16.sp,
                                  letterSpacing: (-0.048).sp,
                                  color: colors.textPrimary,
                                ),
                              ),
                              Text(
                                widget.message,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.regular(context).copyWith(
                                  fontSize: 12.sp,
                                  letterSpacing: (-0.036).sp,
                                  color: colors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
