import 'dart:async';

import 'package:aafiya_salama/app/services/network_helper.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'network_event.dart';
part 'network_state.dart';
part 'network_bloc.freezed.dart';

@injectable
class NetworkBloc extends Bloc<NetworkEvent, NetworkState> {
  NetworkBloc() : super(const NetworkState.initial()) {
    on<_Observe>(_onObserve);
    on<_Notify>(_onNotify);
  }

  StreamSubscription<List<ConnectivityResult>>? _subscription;

  void _onObserve(_Observe event, Emitter<NetworkState> emit) {
    _subscription?.cancel();
    _subscription = NetworkHelper.observeNetwork(this);
  }

  void _onNotify(_Notify event, Emitter<NetworkState> emit) {
    emit(
      event.isConnected
          ? const NetworkState.success()
          : const NetworkState.failure(),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
