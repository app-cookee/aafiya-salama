import 'dart:async';

import 'package:aafiya_salama/src/application/network_bloc/network_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkHelper {
  const NetworkHelper._();

  static StreamSubscription<List<ConnectivityResult>> observeNetwork(
    NetworkBloc bloc,
  ) {
    return Connectivity().onConnectivityChanged.listen((results) {
      final result = results.isNotEmpty
          ? results.first
          : ConnectivityResult.none;
      bloc.add(NetworkEvent.notify(result != ConnectivityResult.none));
    });
  }
}
