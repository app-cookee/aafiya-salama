// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:aafiya_salama/src/presentation/views/auth/create_account/create_account_screen.dart'
    as _i11;
import 'package:aafiya_salama/src/presentation/views/auth/create_new_password/create_new_password_screen.dart'
    as _i12;
import 'package:aafiya_salama/src/presentation/views/auth/get_help/get_help_screen.dart'
    as _i14;
import 'package:aafiya_salama/src/presentation/views/auth/otp_verification/otp_verification_screen.dart'
    as _i19;
import 'package:aafiya_salama/src/presentation/views/auth/sign_in/sign_in_screen.dart'
    as _i21;
import 'package:aafiya_salama/src/presentation/views/claims/approval_details_screen.dart'
    as _i3;
import 'package:aafiya_salama/src/presentation/views/claims/claim_details_screen.dart'
    as _i10;
import 'package:aafiya_salama/src/presentation/views/claims/models/claim_models.dart'
    as _i27;
import 'package:aafiya_salama/src/presentation/views/navigation/bottom_navigation_screen.dart'
    as _i5;
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/app_settings_screen.dart'
    as _i2;
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/change_email_screen.dart'
    as _i6;
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/change_mobile_screen.dart'
    as _i7;
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/change_password_screen.dart'
    as _i8;
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/change_pin_screen.dart'
    as _i9;
import 'package:aafiya_salama/src/presentation/views/profile/bank_accounts/add_bank_account_screen.dart'
    as _i1;
import 'package:aafiya_salama/src/presentation/views/profile/bank_accounts/bank_accounts_screen.dart'
    as _i4;
import 'package:aafiya_salama/src/presentation/views/profile/download_center/download_center_screen.dart'
    as _i13;
import 'package:aafiya_salama/src/presentation/views/profile/my_eprescriptions/my_eprescriptions_screen.dart'
    as _i15;
import 'package:aafiya_salama/src/presentation/views/profile/my_eprescriptions/new_eprescription_screen.dart'
    as _i18;
import 'package:aafiya_salama/src/presentation/views/profile/my_family/my_family_screen.dart'
    as _i16;
import 'package:aafiya_salama/src/presentation/views/profile/my_policy/my_policy_screen.dart'
    as _i17;
import 'package:aafiya_salama/src/presentation/views/providers/models/provider_models.dart'
    as _i28;
import 'package:aafiya_salama/src/presentation/views/providers/provider_details_screen.dart'
    as _i20;
import 'package:aafiya_salama/src/presentation/views/splash/splash_screen.dart'
    as _i22;
import 'package:aafiya_salama/src/presentation/views/submit_claim/submit_claim_screen.dart'
    as _i23;
import 'package:aafiya_salama/src/presentation/views/talk_to_doctor/talk_to_doctor_screen.dart'
    as _i24;
import 'package:auto_route/auto_route.dart' as _i25;
import 'package:flutter/material.dart' as _i26;

/// generated route for
/// [_i1.AddBankAccountScreen]
class AddBankAccountRoute extends _i25.PageRouteInfo<void> {
  const AddBankAccountRoute({List<_i25.PageRouteInfo>? children})
    : super(AddBankAccountRoute.name, initialChildren: children);

  static const String name = 'AddBankAccountRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i1.AddBankAccountScreen();
    },
  );
}

/// generated route for
/// [_i2.AppSettingsScreen]
class AppSettingsRoute extends _i25.PageRouteInfo<void> {
  const AppSettingsRoute({List<_i25.PageRouteInfo>? children})
    : super(AppSettingsRoute.name, initialChildren: children);

  static const String name = 'AppSettingsRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i2.AppSettingsScreen();
    },
  );
}

/// generated route for
/// [_i3.ApprovalDetailsScreen]
class ApprovalDetailsRoute
    extends _i25.PageRouteInfo<ApprovalDetailsRouteArgs> {
  ApprovalDetailsRoute({
    _i26.Key? key,
    required _i27.ClaimRecord record,
    List<_i25.PageRouteInfo>? children,
  }) : super(
         ApprovalDetailsRoute.name,
         args: ApprovalDetailsRouteArgs(key: key, record: record),
         initialChildren: children,
       );

  static const String name = 'ApprovalDetailsRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ApprovalDetailsRouteArgs>();
      return _i3.ApprovalDetailsScreen(key: args.key, record: args.record);
    },
  );
}

class ApprovalDetailsRouteArgs {
  const ApprovalDetailsRouteArgs({this.key, required this.record});

  final _i26.Key? key;

  final _i27.ClaimRecord record;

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
/// [_i4.BankAccountsScreen]
class BankAccountsRoute extends _i25.PageRouteInfo<void> {
  const BankAccountsRoute({List<_i25.PageRouteInfo>? children})
    : super(BankAccountsRoute.name, initialChildren: children);

