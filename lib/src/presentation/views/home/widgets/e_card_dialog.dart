import 'dart:math' as math;
import 'dart:ui';

import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_colors.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Full-screen blurred modal overlay displaying the member's digital E-Card
/// with a 3D flip entrance animation and floating close button.
class ECardDialog extends StatelessWidget {
  const ECardDialog({super.key});

  static void _dismissIfCurrent(BuildContext context) {
    final route = ModalRoute.of(context);
    if (route != null && route.isCurrent) {
      Navigator.of(context).pop();
    }
  }

  /// Presents the E-Card overlay over a blurred backdrop with a 3D flip.
  static Future<void> show(BuildContext context) {
    final colors = context.brandColors;

    return showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 450),
      pageBuilder: (dialogContext, animation, secondaryAnimation) {
        return const ECardDialog();
      },
      transitionBuilder: (dialogContext, animation, secondaryAnimation, child) {
        final isReversing = animation.status == AnimationStatus.reverse;
        final fadeValue = (isReversing ? Curves.easeIn : Curves.easeOut)
            .transform(animation.value.clamp(0.0, 1.0));
        final flipValue = (isReversing ? Curves.easeIn : Curves.easeOutBack)
            .transform(animation.value.clamp(0.0, 1.0));

        final angle = (1 - flipValue) * (math.pi / 2);
        final scale = 0.88 + (0.12 * flipValue);

        return Stack(
          fit: StackFit.expand,
          children: [
            Opacity(
              opacity: fadeValue,
              child: GestureDetector(
                onTap: () => _dismissIfCurrent(dialogContext),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
                  child: ColoredBox(
                    color: colors.shadowColor.withValues(alpha: 0.7),
                  ),
                ),
              ),
            ),
            Opacity(
              opacity: fadeValue,
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateY(angle)
                  ..scaleByDouble(scale, scale, 1.0, 1.0),
                child: child,
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;

    return SafeArea(
      child: Material(
        type: MaterialType.transparency,
        child: Center(
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TapScale(
                  onTap: () => _dismissIfCurrent(context),
                  child: ClipOval(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                      child: CustomPaint(
                        foregroundPainter: _GradientCircleBorderPainter(
                          strokeWidth: 1.dp,
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              AppColors.glassBorderStart,
                              AppColors.glassBorderEnd.withValues(alpha: 0.28),
                            ],
                          ).withOpacity(.25),
                        ),
                        child: Container(
                          width: 42.dp,
                          height: 42.dp,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: colors.onPrimary.withValues(alpha: 0.25),
                            shape: BoxShape.circle,
                          ),
                          child: SvgPicture.asset(
                            AppImages.icClose,
                            width: 24.dp,
                            height: 24.dp,
                            colorFilter: ColorFilter.mode(
                              colors.onPrimary,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Gap(16.dp),
                GestureDetector(
                  onTap: () {},
                  child: AspectRatio(
                    aspectRatio: 328 / 208.68,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16.dp),
                      child: Image.asset(
                        AppImages.cardDummy,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GradientCircleBorderPainter extends CustomPainter {
  const _GradientCircleBorderPainter({
    required this.strokeWidth,
    required this.gradient,
  });

  final double strokeWidth;
  final Gradient gradient;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..shader = gradient.createShader(rect);

    final radius = (size.shortestSide - strokeWidth) / 2;
    canvas.drawCircle(size.center(Offset.zero), radius, paint);
  }

  @override
  bool shouldRepaint(covariant _GradientCircleBorderPainter oldDelegate) {
    return oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.gradient != gradient;
  }
}
