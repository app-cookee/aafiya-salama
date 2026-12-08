import 'dart:async';

import 'package:aafiya_salama/app/constants/storage_constants.dart';
import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/application/network_bloc/network_bloc.dart';
import 'package:aafiya_salama/src/presentation/views/splash/widgets/medical_pulse_line.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const Duration _entranceDuration = Duration(milliseconds: 1400);
  static const Duration _autoNavigateDelay = Duration(milliseconds: 5500);

  late final AnimationController _entranceController;
  late final Animation<double> _logoOpacity;
  late final Animation<double> _logoScale;
  late final Animation<double> _taglineOpacity;
  late final Animation<Offset> _taglineSlide;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: _entranceDuration,
    );

    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
      ),
    );
    _logoScale = Tween<double>(begin: 0.65, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.0, 0.60, curve: Curves.easeOutBack),
      ),
    );

    _taglineOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.42, 0.90, curve: Curves.easeOut),
      ),
    );
    _taglineSlide =
        Tween<Offset>(begin: const Offset(0.0, 0.35), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _entranceController,
            curve: const Interval(0.42, 0.95, curve: Curves.easeOutCubic),
          ),
        );

    _navigationTimer = Timer(_autoNavigateDelay, _navigateToSignIn);
    WidgetsBinding.instance.addPostFrameCallback((_) => _startEntrance());
  }

  void _navigateToSignIn() {
    if (!mounted) return;
    final isLoggedIn = LocalStorage.getBool(StorageKey.isLoggedIn) ?? false;
    final savedPin = LocalStorage.getString(StorageKey.appPin);
    final hasPin = savedPin != null && savedPin.length == 4;

    if (!isLoggedIn) {
      context.router.replace(const SignInRoute());
    } else if (hasPin) {
      context.router.replace(const PinLockRoute());
    } else {
      context.router.replace(BottomNavigationRoute());
    }
  }

  Future<void> _startEntrance() async {
    if (!mounted) return;
    context.read<NetworkBloc>().add(const NetworkEvent.observe());

    final logoPath = getIt<BrandConfig>().assets.splashLogo;
    try {
      await precacheImage(AssetImage(logoPath), context);
    } catch (_) {
      // Proceed even if precaching fails so the splash never stalls.
    }

    // Brief settle so cold-start / Windows frame setup doesn't swallow the fade-in.
    await Future<void>.delayed(const Duration(milliseconds: 120));
    if (!mounted) return;
    await _entranceController.forward();
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final brandConfig = getIt<BrandConfig>();
    final colors = context.brandColors;

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: SafeArea(
        top: false,
        minimum: EdgeInsets.only(bottom: 24.dp),
        child: Column(
          children: [
            const Spacer(flex: 333),
            FadeTransition(
              opacity: _logoOpacity,
              child: ScaleTransition(
                scale: _logoScale,
                child: Image.asset(
                  brandConfig.assets.splashLogo,
                  width: 270.dp,
                  height: 111.dp,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Gap(24.dp),
            FadeTransition(
              opacity: _taglineOpacity,
              child: SlideTransition(
                position: _taglineSlide,
                child: Padding(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
                  child: Text(
                    brandConfig.strings.splashTagline.resolve(context),
                    textAlign: TextAlign.center,
                    style: AppTypography.semiBold(context)
                        .copyWith(fontSize: 17.sp, color: colors.textPrimary),
                  ),
                ),
              ),
            ),
            const Spacer(flex: 246),
            const MedicalPulseLine(),
            Gap(16.dp),
          ],
        ),
      ),
    );
  }
}