  static const String name = 'BankAccountsRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i4.BankAccountsScreen();
    },
  );
}

/// generated route for
/// [_i5.BottomNavigationScreen]
class BottomNavigationRoute
    extends _i25.PageRouteInfo<BottomNavigationRouteArgs> {
  BottomNavigationRoute({
    _i26.Key? key,
    int selectedIndex = 0,
    List<_i25.PageRouteInfo>? children,
  }) : super(
         BottomNavigationRoute.name,
         args: BottomNavigationRouteArgs(
           key: key,
           selectedIndex: selectedIndex,
         ),
         initialChildren: children,
       );

  static const String name = 'BottomNavigationRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BottomNavigationRouteArgs>(
        orElse: () => const BottomNavigationRouteArgs(),
      );
      return _i5.BottomNavigationScreen(
        key: args.key,
        selectedIndex: args.selectedIndex,
      );
    },
  );
}

class BottomNavigationRouteArgs {
  const BottomNavigationRouteArgs({this.key, this.selectedIndex = 0});

  final _i26.Key? key;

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
/// [_i6.ChangeEmailScreen]
class ChangeEmailRoute extends _i25.PageRouteInfo<void> {
  const ChangeEmailRoute({List<_i25.PageRouteInfo>? children})
    : super(ChangeEmailRoute.name, initialChildren: children);

  static const String name = 'ChangeEmailRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i6.ChangeEmailScreen();
    },
  );
}

/// generated route for
/// [_i7.ChangeMobileScreen]
class ChangeMobileRoute extends _i25.PageRouteInfo<void> {
  const ChangeMobileRoute({List<_i25.PageRouteInfo>? children})
    : super(ChangeMobileRoute.name, initialChildren: children);

  static const String name = 'ChangeMobileRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i7.ChangeMobileScreen();
    },
  );
}

/// generated route for
/// [_i8.ChangePasswordScreen]
class ChangePasswordRoute extends _i25.PageRouteInfo<void> {
  const ChangePasswordRoute({List<_i25.PageRouteInfo>? children})
    : super(ChangePasswordRoute.name, initialChildren: children);

  static const String name = 'ChangePasswordRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i8.ChangePasswordScreen();
    },
  );
}

/// generated route for
/// [_i9.ChangePinScreen]
class ChangePinRoute extends _i25.PageRouteInfo<void> {
  const ChangePinRoute({List<_i25.PageRouteInfo>? children})
    : super(ChangePinRoute.name, initialChildren: children);

  static const String name = 'ChangePinRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i9.ChangePinScreen();
    },
  );
}

/// generated route for
/// [_i10.ClaimDetailsScreen]
class ClaimDetailsRoute extends _i25.PageRouteInfo<ClaimDetailsRouteArgs> {
  ClaimDetailsRoute({
    _i26.Key? key,
    required _i27.ClaimRecord record,
    List<_i25.PageRouteInfo>? children,
  }) : super(
         ClaimDetailsRoute.name,
         args: ClaimDetailsRouteArgs(key: key, record: record),
         initialChildren: children,
       );

  static const String name = 'ClaimDetailsRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ClaimDetailsRouteArgs>();
      return _i10.ClaimDetailsScreen(key: args.key, record: args.record);
    },
  );
}

class ClaimDetailsRouteArgs {
  const ClaimDetailsRouteArgs({this.key, required this.record});

  final _i26.Key? key;

  final _i27.ClaimRecord record;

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
/// [_i11.CreateAccountScreen]
class CreateAccountRoute extends _i25.PageRouteInfo<void> {
  const CreateAccountRoute({List<_i25.PageRouteInfo>? children})
    : super(CreateAccountRoute.name, initialChildren: children);

  static const String name = 'CreateAccountRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i11.CreateAccountScreen();
    },
  );
}

/// generated route for
/// [_i12.CreateNewPasswordScreen]
class CreateNewPasswordRoute extends _i25.PageRouteInfo<void> {
  const CreateNewPasswordRoute({List<_i25.PageRouteInfo>? children})
    : super(CreateNewPasswordRoute.name, initialChildren: children);

  static const String name = 'CreateNewPasswordRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i12.CreateNewPasswordScreen();
    },
  );
}

/// generated route for
/// [_i13.DownloadCenterScreen]
class DownloadCenterRoute extends _i25.PageRouteInfo<void> {
  const DownloadCenterRoute({List<_i25.PageRouteInfo>? children})
    : super(DownloadCenterRoute.name, initialChildren: children);

  static const String name = 'DownloadCenterRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i13.DownloadCenterScreen();
    },
  );
}

/// generated route for
/// [_i14.GetHelpScreen]
class GetHelpRoute extends _i25.PageRouteInfo<void> {
  const GetHelpRoute({List<_i25.PageRouteInfo>? children})
    : super(GetHelpRoute.name, initialChildren: children);

