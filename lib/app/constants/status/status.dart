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
