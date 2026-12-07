import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';

@AutoRouterConfig(replaceInRouteName: 'View|Page|Screen,Route')
class AppRouter extends RootStackRouter {
  static final AppRouter _instance = AppRouter._internal();
  factory AppRouter() => _instance;
  AppRouter._internal();

  static AppRouter get instance => _instance;

  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, path: '/', initial: true),
    AutoRoute(page: SignInRoute.page, path: '/sign-in'),
    AutoRoute(page: PinLockRoute.page, path: '/pin-lock'),
    AutoRoute(page: CreateAccountRoute.page, path: '/create-account'),
    AutoRoute(page: OtpVerificationRoute.page, path: '/otp-verification'),
    AutoRoute(page: CreateNewPasswordRoute.page, path: '/create-new-password'),
    AutoRoute(page: GetHelpRoute.page, path: '/get-help'),
    AutoRoute(page: BottomNavigationRoute.page, path: '/home'),
    AutoRoute(page: SubmitClaimRoute.page, path: '/submit-claim'),
    AutoRoute(page: ClaimDetailsRoute.page, path: '/claim-details'),
    AutoRoute(page: ApprovalDetailsRoute.page, path: '/approval-details'),
    AutoRoute(page: ProviderDetailsRoute.page, path: '/provider-details'),
    AutoRoute(page: BankAccountsRoute.page, path: '/bank-accounts'),
    AutoRoute(page: AddBankAccountRoute.page, path: '/add-bank-account'),
    AutoRoute(page: MyPolicyRoute.page, path: '/my-policy'),
    AutoRoute(page: MyFamilyRoute.page, path: '/my-family'),
    AutoRoute(page: AppSettingsRoute.page, path: '/app-settings'),
    AutoRoute(page: ChangeMobileRoute.page, path: '/change-mobile'),
    AutoRoute(page: ChangeEmailRoute.page, path: '/change-email'),
    AutoRoute(page: ChangePinRoute.page, path: '/change-pin'),
    AutoRoute(page: ChangePasswordRoute.page, path: '/change-password'),
    AutoRoute(page: DownloadCenterRoute.page, path: '/download-center'),
    AutoRoute(page: MyEPrescriptionsRoute.page, path: '/my-eprescriptions'),
    AutoRoute(page: NewEPrescriptionRoute.page, path: '/new-eprescription'),
    AutoRoute(
      page: EnquiriesComplaintsRoute.page,
      path: '/enquiries-complaints',
    ),
    AutoRoute(
      page: AddEnquiryComplaintRoute.page,
      path: '/add-enquiry-complaint',
    ),
    AutoRoute(page: NotificationsRoute.page, path: '/notifications'),
    AutoRoute(page: TalkToDoctorRoute.page, path: '/talk-to-doctor'),
  ];
}
