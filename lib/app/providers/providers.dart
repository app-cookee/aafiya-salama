import 'package:aafiya_salama/app/locator/locator.dart';
import 'package:aafiya_salama/src/application/network_bloc/network_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

List<BlocProvider<dynamic>> get kBlocProviders => [
  BlocProvider<NetworkBloc>(create: (_) => getIt<NetworkBloc>()),
];
