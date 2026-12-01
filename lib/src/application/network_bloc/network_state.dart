part of 'network_bloc.dart';

@freezed
sealed class NetworkState with _$NetworkState {
  const factory NetworkState.initial() = NetworkInitial;
  const factory NetworkState.success() = NetworkSuccess;
  const factory NetworkState.failure() = NetworkFailure;
}
