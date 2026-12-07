import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/l10n/app_localizations.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_dropdown_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

void main() {
  testWidgets('CustomDropdownField opens Dialog and selects option', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(376 * 3, 812 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    final selectedNotifier = ValueNotifier<String?>('Option A');
    addTearDown(selectedNotifier.dispose);

    await tester.pumpWidget(
      TheResponsiveBuilder(
        baselineWidth: 376,
        baselineHeight: 812,
        builder: (context, orientation, screenType) {
          return MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: ThemeData.light().copyWith(
              extensions: const [BrandColors.base],
            ),
            home: Scaffold(
              body: ValueListenableBuilder<String?>(
                valueListenable: selectedNotifier,
                builder: (context, selected, _) {
                  return CustomDropdownField<String>(
                    label: 'Country',
                    sheetTitle: 'Select Country',
                    options: const ['Option A', 'Option B', 'Option C'],
                    selectedValue: selected,
                    labelBuilder: (v) => v,
                    onChanged: (v) => selectedNotifier.value = v,
                  );
                },
              ),
            ),
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsOneWidget);
    expect(find.text('Select Country'), findsOneWidget);
    expect(find.text('Option B'), findsOneWidget);

    await tester.tap(find.text('Option B'));
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsNothing);
    expect(selectedNotifier.value, 'Option B');
  });
}
