// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:aafiya_salama/src/presentation/views/auth/create_account/create_account_screen.dart'
    as _i1;
import 'package:aafiya_salama/src/presentation/views/auth/create_new_password/create_new_password_screen.dart'
    as _i2;
import 'package:aafiya_salama/src/presentation/views/auth/get_help/get_help_screen.dart'
    as _i3;
import 'package:aafiya_salama/src/presentation/views/auth/otp_verification/otp_verification_screen.dart'
    as _i5;
import 'package:aafiya_salama/src/presentation/views/auth/sign_in/sign_in_screen.dart'
    as _i6;
import 'package:aafiya_salama/src/presentation/views/home/home_screen.dart'
    as _i4;
import 'package:aafiya_salama/src/presentation/views/splash/splash_screen.dart'
    as _i7;
import 'package:auto_route/auto_route.dart' as _i8;
import 'package:flutter/material.dart' as _i9;

/// generated route for
/// [_i1.CreateAccountScreen]
class CreateAccountRoute extends _i8.PageRouteInfo<void> {
  const CreateAccountRoute({List<_i8.PageRouteInfo>? children})
    : super(CreateAccountRoute.name, initialChildren: children);

  static const String name = 'CreateAccountRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i1.CreateAccountScreen();
    },
  );
}

/// generated route for
/// [_i2.CreateNewPasswordScreen]
class CreateNewPasswordRoute extends _i8.PageRouteInfo<void> {
  const CreateNewPasswordRoute({List<_i8.PageRouteInfo>? children})
    : super(CreateNewPasswordRoute.name, initialChildren: children);

  static const String name = 'CreateNewPasswordRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i2.CreateNewPasswordScreen();
    },
  );
}

/// generated route for
/// [_i3.GetHelpScreen]
class GetHelpRoute extends _i8.PageRouteInfo<void> {
  const GetHelpRoute({List<_i8.PageRouteInfo>? children})
    : super(GetHelpRoute.name, initialChildren: children);

  static const String name = 'GetHelpRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i3.GetHelpScreen();
    },
  );
}

/// generated route for
/// [_i4.HomeScreen]
class HomeRoute extends _i8.PageRouteInfo<void> {
  const HomeRoute({List<_i8.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i4.HomeScreen();
    },
  );
}

/// generated route for
/// [_i5.OtpVerificationScreen]
class OtpVerificationRoute extends _i8.PageRouteInfo<OtpVerificationRouteArgs> {
  OtpVerificationRoute({
    _i9.Key? key,
    required _i5.OtpFlow flow,
    String emailDestination = 'jhxxxx@gmail.com',
    String phoneDestination = '+971 985xxxxxxx',
    List<_i8.PageRouteInfo>? children,
  }) : super(
         OtpVerificationRoute.name,
         args: OtpVerificationRouteArgs(
           key: key,
           flow: flow,
           emailDestination: emailDestination,
           phoneDestination: phoneDestination,
         ),
         initialChildren: children,
       );

  static const String name = 'OtpVerificationRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OtpVerificationRouteArgs>();
      return _i5.OtpVerificationScreen(
        key: args.key,
        flow: args.flow,
        emailDestination: args.emailDestination,
        phoneDestination: args.phoneDestination,
      );
    },
  );
}

class OtpVerificationRouteArgs {
  const OtpVerificationRouteArgs({
    this.key,
    required this.flow,
    this.emailDestination = 'jhxxxx@gmail.com',
    this.phoneDestination = '+971 985xxxxxxx',
  });

  final _i9.Key? key;

  final _i5.OtpFlow flow;

  final String emailDestination;

  final String phoneDestination;

  @override
  String toString() {
    return 'OtpVerificationRouteArgs{key: $key, flow: $flow, emailDestination: $emailDestination, phoneDestination: $phoneDestination}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OtpVerificationRouteArgs) return false;
    return key == other.key &&
        flow == other.flow &&
        emailDestination == other.emailDestination &&
        phoneDestination == other.phoneDestination;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      flow.hashCode ^
      emailDestination.hashCode ^
      phoneDestination.hashCode;
}

/// generated route for
/// [_i6.SignInScreen]
class SignInRoute extends _i8.PageRouteInfo<void> {
  const SignInRoute({List<_i8.PageRouteInfo>? children})
    : super(SignInRoute.name, initialChildren: children);

  static const String name = 'SignInRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i6.SignInScreen();
    },
  );
}

/// generated route for
/// [_i7.SplashScreen]
class SplashRoute extends _i8.PageRouteInfo<void> {
  const SplashRoute({List<_i8.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return const _i7.SplashScreen();
    },
  );
}