  static const String name = 'GetHelpRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i14.GetHelpScreen();
    },
  );
}

/// generated route for
/// [_i15.MyEPrescriptionsScreen]
class MyEPrescriptionsRoute extends _i25.PageRouteInfo<void> {
  const MyEPrescriptionsRoute({List<_i25.PageRouteInfo>? children})
    : super(MyEPrescriptionsRoute.name, initialChildren: children);

  static const String name = 'MyEPrescriptionsRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i15.MyEPrescriptionsScreen();
    },
  );
}

/// generated route for
/// [_i16.MyFamilyScreen]
class MyFamilyRoute extends _i25.PageRouteInfo<void> {
  const MyFamilyRoute({List<_i25.PageRouteInfo>? children})
    : super(MyFamilyRoute.name, initialChildren: children);

  static const String name = 'MyFamilyRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i16.MyFamilyScreen();
    },
  );
}

/// generated route for
/// [_i17.MyPolicyScreen]
class MyPolicyRoute extends _i25.PageRouteInfo<MyPolicyRouteArgs> {
  MyPolicyRoute({
    _i26.Key? key,
    String? memberName,
    String? memberId,
    List<_i25.PageRouteInfo>? children,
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

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MyPolicyRouteArgs>(
        orElse: () => const MyPolicyRouteArgs(),
      );
      return _i17.MyPolicyScreen(
        key: args.key,
        memberName: args.memberName,
        memberId: args.memberId,
      );
    },
  );
}

class MyPolicyRouteArgs {
  const MyPolicyRouteArgs({this.key, this.memberName, this.memberId});

  final _i26.Key? key;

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
/// [_i18.NewEPrescriptionScreen]
class NewEPrescriptionRoute extends _i25.PageRouteInfo<void> {
  const NewEPrescriptionRoute({List<_i25.PageRouteInfo>? children})
    : super(NewEPrescriptionRoute.name, initialChildren: children);

  static const String name = 'NewEPrescriptionRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i18.NewEPrescriptionScreen();
    },
  );
}

/// generated route for
/// [_i19.OtpVerificationScreen]
class OtpVerificationRoute
    extends _i25.PageRouteInfo<OtpVerificationRouteArgs> {
  OtpVerificationRoute({
    _i26.Key? key,
    required _i19.OtpFlow flow,
    String emailDestination = 'jhxxxx@gmail.com',
    String phoneDestination = '+971 985xxxxxxx',
    List<_i25.PageRouteInfo>? children,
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

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OtpVerificationRouteArgs>();
      return _i19.OtpVerificationScreen(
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

  final _i26.Key? key;

  final _i19.OtpFlow flow;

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
/// [_i20.ProviderDetailsScreen]
class ProviderDetailsRoute
    extends _i25.PageRouteInfo<ProviderDetailsRouteArgs> {
  ProviderDetailsRoute({
    _i26.Key? key,
    required _i28.HealthcareProvider provider,
    List<_i25.PageRouteInfo>? children,
  }) : super(
         ProviderDetailsRoute.name,
         args: ProviderDetailsRouteArgs(key: key, provider: provider),
         initialChildren: children,
       );

  static const String name = 'ProviderDetailsRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProviderDetailsRouteArgs>();
      return _i20.ProviderDetailsScreen(key: args.key, provider: args.provider);
    },
  );
}

class ProviderDetailsRouteArgs {
  const ProviderDetailsRouteArgs({this.key, required this.provider});

  final _i26.Key? key;

  final _i28.HealthcareProvider provider;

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
/// [_i21.SignInScreen]
class SignInRoute extends _i25.PageRouteInfo<void> {
  const SignInRoute({List<_i25.PageRouteInfo>? children})
    : super(SignInRoute.name, initialChildren: children);

  static const String name = 'SignInRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i21.SignInScreen();
    },
  );
}

/// generated route for
/// [_i22.SplashScreen]
class SplashRoute extends _i25.PageRouteInfo<void> {
  const SplashRoute({List<_i25.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i22.SplashScreen();
    },
  );
}

/// generated route for
/// [_i23.SubmitClaimScreen]
class SubmitClaimRoute extends _i25.PageRouteInfo<void> {
  const SubmitClaimRoute({List<_i25.PageRouteInfo>? children})
    : super(SubmitClaimRoute.name, initialChildren: children);

  static const String name = 'SubmitClaimRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i23.SubmitClaimScreen();
    },
  );
}

/// generated route for
/// [_i24.TalkToDoctorScreen]
class TalkToDoctorRoute extends _i25.PageRouteInfo<void> {
  const TalkToDoctorRoute({List<_i25.PageRouteInfo>? children})
    : super(TalkToDoctorRoute.name, initialChildren: children);

  static const String name = 'TalkToDoctorRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i24.TalkToDoctorScreen();
    },
  );
}
