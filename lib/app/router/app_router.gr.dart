// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:aafiya_salama/src/presentation/views/auth/create_account/create_account_screen.dart'
    as _i4;
import 'package:aafiya_salama/src/presentation/views/auth/create_new_password/create_new_password_screen.dart'
    as _i5;
import 'package:aafiya_salama/src/presentation/views/auth/get_help/get_help_screen.dart'
    as _i6;
import 'package:aafiya_salama/src/presentation/views/auth/otp_verification/otp_verification_screen.dart'
    as _i7;
import 'package:aafiya_salama/src/presentation/views/auth/sign_in/sign_in_screen.dart'
    as _i8;
import 'package:aafiya_salama/src/presentation/views/claims/approval_details_screen.dart'
    as _i1;
import 'package:aafiya_salama/src/presentation/views/claims/claim_details_screen.dart'
    as _i3;
import 'package:aafiya_salama/src/presentation/views/claims/models/claim_models.dart'
    as _i13;
import 'package:aafiya_salama/src/presentation/views/navigation/bottom_navigation_screen.dart'
    as _i2;
import 'package:aafiya_salama/src/presentation/views/splash/splash_screen.dart'
    as _i9;
import 'package:aafiya_salama/src/presentation/views/submit_claim/submit_claim_screen.dart'
    as _i10;
import 'package:auto_route/auto_route.dart' as _i11;
import 'package:flutter/material.dart' as _i12;

/// generated route for
/// [_i1.ApprovalDetailsScreen]
class ApprovalDetailsRoute
    extends _i11.PageRouteInfo<ApprovalDetailsRouteArgs> {
  ApprovalDetailsRoute({
    _i12.Key? key,
    required _i13.ClaimRecord record,
    List<_i11.PageRouteInfo>? children,
  }) : super(
         ApprovalDetailsRoute.name,
         args: ApprovalDetailsRouteArgs(key: key, record: record),
         initialChildren: children,
       );

  static const String name = 'ApprovalDetailsRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ApprovalDetailsRouteArgs>();
      return _i1.ApprovalDetailsScreen(key: args.key, record: args.record);
    },
  );
}

class ApprovalDetailsRouteArgs {
  const ApprovalDetailsRouteArgs({this.key, required this.record});

  final _i12.Key? key;

  final _i13.ClaimRecord record;

  @override
  String toString() {
    return 'ApprovalDetailsRouteArgs{key: $key, record: $record}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ApprovalDetailsRouteArgs) return false;
    return key == other.key && record == other.record;
  }

  @override
  int get hashCode => key.hashCode ^ record.hashCode;
}

/// generated route for
/// [_i2.BottomNavigationScreen]
class BottomNavigationRoute
    extends _i11.PageRouteInfo<BottomNavigationRouteArgs> {
  BottomNavigationRoute({
    _i12.Key? key,
    int selectedIndex = 0,
    List<_i11.PageRouteInfo>? children,
  }) : super(
         BottomNavigationRoute.name,
         args: BottomNavigationRouteArgs(
           key: key,
           selectedIndex: selectedIndex,
         ),
         initialChildren: children,
       );

  static const String name = 'BottomNavigationRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BottomNavigationRouteArgs>(
        orElse: () => const BottomNavigationRouteArgs(),
      );
      return _i2.BottomNavigationScreen(
        key: args.key,
        selectedIndex: args.selectedIndex,
      );
    },
  );
}

class BottomNavigationRouteArgs {
  const BottomNavigationRouteArgs({this.key, this.selectedIndex = 0});

  final _i12.Key? key;

  final int selectedIndex;

  @override
  String toString() {
    return 'BottomNavigationRouteArgs{key: $key, selectedIndex: $selectedIndex}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BottomNavigationRouteArgs) return false;
    return key == other.key && selectedIndex == other.selectedIndex;
  }

  @override
  int get hashCode => key.hashCode ^ selectedIndex.hashCode;
}

/// generated route for
/// [_i3.ClaimDetailsScreen]
class ClaimDetailsRoute extends _i11.PageRouteInfo<ClaimDetailsRouteArgs> {
  ClaimDetailsRoute({
    _i12.Key? key,
    required _i13.ClaimRecord record,
    List<_i11.PageRouteInfo>? children,
  }) : super(
         ClaimDetailsRoute.name,
         args: ClaimDetailsRouteArgs(key: key, record: record),
         initialChildren: children,
       );

  static const String name = 'ClaimDetailsRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ClaimDetailsRouteArgs>();
      return _i3.ClaimDetailsScreen(key: args.key, record: args.record);
    },
  );
}

class ClaimDetailsRouteArgs {
  const ClaimDetailsRouteArgs({this.key, required this.record});

  final _i12.Key? key;

  final _i13.ClaimRecord record;

  @override
  String toString() {
    return 'ClaimDetailsRouteArgs{key: $key, record: $record}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ClaimDetailsRouteArgs) return false;
    return key == other.key && record == other.record;
  }

  @override
  int get hashCode => key.hashCode ^ record.hashCode;
}

/// generated route for
/// [_i4.CreateAccountScreen]
class CreateAccountRoute extends _i11.PageRouteInfo<void> {
  const CreateAccountRoute({List<_i11.PageRouteInfo>? children})
    : super(CreateAccountRoute.name, initialChildren: children);

  static const String name = 'CreateAccountRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i4.CreateAccountScreen();
    },
  );
}

/// generated route for
/// [_i5.CreateNewPasswordScreen]
class CreateNewPasswordRoute extends _i11.PageRouteInfo<void> {
  const CreateNewPasswordRoute({List<_i11.PageRouteInfo>? children})
    : super(CreateNewPasswordRoute.name, initialChildren: children);

  static const String name = 'CreateNewPasswordRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i5.CreateNewPasswordScreen();
    },
  );
}

/// generated route for
/// [_i6.GetHelpScreen]
class GetHelpRoute extends _i11.PageRouteInfo<void> {
  const GetHelpRoute({List<_i11.PageRouteInfo>? children})
    : super(GetHelpRoute.name, initialChildren: children);

  static const String name = 'GetHelpRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i6.GetHelpScreen();
    },
  );
}

/// generated route for
/// [_i7.OtpVerificationScreen]
class OtpVerificationRoute
    extends _i11.PageRouteInfo<OtpVerificationRouteArgs> {
  OtpVerificationRoute({
    _i12.Key? key,
    required _i7.OtpFlow flow,
    String emailDestination = 'jhxxxx@gmail.com',
    String phoneDestination = '+971 985xxxxxxx',
    List<_i11.PageRouteInfo>? children,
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

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OtpVerificationRouteArgs>();
      return _i7.OtpVerificationScreen(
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

  final _i12.Key? key;

  final _i7.OtpFlow flow;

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
/// [_i8.SignInScreen]
class SignInRoute extends _i11.PageRouteInfo<void> {
  const SignInRoute({List<_i11.PageRouteInfo>? children})
    : super(SignInRoute.name, initialChildren: children);

  static const String name = 'SignInRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i8.SignInScreen();
    },
  );
}

/// generated route for
/// [_i9.SplashScreen]
class SplashRoute extends _i11.PageRouteInfo<void> {
  const SplashRoute({List<_i11.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i9.SplashScreen();
    },
  );
}

/// generated route for
/// [_i10.SubmitClaimScreen]
class SubmitClaimRoute extends _i11.PageRouteInfo<void> {
  const SubmitClaimRoute({List<_i11.PageRouteInfo>? children})
    : super(SubmitClaimRoute.name, initialChildren: children);

  static const String name = 'SubmitClaimRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i10.SubmitClaimScreen();
    },
  );
}
