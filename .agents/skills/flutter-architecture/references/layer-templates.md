# Layer & Code Templates

Canonical templates matching the project stack (`flutter_bloc`, `freezed` 3.x, `injectable`, `get_it`, `auto_route`, `dio`, `ValueNotifier`, `flutter_localizations`).

---

## 1. `Status` Sealed Union (`lib/app/constants/status/status.dart`)

Use `sealed class` with Dart 3 exhaustive `switch` patterns (verified on `freezed` 3.2.x / Dart 3.13):

```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'status.freezed.dart';

@freezed
sealed class Status with _$Status {
  const Status._();

  const factory Status.initial() = StatusInitial;
  const factory Status.loading() = StatusLoading;
  const factory Status.success() = StatusSuccess;
  const factory Status.failure(String errorMessage) = StatusFailure;
  const factory Status.authFailure(String errorMessage) = StatusAuthFailure;

  String get errorMessage => switch (this) {
        StatusFailure(:final errorMessage) => errorMessage,
        StatusAuthFailure(:final errorMessage) => errorMessage,
        _ => '',
      };
}
```

---

## 2. Bootstrap (`lib/app/bootstrap.dart`) & App (`lib/app/app.dart`)

### `bootstrap.dart`
Includes portrait lock, `FlutterError.onError`, `PlatformDispatcher.instance.onError`, `BlocObserver`, `BrandConfig` DI registration, `EnvConfiguration` (`staging` default), and `LocalStorage.init()`:

```dart
import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
    log('FlutterError: ${details.exceptionAsString()}', stackTrace: details.stack);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    log('Uncaught async error: $error', stackTrace: stack);
    return true;
  };

  Bloc.observer = AppBlocObserver();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  const envName = String.fromEnvironment('ENV', defaultValue: 'staging');
  EnvConfiguration().init(Env.values.byName(envName), overrides: brandConfig.envOverrides);

  if (Platform.isAndroid || Platform.isIOS) {
    await Firebase.initializeApp(
      options: brandConfig.firebaseOptions ?? DefaultFirebaseOptions.currentPlatform,
    );
  }

  getIt.registerSingleton<BrandConfig>(brandConfig);
  configureDependencies();
  await LocalStorage.init();

  runApp(MyApp(initialLocale: _loadSavedLocale()));
}
```

### Locale Switching Without `setState` (`lib/app/app.dart` + `l10n_ext.dart`)
Never store `_locale` with `setState` in `MyAppState`, and **never** pass `AppLocalizations` through `auto_route` page arguments:

```dart
// lib/src/presentation/core/extensions/l10n_ext.dart
import 'package:flutter/widgets.dart';
import 'package:aafiya_salama/l10n/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
```

In `MyApp`, drive `MaterialApp.router(locale: ...)` with a `ValueNotifier<Locale>` (wrapped in `ValueListenableBuilder<Locale>`), and expose a controller/notifier via `getIt` so any settings screen can switch between `Locale('en')` and `Locale('ar')` and persist to `LocalStorage`.

---

## 3. Domain & Infrastructure (`i_<feature>_repository.dart`)

### `lib/src/domain/repositories/<feature>_repository.dart`
```dart
abstract class ExampleRepository {
  Future<List<ExampleModel>> fetchItems();
}
```

### `lib/src/infrastructure/repositories/i_<feature>_repository.dart`
Keep file naming `i_<feature>_repository.dart` with class `<Feature>RepositoryImpl`:

```dart
import 'package:injectable/injectable.dart';

@LazySingleton(as: ExampleRepository)
class ExampleRepositoryImpl implements ExampleRepository {
  ExampleRepositoryImpl(this._api);

  final Api _api;

  @override
  Future<List<ExampleModel>> fetchItems() async {
    final response = await _api.profile.get(ApiEndpoints.items);
    final list = response.data['data'] as List<dynamic>;
    return list
        .map((e) => ExampleModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
```

### Networking & Error Mapping
- `ErrorApiInterceptor` maps `DioException` network/HTTP codes into typed `DioException` subclasses (`BadRequestException`, `NoInternetConnectionException`, `DeadlineExceededException`, etc.) with user-readable `toString()` messages, and handles `401` token refresh / session reset.
- In Blocs, convert `DioException` / unexpected errors into clean messages (never leak raw stack traces or `Exception:` prefixes to UI widgets).

