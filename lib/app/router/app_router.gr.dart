// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:aafiya_salama/src/presentation/views/auth/create_account/create_account_screen.dart'
    as _i12;
import 'package:aafiya_salama/src/presentation/views/auth/create_new_password/create_new_password_screen.dart'
    as _i13;
import 'package:aafiya_salama/src/presentation/views/auth/get_help/get_help_screen.dart'
    as _i16;
import 'package:aafiya_salama/src/presentation/views/auth/otp_verification/otp_verification_screen.dart'
    as _i22;
import 'package:aafiya_salama/src/presentation/views/auth/pin_lock/pin_lock_screen.dart'
    as _i23;
import 'package:aafiya_salama/src/presentation/views/auth/sign_in/sign_in_screen.dart'
    as _i25;
import 'package:aafiya_salama/src/presentation/views/claims/approval_details_screen.dart'
    as _i4;
import 'package:aafiya_salama/src/presentation/views/claims/claim_details_screen.dart'
    as _i11;
import 'package:aafiya_salama/src/presentation/views/claims/models/claim_models.dart'
    as _i31;
import 'package:aafiya_salama/src/presentation/views/navigation/bottom_navigation_screen.dart'
    as _i6;
import 'package:aafiya_salama/src/presentation/views/notifications/notifications_screen.dart'
    as _i21;
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/app_settings_screen.dart'
    as _i3;
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/change_email_screen.dart'
    as _i7;
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/change_mobile_screen.dart'
    as _i8;
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/change_password_screen.dart'
    as _i9;
import 'package:aafiya_salama/src/presentation/views/profile/app_settings/change_pin_screen.dart'
    as _i10;
import 'package:aafiya_salama/src/presentation/views/profile/bank_accounts/add_bank_account_screen.dart'
    as _i1;
import 'package:aafiya_salama/src/presentation/views/profile/bank_accounts/bank_accounts_screen.dart'
    as _i5;
import 'package:aafiya_salama/src/presentation/views/profile/download_center/download_center_screen.dart'
    as _i14;
import 'package:aafiya_salama/src/presentation/views/profile/enquiries_complaints/add_enquiry_complaint_screen.dart'
    as _i2;
import 'package:aafiya_salama/src/presentation/views/profile/enquiries_complaints/enquiries_complaints_screen.dart'
    as _i15;
import 'package:aafiya_salama/src/presentation/views/profile/my_eprescriptions/my_eprescriptions_screen.dart'
    as _i17;
import 'package:aafiya_salama/src/presentation/views/profile/my_eprescriptions/new_eprescription_screen.dart'
    as _i20;
import 'package:aafiya_salama/src/presentation/views/profile/my_family/my_family_screen.dart'
    as _i18;
import 'package:aafiya_salama/src/presentation/views/profile/my_policy/my_policy_screen.dart'
    as _i19;
import 'package:aafiya_salama/src/presentation/views/providers/models/provider_models.dart'
    as _i32;
import 'package:aafiya_salama/src/presentation/views/providers/provider_details_screen.dart'
    as _i24;
import 'package:aafiya_salama/src/presentation/views/splash/splash_screen.dart'
    as _i26;
import 'package:aafiya_salama/src/presentation/views/submit_claim/submit_claim_screen.dart'
    as _i27;
import 'package:aafiya_salama/src/presentation/views/talk_to_doctor/talk_to_doctor_screen.dart'
    as _i28;
import 'package:auto_route/auto_route.dart' as _i29;
import 'package:flutter/material.dart' as _i30;

/// generated route for
/// [_i1.AddBankAccountScreen]
class AddBankAccountRoute extends _i29.PageRouteInfo<void> {
  const AddBankAccountRoute({List<_i29.PageRouteInfo>? children})
    : super(AddBankAccountRoute.name, initialChildren: children);

  static const String name = 'AddBankAccountRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i1.AddBankAccountScreen();
    },
  );
}

/// generated route for
/// [_i2.AddEnquiryComplaintScreen]
class AddEnquiryComplaintRoute extends _i29.PageRouteInfo<void> {
  const AddEnquiryComplaintRoute({List<_i29.PageRouteInfo>? children})
    : super(AddEnquiryComplaintRoute.name, initialChildren: children);

  static const String name = 'AddEnquiryComplaintRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i2.AddEnquiryComplaintScreen();
    },
  );
}

/// generated route for
/// [_i3.AppSettingsScreen]
class AppSettingsRoute extends _i29.PageRouteInfo<void> {
  const AppSettingsRoute({List<_i29.PageRouteInfo>? children})
    : super(AppSettingsRoute.name, initialChildren: children);

  static const String name = 'AppSettingsRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i3.AppSettingsScreen();
    },
  );
}

/// generated route for
/// [_i4.ApprovalDetailsScreen]
class ApprovalDetailsRoute
    extends _i29.PageRouteInfo<ApprovalDetailsRouteArgs> {
  ApprovalDetailsRoute({
    _i30.Key? key,
    required _i31.ClaimRecord record,
    List<_i29.PageRouteInfo>? children,
  }) : super(
         ApprovalDetailsRoute.name,
         args: ApprovalDetailsRouteArgs(key: key, record: record),
         initialChildren: children,
       );

  static const String name = 'ApprovalDetailsRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ApprovalDetailsRouteArgs>();
      return _i4.ApprovalDetailsScreen(key: args.key, record: args.record);
    },
  );
}

class ApprovalDetailsRouteArgs {
  const ApprovalDetailsRouteArgs({this.key, required this.record});

  final _i30.Key? key;

  final _i31.ClaimRecord record;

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
/// [_i5.BankAccountsScreen]
class BankAccountsRoute extends _i29.PageRouteInfo<void> {
  const BankAccountsRoute({List<_i29.PageRouteInfo>? children})
    : super(BankAccountsRoute.name, initialChildren: children);

  static const String name = 'BankAccountsRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i5.BankAccountsScreen();
    },
  );
}

/// generated route for
/// [_i6.BottomNavigationScreen]
class BottomNavigationRoute
    extends _i29.PageRouteInfo<BottomNavigationRouteArgs> {
  BottomNavigationRoute({
    _i30.Key? key,
    int selectedIndex = 0,
    List<_i29.PageRouteInfo>? children,
  }) : super(
         BottomNavigationRoute.name,
         args: BottomNavigationRouteArgs(
           key: key,
           selectedIndex: selectedIndex,
         ),
         initialChildren: children,
       );

  static const String name = 'BottomNavigationRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BottomNavigationRouteArgs>(
        orElse: () => const BottomNavigationRouteArgs(),
      );
      return _i6.BottomNavigationScreen(
        key: args.key,
        selectedIndex: args.selectedIndex,
      );
    },
  );
}

class BottomNavigationRouteArgs {
  const BottomNavigationRouteArgs({this.key, this.selectedIndex = 0});

  final _i30.Key? key;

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
/// [_i7.ChangeEmailScreen]
class ChangeEmailRoute extends _i29.PageRouteInfo<void> {
  const ChangeEmailRoute({List<_i29.PageRouteInfo>? children})
    : super(ChangeEmailRoute.name, initialChildren: children);

  static const String name = 'ChangeEmailRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i7.ChangeEmailScreen();
    },
  );
}

/// generated route for
/// [_i8.ChangeMobileScreen]
class ChangeMobileRoute extends _i29.PageRouteInfo<void> {
  const ChangeMobileRoute({List<_i29.PageRouteInfo>? children})
    : super(ChangeMobileRoute.name, initialChildren: children);

  static const String name = 'ChangeMobileRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i8.ChangeMobileScreen();
    },
  );
}

/// generated route for
/// [_i9.ChangePasswordScreen]
class ChangePasswordRoute extends _i29.PageRouteInfo<void> {
  const ChangePasswordRoute({List<_i29.PageRouteInfo>? children})
    : super(ChangePasswordRoute.name, initialChildren: children);

  static const String name = 'ChangePasswordRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i9.ChangePasswordScreen();
    },
  );
}

/// generated route for
/// [_i10.ChangePinScreen]
class ChangePinRoute extends _i29.PageRouteInfo<void> {
  const ChangePinRoute({List<_i29.PageRouteInfo>? children})
    : super(ChangePinRoute.name, initialChildren: children);

  static const String name = 'ChangePinRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i10.ChangePinScreen();
    },
  );
}

