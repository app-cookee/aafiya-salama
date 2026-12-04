// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:aafiya_salama/src/presentation/views/auth/create_account/create_account_screen.dart'
    as _i6;
import 'package:aafiya_salama/src/presentation/views/auth/create_new_password/create_new_password_screen.dart'
    as _i7;
import 'package:aafiya_salama/src/presentation/views/auth/get_help/get_help_screen.dart'
    as _i8;
import 'package:aafiya_salama/src/presentation/views/auth/otp_verification/otp_verification_screen.dart'
    as _i11;
import 'package:aafiya_salama/src/presentation/views/auth/sign_in/sign_in_screen.dart'
    as _i13;
import 'package:aafiya_salama/src/presentation/views/claims/approval_details_screen.dart'
    as _i2;
import 'package:aafiya_salama/src/presentation/views/claims/claim_details_screen.dart'
    as _i5;
import 'package:aafiya_salama/src/presentation/views/claims/models/claim_models.dart'
    as _i19;
import 'package:aafiya_salama/src/presentation/views/navigation/bottom_navigation_screen.dart'
    as _i4;
import 'package:aafiya_salama/src/presentation/views/profile/bank_accounts/add_bank_account_screen.dart'
    as _i1;
import 'package:aafiya_salama/src/presentation/views/profile/bank_accounts/bank_accounts_screen.dart'
    as _i3;
import 'package:aafiya_salama/src/presentation/views/profile/my_family/my_family_screen.dart'
    as _i9;
import 'package:aafiya_salama/src/presentation/views/profile/my_policy/my_policy_screen.dart'
    as _i10;
import 'package:aafiya_salama/src/presentation/views/providers/models/provider_models.dart'
    as _i20;
import 'package:aafiya_salama/src/presentation/views/providers/provider_details_screen.dart'
    as _i12;
import 'package:aafiya_salama/src/presentation/views/splash/splash_screen.dart'
    as _i14;
import 'package:aafiya_salama/src/presentation/views/submit_claim/submit_claim_screen.dart'
    as _i15;
import 'package:aafiya_salama/src/presentation/views/talk_to_doctor/talk_to_doctor_screen.dart'
    as _i16;
import 'package:auto_route/auto_route.dart' as _i17;
import 'package:flutter/material.dart' as _i18;

/// generated route for
/// [_i1.AddBankAccountScreen]
class AddBankAccountRoute extends _i17.PageRouteInfo<void> {
  const AddBankAccountRoute({List<_i17.PageRouteInfo>? children})
    : super(AddBankAccountRoute.name, initialChildren: children);

  static const String name = 'AddBankAccountRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i1.AddBankAccountScreen();
    },
  );
}

/// generated route for
/// [_i2.ApprovalDetailsScreen]
class ApprovalDetailsRoute
    extends _i17.PageRouteInfo<ApprovalDetailsRouteArgs> {
  ApprovalDetailsRoute({
    _i18.Key? key,
    required _i19.ClaimRecord record,
    List<_i17.PageRouteInfo>? children,
  }) : super(
         ApprovalDetailsRoute.name,
         args: ApprovalDetailsRouteArgs(key: key, record: record),
         initialChildren: children,
       );

  static const String name = 'ApprovalDetailsRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ApprovalDetailsRouteArgs>();
      return _i2.ApprovalDetailsScreen(key: args.key, record: args.record);
    },
  );
}

class ApprovalDetailsRouteArgs {
  const ApprovalDetailsRouteArgs({this.key, required this.record});

  final _i18.Key? key;

  final _i19.ClaimRecord record;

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
/// [_i3.BankAccountsScreen]
class BankAccountsRoute extends _i17.PageRouteInfo<void> {
  const BankAccountsRoute({List<_i17.PageRouteInfo>? children})
    : super(BankAccountsRoute.name, initialChildren: children);

  static const String name = 'BankAccountsRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i3.BankAccountsScreen();
    },
  );
}

