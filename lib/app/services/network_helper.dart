import 'dart:async';

import 'package:aafiya_salama/src/application/network_bloc/network_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkHelper {
  const NetworkHelper._();

  static bool _isConnected(List<ConnectivityResult> results) {
    return results.any((result) => result != ConnectivityResult.none);
  }

  static StreamSubscription<List<ConnectivityResult>> observeNetwork(
    NetworkBloc bloc,
  ) {
    unawaited(checkConnectivity(bloc));
    return Connectivity().onConnectivityChanged.listen((results) {
      if (!bloc.isClosed) {
        bloc.add(NetworkEvent.notify(_isConnected(results)));
      }
    });
  }

  static Future<void> checkConnectivity(NetworkBloc bloc) async {
    try {
      final results = await Connectivity().checkConnectivity();
      if (!bloc.isClosed) {
        bloc.add(NetworkEvent.notify(_isConnected(results)));
      }
    } catch (_) {
      // Ignore platform channel errors in non-device environments.
    }
  }
}
