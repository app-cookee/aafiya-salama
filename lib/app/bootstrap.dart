import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:aafiya_salama/app/app.dart';
import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/services/api_services/environment/env_config.dart';
import 'package:aafiya_salama/app/services/biometric_service.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:window_size/window_size.dart';

class AppBlocObserver extends BlocObserver {
  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log('Bloc error in ${bloc.runtimeType}: $error', stackTrace: stackTrace);
    super.onError(bloc, error, stackTrace);
  }
}

Future<void> bootstrap(BrandConfig brandConfig) async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    debugPrint('FlutterError: ${details.exceptionAsString()}');
    if (details.stack != null) {
      debugPrint(details.stack.toString());
    }
    log(
      'FlutterError: ${details.exceptionAsString()}',
      stackTrace: details.stack,
    );
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    debugPrint('Uncaught async error: $error\n$stack');
    log('Uncaught async error: $error', stackTrace: stack);
    return true;
  };

  Bloc.observer = AppBlocObserver();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  const envName = String.fromEnvironment('ENV', defaultValue: 'staging');
  final env = Env.values.firstWhere(
    (e) => e.name == envName,
    orElse: () => Env.staging,
  );
  EnvConfiguration().init(env, overrides: brandConfig.envOverrides);

  await LocalStorage.init();
  unawaited(BiometricService.isSupported());
  getIt.registerSingleton<BrandConfig>(brandConfig);
  configureDependencies();

  if (!kIsWeb && Platform.isWindows) {
    final screen = await getCurrentScreen();
    if (screen != null) {
      const width = 392.0;
      const height = 851.0;

      setWindowFrame(
        Rect.fromLTWH(
          screen.frame.right - width,
          screen.frame.top,
          width,
          height,
        ),
      );
    }
  }

  runApp(MyApp());
}