/// generated route for
/// [_i4.BottomNavigationScreen]
class BottomNavigationRoute
    extends _i17.PageRouteInfo<BottomNavigationRouteArgs> {
  BottomNavigationRoute({
    _i18.Key? key,
    int selectedIndex = 0,
    List<_i17.PageRouteInfo>? children,
  }) : super(
         BottomNavigationRoute.name,
         args: BottomNavigationRouteArgs(
           key: key,
           selectedIndex: selectedIndex,
         ),
         initialChildren: children,
       );

  static const String name = 'BottomNavigationRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BottomNavigationRouteArgs>(
        orElse: () => const BottomNavigationRouteArgs(),
      );
      return _i4.BottomNavigationScreen(
        key: args.key,
        selectedIndex: args.selectedIndex,
      );
    },
  );
}

class BottomNavigationRouteArgs {
  const BottomNavigationRouteArgs({this.key, this.selectedIndex = 0});

  final _i18.Key? key;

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
/// [_i5.ClaimDetailsScreen]
class ClaimDetailsRoute extends _i17.PageRouteInfo<ClaimDetailsRouteArgs> {
  ClaimDetailsRoute({
    _i18.Key? key,
    required _i19.ClaimRecord record,
    List<_i17.PageRouteInfo>? children,
  }) : super(
         ClaimDetailsRoute.name,
         args: ClaimDetailsRouteArgs(key: key, record: record),
         initialChildren: children,
       );

  static const String name = 'ClaimDetailsRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ClaimDetailsRouteArgs>();
      return _i5.ClaimDetailsScreen(key: args.key, record: args.record);
    },
  );
}

class ClaimDetailsRouteArgs {
  const ClaimDetailsRouteArgs({this.key, required this.record});

  final _i18.Key? key;

  final _i19.ClaimRecord record;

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
/// [_i6.CreateAccountScreen]
class CreateAccountRoute extends _i17.PageRouteInfo<void> {
  const CreateAccountRoute({List<_i17.PageRouteInfo>? children})
    : super(CreateAccountRoute.name, initialChildren: children);

  static const String name = 'CreateAccountRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i6.CreateAccountScreen();
    },
  );
}

/// generated route for
/// [_i7.CreateNewPasswordScreen]
class CreateNewPasswordRoute extends _i17.PageRouteInfo<void> {
  const CreateNewPasswordRoute({List<_i17.PageRouteInfo>? children})
    : super(CreateNewPasswordRoute.name, initialChildren: children);

  static const String name = 'CreateNewPasswordRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i7.CreateNewPasswordScreen();
    },
  );
}

/// generated route for
/// [_i8.GetHelpScreen]
class GetHelpRoute extends _i17.PageRouteInfo<void> {
  const GetHelpRoute({List<_i17.PageRouteInfo>? children})
    : super(GetHelpRoute.name, initialChildren: children);

  static const String name = 'GetHelpRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i8.GetHelpScreen();
    },
  );
}

/// generated route for
/// [_i9.MyFamilyScreen]
class MyFamilyRoute extends _i17.PageRouteInfo<void> {
  const MyFamilyRoute({List<_i17.PageRouteInfo>? children})
    : super(MyFamilyRoute.name, initialChildren: children);

  static const String name = 'MyFamilyRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i9.MyFamilyScreen();
    },
  );
}

/// generated route for
/// [_i10.MyPolicyScreen]
class MyPolicyRoute extends _i17.PageRouteInfo<MyPolicyRouteArgs> {
  MyPolicyRoute({
    _i18.Key? key,
    String? memberName,
    String? memberId,
    List<_i17.PageRouteInfo>? children,
  }) : super(
         MyPolicyRoute.name,
         args: MyPolicyRouteArgs(
           key: key,
           memberName: memberName,
           memberId: memberId,
         ),
         initialChildren: children,
       );