/// generated route for
/// [_i11.ClaimDetailsScreen]
class ClaimDetailsRoute extends _i29.PageRouteInfo<ClaimDetailsRouteArgs> {
  ClaimDetailsRoute({
    _i30.Key? key,
    required _i31.ClaimRecord record,
    List<_i29.PageRouteInfo>? children,
  }) : super(
         ClaimDetailsRoute.name,
         args: ClaimDetailsRouteArgs(key: key, record: record),
         initialChildren: children,
       );

  static const String name = 'ClaimDetailsRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ClaimDetailsRouteArgs>();
      return _i11.ClaimDetailsScreen(key: args.key, record: args.record);
    },
  );
}

class ClaimDetailsRouteArgs {
  const ClaimDetailsRouteArgs({this.key, required this.record});

  final _i30.Key? key;

  final _i31.ClaimRecord record;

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
/// [_i12.CreateAccountScreen]
class CreateAccountRoute extends _i29.PageRouteInfo<void> {
  const CreateAccountRoute({List<_i29.PageRouteInfo>? children})
    : super(CreateAccountRoute.name, initialChildren: children);

  static const String name = 'CreateAccountRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i12.CreateAccountScreen();
    },
  );
}

/// generated route for
/// [_i13.CreateNewPasswordScreen]
class CreateNewPasswordRoute extends _i29.PageRouteInfo<void> {
  const CreateNewPasswordRoute({List<_i29.PageRouteInfo>? children})
    : super(CreateNewPasswordRoute.name, initialChildren: children);

  static const String name = 'CreateNewPasswordRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i13.CreateNewPasswordScreen();
    },
  );
}

/// generated route for
/// [_i14.DownloadCenterScreen]
class DownloadCenterRoute extends _i29.PageRouteInfo<void> {
  const DownloadCenterRoute({List<_i29.PageRouteInfo>? children})
    : super(DownloadCenterRoute.name, initialChildren: children);

  static const String name = 'DownloadCenterRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i14.DownloadCenterScreen();
    },
  );
}

/// generated route for
/// [_i15.EnquiriesComplaintsScreen]
class EnquiriesComplaintsRoute extends _i29.PageRouteInfo<void> {
  const EnquiriesComplaintsRoute({List<_i29.PageRouteInfo>? children})
    : super(EnquiriesComplaintsRoute.name, initialChildren: children);

  static const String name = 'EnquiriesComplaintsRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i15.EnquiriesComplaintsScreen();
    },
  );
}

/// generated route for
/// [_i16.GetHelpScreen]
class GetHelpRoute extends _i29.PageRouteInfo<void> {
  const GetHelpRoute({List<_i29.PageRouteInfo>? children})
    : super(GetHelpRoute.name, initialChildren: children);

  static const String name = 'GetHelpRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i16.GetHelpScreen();
    },
  );
}

/// generated route for
/// [_i17.MyEPrescriptionsScreen]
class MyEPrescriptionsRoute extends _i29.PageRouteInfo<void> {
  const MyEPrescriptionsRoute({List<_i29.PageRouteInfo>? children})
    : super(MyEPrescriptionsRoute.name, initialChildren: children);

  static const String name = 'MyEPrescriptionsRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i17.MyEPrescriptionsScreen();
    },
  );
}

/// generated route for
/// [_i18.MyFamilyScreen]
class MyFamilyRoute extends _i29.PageRouteInfo<void> {
  const MyFamilyRoute({List<_i29.PageRouteInfo>? children})
    : super(MyFamilyRoute.name, initialChildren: children);

  static const String name = 'MyFamilyRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i18.MyFamilyScreen();
    },
  );
}

/// generated route for
/// [_i19.MyPolicyScreen]
class MyPolicyRoute extends _i29.PageRouteInfo<MyPolicyRouteArgs> {
  MyPolicyRoute({
    _i30.Key? key,
    String? memberName,
    String? memberId,
    List<_i29.PageRouteInfo>? children,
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

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MyPolicyRouteArgs>(
        orElse: () => const MyPolicyRouteArgs(),
      );
      return _i19.MyPolicyScreen(
        key: args.key,
        memberName: args.memberName,
        memberId: args.memberId,
      );
    },
  );
}

