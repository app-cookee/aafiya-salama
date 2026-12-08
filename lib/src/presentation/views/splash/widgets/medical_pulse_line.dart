import 'dart:math' as math;

import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Hospital cardiac-monitor ECG sweep animation over the exact Figma pulse SVG.
class MedicalPulseLine extends StatefulWidget {
  const MedicalPulseLine({this.repeatCount, this.onCompleted, super.key});

  /// Number of full sweep cycles to play before invoking [onCompleted].
  /// When null, the animation repeats indefinitely.
  final int? repeatCount;

  /// Called once [repeatCount] full sweep cycles finish.
  final VoidCallback? onCompleted;

  @override
  State<MedicalPulseLine> createState() => _MedicalPulseLineState();
}

class _MedicalPulseLineState extends State<MedicalPulseLine>
    with SingleTickerProviderStateMixin {
  static const Duration _sweepDuration = Duration(milliseconds: 2400);

  late final AnimationController _controller;
  int _completedCycles = 0;
  bool _completionNotified = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _sweepDuration);
    if (widget.repeatCount == null) {
      _controller.repeat();
    } else {
      _controller.addStatusListener(_handleStatusChanged);
      _controller.forward();
    }
  }

  void _handleStatusChanged(AnimationStatus status) {
    if (status != AnimationStatus.completed) return;
    _completedCycles += 1;
    if (_completedCycles >= (widget.repeatCount ?? 0)) {
      if (!_completionNotified) {
        _completionNotified = true;
        widget.onCompleted?.call();
      }
      return;
    }
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_handleStatusChanged);
    _controller.dispose();
    super.dispose();
  }

  double _heartBeatScale(double t) {
    // Double-peak cardiac lub-dub right as the scan beam crosses center (0.46..0.60).
    if (t >= 0.46 && t <= 0.52) {
      final p = (t - 0.46) / 0.06;
      return 1.0 + 0.055 * math.sin(p * math.pi);
    }
    if (t > 0.53 && t <= 0.59) {
      final p = (t - 0.53) / 0.06;
      return 1.0 + 0.035 * math.sin(p * math.pi);
    }
    return 1.0;
  }

  @override
  Widget build(BuildContext context) {
    final primary = context.brandColors.primary;
    final svgWidth = 439.dp;
    final svgHeight = 28.dp;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox(
        width: double.infinity,
        height: svgHeight,
        child: ClipRect(
          child: OverflowBox(
            maxWidth: svgWidth,
            minWidth: svgWidth,
            maxHeight: svgHeight,
            minHeight: svgHeight,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final t = _controller.value;
                final head = -0.06 + t * 1.12;
                final trailStart = (head - 0.36).clamp(0.0, 1.0);
                final headClamped = head.clamp(0.0, 1.0);
                final gapStart = (head + 0.008).clamp(0.0, 1.0);
                final gapEnd = (head + 0.075).clamp(0.0, 1.0);
                final recover = (head + 0.11).clamp(0.0, 1.0);

                return Transform.scale(
                  scale: _heartBeatScale(t),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      ShaderMask(
                        blendMode: BlendMode.dstIn,
                        shaderCallback: (bounds) {
                          return LinearGradient(
                            colors: [
                              Colors.white.withValues(alpha: 0.18),
                              Colors.white.withValues(alpha: 0.28),
                              Colors.white,
                              Colors.white.withValues(alpha: 0.04),
                              Colors.white.withValues(alpha: 0.04),
                              Colors.white.withValues(alpha: 0.18),
                              Colors.white.withValues(alpha: 0.18),
                            ],
                            stops: [
                              0.0,
                              trailStart,
                              headClamped,
                              gapStart,
                              gapEnd,
                              recover,
                              1.0,
                            ],
                          ).createShader(bounds);
                        },
                        child: child!,
                      ),
                      if (head >= 0.0 && head <= 1.0)
                        Positioned(
                          left: (head * svgWidth) - 6.dp,
                          top: (svgHeight * (13 / 28)) - 6.dp,
                          child: IgnorePointer(
                            child: Container(
                              width: 12.dp,
                              height: 12.dp,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    primary.withValues(alpha: 0.9),
                                    primary.withValues(alpha: 0.35),
                                    primary.withValues(alpha: 0.0),
                                  ],
                                  stops: const [0.0, 0.45, 1.0],
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
              child: SvgPicture.asset(
                AppImages.splashPulseLine,
                width: svgWidth,
                height: svgHeight,
                fit: BoxFit.fill,
                colorFilter: ColorFilter.mode(primary, BlendMode.srcIn),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
