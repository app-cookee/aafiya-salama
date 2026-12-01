// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:aafiya_salama/app/services/api_services/api_service.dart'
    as _i427;
import 'package:aafiya_salama/app/services/locale_service.dart' as _i1;
import 'package:aafiya_salama/src/application/network_bloc/network_bloc.dart'
    as _i87;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i87.NetworkBloc>(() => _i87.NetworkBloc());
    gh.lazySingleton<_i427.Api>(() => _i427.Api());
    gh.lazySingleton<_i1.LocaleService>(() => _i1.LocaleService());
    return this;
  }
}
