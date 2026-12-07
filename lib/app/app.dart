import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/providers/providers.dart';
import 'package:aafiya_salama/app/router/app_router.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/app/theme/app_themes.dart';
import 'package:aafiya_salama/l10n/app_localizations.dart';
import 'package:aafiya_salama/src/application/network_bloc/network_bloc.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/no_network_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final AppRouter _appRouter = AppRouter.instance;

  @override
  Widget build(BuildContext context) {
    final brandConfig = getIt<BrandConfig>();
    final localeService = getIt<LocaleService>();

    return TheResponsiveBuilder(
      enableTextScaleFactor: false,
      baselineHeight: 812,
      baselineWidth: 376,
      builder: (context, orientation, screenType) {
        return MultiBlocProvider(
          providers: kBlocProviders,
          child: ValueListenableBuilder<Locale>(
            valueListenable: localeService.localeNotifier,
            builder: (context, locale, _) {
              return MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: TextScaler.noScaling),
                child: MaterialApp.router(
                  routerConfig: _appRouter.config(),
                  title: locale.languageCode == 'ar'
                      ? brandConfig.strings.appName.ar
                      : brandConfig.strings.appName.en,
                  theme: AppThemes.buildLightTheme(
                    brandConfig: brandConfig,
                    locale: locale,
                  ),
                  locale: locale,
                  localizationsDelegates: const [
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  supportedLocales: const [Locale('en'), Locale('ar')],
                  debugShowCheckedModeBanner: false,
                  builder: (context, child) {
                    return AnnotatedRegion<SystemUiOverlayStyle>(
                      value: const SystemUiOverlayStyle(
                        statusBarColor: Colors.transparent,
                        statusBarIconBrightness: Brightness.dark,
                        statusBarBrightness: Brightness.light,
                        systemNavigationBarColor: Colors.transparent,
                        systemNavigationBarIconBrightness: Brightness.dark,
                      ),
                      child: BlocBuilder<NetworkBloc, NetworkState>(
                        builder: (context, networkState) {
                          return Stack(
                            children: [
                              child ?? const SizedBox.shrink(),
                              if (networkState is NetworkFailure)
                                Positioned.fill(
                                  child: Overlay(
                                    initialEntries: [
                                      OverlayEntry(
                                        builder: (_) => const NoNetworkWidget(),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    );
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}