---

## 4. Application Layer (`@injectable` Bloc + `Freezed`)

**IMPORTANT:** Always use `@injectable` (factory) — **never** `@LazySingleton()` — on blocs provided via `BlocProvider(create:)`, because `BlocProvider` calls `bloc.close()` on dispose.

```dart
part of 'example_bloc.dart';

@freezed
sealed class ExampleEvent with _$ExampleEvent {
  const factory ExampleEvent.fetchItems() = _FetchItems;
}

@freezed
abstract class ExampleState with _$ExampleState {
  const factory ExampleState({
    required Status fetchStatus,
    @Default([]) List<ExampleModel> items,
  }) = _ExampleState;

  factory ExampleState.initial() => ExampleState(
        fetchStatus: const Status.initial(),
      );
}
```

```dart
@injectable
class ExampleBloc extends Bloc<ExampleEvent, ExampleState> {
  ExampleBloc(this._repository) : super(ExampleState.initial()) {
    on<_FetchItems>(_onFetchItems);
  }

  final ExampleRepository _repository;

  Future<void> _onFetchItems(
    _FetchItems event,
    Emitter<ExampleState> emit,
  ) async {
    emit(state.copyWith(fetchStatus: const Status.loading()));
    try {
      final items = await _repository.fetchItems();
      emit(state.copyWith(
        fetchStatus: const Status.success(),
        items: items,
      ));
    } on DioException catch (e) {
      emit(state.copyWith(fetchStatus: Status.failure(e.toString())));
    } catch (_) {
      emit(state.copyWith(
        fetchStatus: const Status.failure('Something went wrong. Please try again.'),
      ));
    }
  }
}
```

Register in `lib/app/providers/providers.dart`:
```dart
BlocProvider<ExampleBloc>(create: (_) => getIt<ExampleBloc>()),
```

---

## 5. Presentation Layer (`ValueNotifier` + Dart `switch`, Zero `setState`)

### `ValueNotifier` Loopholes to Avoid
- **NO `StatefulBuilder` / `StateSetter`** (that is `setState` in disguise).
- **NO in-place mutation** like `_items.value.add(x);` — `ValueNotifier` checks `==`. Always assign a new list/value: `_items.value = [..._items.value, x];`.
- Use `ListenableBuilder(listenable: Listenable.merge([_a, _b]), builder: ...)` to combine multiple notifiers cleanly.

### Screen Template (`@RoutePage()`)
```dart
@RoutePage()
class ExampleScreen extends StatefulWidget {
  const ExampleScreen({super.key});

  @override
  State<ExampleScreen> createState() => _ExampleScreenState();
}

class _ExampleScreenState extends State<ExampleScreen> {
  final ValueNotifier<int> _selectedTab = ValueNotifier<int>(0);
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _selectedTab.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(6.h),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.dp),
            child: ValueListenableBuilder<int>(
              valueListenable: _selectedTab,
              builder: (context, tabIndex, _) {
                return Row(
                  children: [
                    _TabChip(
                      label: l10n.tabAll,
                      isSelected: tabIndex == 0,
                      onTap: () => _selectedTab.value = 0,
                    ),
                    Gap(8.dp),
                    _TabChip(
                      label: l10n.tabSaved,
                      isSelected: tabIndex == 1,
                      onTap: () => _selectedTab.value = 1,
                    ),
                  ],
                );
              },
            ),
          ),
          Gap(16.dp),
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                16.dp,
                0,
                16.dp,
                16.dp + context.bottomSafeArea,
              ),
              child: BlocBuilder<ExampleBloc, ExampleState>(
                builder: (context, state) {
                  return switch (state.fetchStatus) {
                    StatusLoading() => const Center(child: CircularProgressIndicator()),
                    StatusFailure(:final errorMessage) => _RetryView(
                        message: errorMessage,
                        onRetry: () => context
                            .read<ExampleBloc>()
                            .add(const ExampleEvent.fetchItems()),
                      ),
                    _ when state.items.isEmpty => _EmptyView(label: l10n.emptyState),
                    _ => ListView.separated(
                        itemCount: state.items.length,
                        separatorBuilder: (_, _) => Gap(12.dp),
                        itemBuilder: (context, index) =>
                            ExampleCard(item: state.items[index]),
                      ),
                  };
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
```