  static const String name = 'MyPolicyRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MyPolicyRouteArgs>(
        orElse: () => const MyPolicyRouteArgs(),
      );
      return _i10.MyPolicyScreen(
        key: args.key,
        memberName: args.memberName,
        memberId: args.memberId,
      );
    },
  );
}

class MyPolicyRouteArgs {
  const MyPolicyRouteArgs({this.key, this.memberName, this.memberId});

  final _i18.Key? key;

  final String? memberName;

  final String? memberId;

  @override
  String toString() {
    return 'MyPolicyRouteArgs{key: $key, memberName: $memberName, memberId: $memberId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MyPolicyRouteArgs) return false;
    return key == other.key &&
        memberName == other.memberName &&
        memberId == other.memberId;
  }

  @override
  int get hashCode => key.hashCode ^ memberName.hashCode ^ memberId.hashCode;
}

/// generated route for
/// [_i11.OtpVerificationScreen]
class OtpVerificationRoute
    extends _i17.PageRouteInfo<OtpVerificationRouteArgs> {
  OtpVerificationRoute({
    _i18.Key? key,
    required _i11.OtpFlow flow,
    String emailDestination = 'jhxxxx@gmail.com',
    String phoneDestination = '+971 985xxxxxxx',
    List<_i17.PageRouteInfo>? children,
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

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OtpVerificationRouteArgs>();
      return _i11.OtpVerificationScreen(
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

  final _i18.Key? key;

  final _i11.OtpFlow flow;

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
/// [_i12.ProviderDetailsScreen]
class ProviderDetailsRoute
    extends _i17.PageRouteInfo<ProviderDetailsRouteArgs> {
  ProviderDetailsRoute({
    _i18.Key? key,
    required _i20.HealthcareProvider provider,
    List<_i17.PageRouteInfo>? children,
  }) : super(
         ProviderDetailsRoute.name,
         args: ProviderDetailsRouteArgs(key: key, provider: provider),
         initialChildren: children,
       );

  static const String name = 'ProviderDetailsRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProviderDetailsRouteArgs>();
      return _i12.ProviderDetailsScreen(key: args.key, provider: args.provider);
    },
  );
}

class ProviderDetailsRouteArgs {
  const ProviderDetailsRouteArgs({this.key, required this.provider});

  final _i18.Key? key;

  final _i20.HealthcareProvider provider;

  @override
  String toString() {
    return 'ProviderDetailsRouteArgs{key: $key, provider: $provider}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProviderDetailsRouteArgs) return false;
    return key == other.key && provider == other.provider;
  }

  @override
  int get hashCode => key.hashCode ^ provider.hashCode;
}

/// generated route for
/// [_i13.SignInScreen]
class SignInRoute extends _i17.PageRouteInfo<void> {
  const SignInRoute({List<_i17.PageRouteInfo>? children})
    : super(SignInRoute.name, initialChildren: children);

  static const String name = 'SignInRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i13.SignInScreen();
    },
  );
}

/// generated route for
/// [_i14.SplashScreen]
class SplashRoute extends _i17.PageRouteInfo<void> {
  const SplashRoute({List<_i17.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i14.SplashScreen();
    },
  );
}

/// generated route for
/// [_i15.SubmitClaimScreen]
class SubmitClaimRoute extends _i17.PageRouteInfo<void> {
  const SubmitClaimRoute({List<_i17.PageRouteInfo>? children})
    : super(SubmitClaimRoute.name, initialChildren: children);

  static const String name = 'SubmitClaimRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i15.SubmitClaimScreen();
    },
  );
}

/// generated route for
/// [_i16.TalkToDoctorScreen]
class TalkToDoctorRoute extends _i17.PageRouteInfo<void> {
  const TalkToDoctorRoute({List<_i17.PageRouteInfo>? children})
    : super(TalkToDoctorRoute.name, initialChildren: children);

  static const String name = 'TalkToDoctorRoute';

  static _i17.PageInfo page = _i17.PageInfo(
    name,
    builder: (data) {
      return const _i16.TalkToDoctorScreen();
    },
  );
}
