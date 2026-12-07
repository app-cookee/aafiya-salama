import 'package:aafiya_salama/app/flavors/brand_config.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/flavors/brands/salama_brand.dart';
import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/app/services/locale_service.dart';
import 'package:aafiya_salama/l10n/app_localizations.dart';
import 'package:aafiya_salama/src/application/network_bloc/network_bloc.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/no_network_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await LocalStorage.init();
    if (!getIt.isRegistered<BrandConfig>()) {
      getIt.registerSingleton<BrandConfig>(salamaBrandConfig);
    }
    if (!getIt.isRegistered<LocaleService>()) {
      getIt.registerSingleton<LocaleService>(LocaleService());
    }
  });

  testWidgets('NoNetworkWidget responds to NetworkBloc failure and recovery', (
    tester,
  ) async {
    final bloc = NetworkBloc();
    addTearDown(bloc.close);

    await tester.pumpWidget(
      TheResponsiveBuilder(
        baselineWidth: 376,
        baselineHeight: 812,
        builder: (context, orientation, screenType) {
          return BlocProvider<NetworkBloc>.value(
            value: bloc,
            child: MaterialApp(
              locale: const Locale('en'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              theme: ThemeData.light().copyWith(
                extensions: const [BrandColors.base],
              ),
              home: BlocBuilder<NetworkBloc, NetworkState>(
                builder: (context, state) {
                  return Stack(
                    children: [
                      const Scaffold(body: Center(child: Text('Online Home'))),
                      if (state is NetworkFailure)
                        const Positioned.fill(child: NoNetworkWidget()),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Online Home'), findsOneWidget);
    expect(find.text('Try again'), findsNothing);

    bloc.add(const NetworkEvent.notify(false));
    await tester.pumpAndSettle();

    expect(
      find.text('check your internet connection and try again'),
      findsOneWidget,
    );
    expect(find.text('Try again'), findsOneWidget);

    await tester.tap(find.text('Try again'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));

    bloc.add(const NetworkEvent.notify(true));
    await tester.pumpAndSettle();

    expect(find.text('Online Home'), findsOneWidget);
    expect(find.text('Try again'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