class MyPolicyRouteArgs {
  const MyPolicyRouteArgs({this.key, this.memberName, this.memberId});

  final _i30.Key? key;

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
/// [_i20.NewEPrescriptionScreen]
class NewEPrescriptionRoute extends _i29.PageRouteInfo<void> {
  const NewEPrescriptionRoute({List<_i29.PageRouteInfo>? children})
    : super(NewEPrescriptionRoute.name, initialChildren: children);

  static const String name = 'NewEPrescriptionRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i20.NewEPrescriptionScreen();
    },
  );
}

/// generated route for
/// [_i21.NotificationsScreen]
class NotificationsRoute extends _i29.PageRouteInfo<void> {
  const NotificationsRoute({List<_i29.PageRouteInfo>? children})
    : super(NotificationsRoute.name, initialChildren: children);

  static const String name = 'NotificationsRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i21.NotificationsScreen();
    },
  );
}

/// generated route for
/// [_i22.OtpVerificationScreen]
class OtpVerificationRoute
    extends _i29.PageRouteInfo<OtpVerificationRouteArgs> {
  OtpVerificationRoute({
    _i30.Key? key,
    required _i22.OtpFlow flow,
    String emailDestination = 'jhxxxx@gmail.com',
    String phoneDestination = '+971 985xxxxxxx',
    List<_i29.PageRouteInfo>? children,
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

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OtpVerificationRouteArgs>();
      return _i22.OtpVerificationScreen(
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

  final _i30.Key? key;

  final _i22.OtpFlow flow;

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
/// [_i23.PinLockScreen]
class PinLockRoute extends _i29.PageRouteInfo<void> {
  const PinLockRoute({List<_i29.PageRouteInfo>? children})
    : super(PinLockRoute.name, initialChildren: children);

  static const String name = 'PinLockRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i23.PinLockScreen();
    },
  );
}

/// generated route for
/// [_i24.ProviderDetailsScreen]
class ProviderDetailsRoute
    extends _i29.PageRouteInfo<ProviderDetailsRouteArgs> {
  ProviderDetailsRoute({
    _i30.Key? key,
    required _i32.HealthcareProvider provider,
    List<_i29.PageRouteInfo>? children,
  }) : super(
         ProviderDetailsRoute.name,
         args: ProviderDetailsRouteArgs(key: key, provider: provider),
         initialChildren: children,
       );

  static const String name = 'ProviderDetailsRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProviderDetailsRouteArgs>();
      return _i24.ProviderDetailsScreen(key: args.key, provider: args.provider);
    },
  );
}

class ProviderDetailsRouteArgs {
  const ProviderDetailsRouteArgs({this.key, required this.provider});

  final _i30.Key? key;

  final _i32.HealthcareProvider provider;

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
/// [_i25.SignInScreen]
class SignInRoute extends _i29.PageRouteInfo<void> {
  const SignInRoute({List<_i29.PageRouteInfo>? children})
    : super(SignInRoute.name, initialChildren: children);

  static const String name = 'SignInRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i25.SignInScreen();
    },
  );
}

/// generated route for
/// [_i26.SplashScreen]
class SplashRoute extends _i29.PageRouteInfo<void> {
  const SplashRoute({List<_i29.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i26.SplashScreen();
    },
  );
}

/// generated route for
/// [_i27.SubmitClaimScreen]
class SubmitClaimRoute extends _i29.PageRouteInfo<void> {
  const SubmitClaimRoute({List<_i29.PageRouteInfo>? children})
    : super(SubmitClaimRoute.name, initialChildren: children);

  static const String name = 'SubmitClaimRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i27.SubmitClaimScreen();
    },
  );
}

/// generated route for
/// [_i28.TalkToDoctorScreen]
class TalkToDoctorRoute extends _i29.PageRouteInfo<void> {
  const TalkToDoctorRoute({List<_i29.PageRouteInfo>? children})
    : super(TalkToDoctorRoute.name, initialChildren: children);

  static const String name = 'TalkToDoctorRoute';

  static _i29.PageInfo page = _i29.PageInfo(
    name,
    builder: (data) {
      return const _i28.TalkToDoctorScreen();
    },
  );
}
