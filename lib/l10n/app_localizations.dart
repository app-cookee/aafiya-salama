import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Salama'**
  String get appTitle;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @noInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection.'**
  String get noInternet;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get somethingWentWrong;

  /// No description provided for @languageEn.
  ///
  /// In en, this message translates to:
  /// **'EN'**
  String get languageEn;

  /// No description provided for @languageAr.
  ///
  /// In en, this message translates to:
  /// **'عَرَبِيّ'**
  String get languageAr;

  /// No description provided for @helloPrefix.
  ///
  /// In en, this message translates to:
  /// **'Hello, '**
  String get helloPrefix;

  /// No description provided for @welcomeEmphasis.
  ///
  /// In en, this message translates to:
  /// **'welcome'**
  String get welcomeEmphasis;

  /// No description provided for @memberId.
  ///
  /// In en, this message translates to:
  /// **'Member ID'**
  String get memberId;

  /// No description provided for @emiratesId.
  ///
  /// In en, this message translates to:
  /// **'Emirates ID'**
  String get emiratesId;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @enterMemberIdPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your Member ID to continue. We will send a code to your email'**
  String get enterMemberIdPrompt;

  /// No description provided for @enterEmiratesIdPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your Emirates ID to continue. We will send a code to your email'**
  String get enterEmiratesIdPrompt;

  /// No description provided for @enterEmailPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your Email Address to continue. We will send a code to your email'**
  String get enterEmailPrompt;

  /// No description provided for @memberIdHint.
  ///
  /// In en, this message translates to:
  /// **'SC 0000 0000 00'**
  String get memberIdHint;

  /// No description provided for @emiratesIdHint.
  ///
  /// In en, this message translates to:
  /// **'784-XXXX-XXXXXX-X'**
  String get emiratesIdHint;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get emailHint;

  /// No description provided for @enterPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get enterPasswordHint;

  /// No description provided for @forgetPassword.
  ///
  /// In en, this message translates to:
  /// **'Forget Password?'**
  String get forgetPassword;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @newMemberQuestion.
  ///
  /// In en, this message translates to:
  /// **'New Member?  '**
  String get newMemberQuestion;

  /// No description provided for @registerNow.
  ///
  /// In en, this message translates to:
  /// **'Register Now'**
  String get registerNow;

  /// No description provided for @getHelpWithoutSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Get help without signing in'**
  String get getHelpWithoutSigningIn;

  /// No description provided for @createAccountTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Create your'**
  String get createAccountTitlePrefix;

  /// No description provided for @createAccountTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **' account'**
  String get createAccountTitleEmphasis;

  /// No description provided for @countryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryLabel;

  /// No description provided for @countryUae.
  ///
  /// In en, this message translates to:
  /// **'United Arab Emirates'**
  String get countryUae;

  /// No description provided for @countrySaudiArabia.
  ///
  /// In en, this message translates to:
  /// **'Saudi Arabia'**
  String get countrySaudiArabia;

  /// No description provided for @countryKuwait.
  ///
  /// In en, this message translates to:
  /// **'Kuwait'**
  String get countryKuwait;

  /// No description provided for @countryBahrain.
  ///
  /// In en, this message translates to:
  /// **'Bahrain'**
  String get countryBahrain;

  /// No description provided for @countryOman.
  ///
  /// In en, this message translates to:
  /// **'Oman'**
  String get countryOman;

  /// No description provided for @countryQatar.
  ///
  /// In en, this message translates to:
  /// **'Qatar'**
  String get countryQatar;

  /// No description provided for @selectDocumentTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Select your document type'**
  String get selectDocumentTypeLabel;

  /// No description provided for @enterYourMemberIdHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your member ID'**
  String get enterYourMemberIdHint;

  /// No description provided for @emailAddressFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailAddressFieldLabel;

  /// No description provided for @enterYourEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get enterYourEmailHint;

  /// No description provided for @mobileNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get mobileNumberLabel;

  /// No description provided for @mobileNumberHint.
  ///
  /// In en, this message translates to:
  /// **'88 645 6333'**
  String get mobileNumberHint;

  /// No description provided for @dateOfBirthLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirthLabel;

  /// No description provided for @dateOfBirthHint.
  ///
  /// In en, this message translates to:
  /// **'30-12-2002'**
  String get dateOfBirthHint;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @iAmNotARobot.
  ///
  /// In en, this message translates to:
  /// **'I\'m not a robot'**
  String get iAmNotARobot;

  /// No description provided for @captchaBadgeTitle.
  ///
  /// In en, this message translates to:
  /// **'reCAPTCHA'**
  String get captchaBadgeTitle;

  /// No description provided for @captchaPrivacyTerms.
  ///
  /// In en, this message translates to:
  /// **'Privacy · Terms'**
  String get captchaPrivacyTerms;

  /// No description provided for @validationCompleteCaptcha.
  ///
  /// In en, this message translates to:
  /// **'Please verify that you are not a robot.'**
  String get validationCompleteCaptcha;

  /// No description provided for @iAgreeToThe.
  ///
  /// In en, this message translates to:
  /// **'I agree to the '**
  String get iAgreeToThe;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsAndConditions;

  /// No description provided for @registerAction.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get registerAction;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?  '**
  String get alreadyHaveAccount;

  /// No description provided for @signInAction.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signInAction;

  /// No description provided for @enterYourCodePrefix.
  ///
  /// In en, this message translates to:
  /// **'Enter your'**
  String get enterYourCodePrefix;

  /// No description provided for @enterYourCodeEmphasis.
  ///
  /// In en, this message translates to:
  /// **' code'**
  String get enterYourCodeEmphasis;

  /// No description provided for @forgotPasswordPrefix.
  ///
  /// In en, this message translates to:
  /// **'Forgot'**
  String get forgotPasswordPrefix;

  /// No description provided for @forgotPasswordEmphasis.
  ///
  /// In en, this message translates to:
  /// **' password'**
  String get forgotPasswordEmphasis;

  /// No description provided for @otpSentEmailPrefix.
  ///
  /// In en, this message translates to:
  /// **'We have sent a 6 digit code to your registered email address you used during registration '**
  String get otpSentEmailPrefix;

  /// No description provided for @otpSentPhonePrefix.
  ///
  /// In en, this message translates to:
  /// **'We have sent a 6 digit code to your registered phone number you used during registration '**
  String get otpSentPhonePrefix;

  /// No description provided for @verifyAction.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verifyAction;

  /// No description provided for @resendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'Resend Code in {time}'**
  String resendCodeIn(String time);

  /// No description provided for @resendCodeNow.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resendCodeNow;

  /// No description provided for @getOtpViaPhone.
  ///
  /// In en, this message translates to:
  /// **'Get OTP via Phone {phone}'**
  String getOtpViaPhone(String phone);

  /// No description provided for @createNewPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Create New Password'**
  String get createNewPasswordTitle;

  /// No description provided for @createNewPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set a new password for your account.'**
  String get createNewPasswordSubtitle;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// No description provided for @resetPasswordAction.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPasswordAction;

  /// No description provided for @resetPasswordSuccessPrefix.
  ///
  /// In en, this message translates to:
  /// **'Reset Password '**
  String get resetPasswordSuccessPrefix;

  /// No description provided for @resetPasswordSuccessEmphasis.
  ///
  /// In en, this message translates to:
  /// **'Successful'**
  String get resetPasswordSuccessEmphasis;

  /// No description provided for @resetPasswordSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Your password has been reset. You can now log in with your new password.'**
  String get resetPasswordSuccessMessage;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to login'**
  String get backToLogin;

  /// No description provided for @getHelpTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Get'**
  String get getHelpTitlePrefix;

  /// No description provided for @getHelpTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **' help'**
  String get getHelpTitleEmphasis;

  /// No description provided for @callUsInsideUae.
  ///
  /// In en, this message translates to:
  /// **'Call Us - Inside UAE'**
  String get callUsInsideUae;

  /// No description provided for @callUsOutsideUae.
  ///
  /// In en, this message translates to:
  /// **'Call Us - Outside UAE'**
  String get callUsOutsideUae;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied {value} to clipboard'**
  String copiedToClipboard(String value);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navPolicies.
  ///
  /// In en, this message translates to:
  /// **'Policies'**
  String get navPolicies;

  /// No description provided for @navClaims.
  ///
  /// In en, this message translates to:
  /// **'Claims'**
  String get navClaims;

  /// No description provided for @navProviders.
  ///
  /// In en, this message translates to:
  /// **'Providers'**
  String get navProviders;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @homeGreetingPrefix.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon,'**
  String get homeGreetingPrefix;

  /// No description provided for @homeSampleFirstName.
  ///
  /// In en, this message translates to:
  /// **'Fatima'**
  String get homeSampleFirstName;

  /// No description provided for @homeSampleFullName.
  ///
  /// In en, this message translates to:
  /// **'Fatima Ahmed'**
  String get homeSampleFullName;

  /// No description provided for @homeSampleInitials.
  ///
  /// In en, this message translates to:
  /// **'FA'**
  String get homeSampleInitials;

  /// No description provided for @privilegeBadge.
  ///
  /// In en, this message translates to:
  /// **'Privilege'**
  String get privilegeBadge;

  /// No description provided for @validToPrefix.
  ///
  /// In en, this message translates to:
  /// **'Valid to {date}'**
  String validToPrefix(String date);

  /// No description provided for @eCardAction.
  ///
  /// In en, this message translates to:
  /// **'E-Card'**
  String get eCardAction;

  /// No description provided for @eCardSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Digital Membership E-Card'**
  String get eCardSheetTitle;

  /// No description provided for @eCardSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Present this card at any network healthcare provider.'**
  String get eCardSheetSubtitle;

  /// No description provided for @quickActionFindCare.
  ///
  /// In en, this message translates to:
  /// **'Find\nCare'**
  String get quickActionFindCare;

  /// No description provided for @quickActionSubmitClaim.
  ///
  /// In en, this message translates to:
  /// **'Submit\na claim'**
  String get quickActionSubmitClaim;

  /// No description provided for @quickActionYourPolicy.
  ///
  /// In en, this message translates to:
  /// **'Your\npolicy'**
  String get quickActionYourPolicy;

  /// No description provided for @quickActionTalkToDoctor.
  ///
  /// In en, this message translates to:
  /// **'Talk to\ndoctor'**
  String get quickActionTalkToDoctor;

  /// No description provided for @yourClaimsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your claims'**
  String get yourClaimsTitle;

  /// No description provided for @viewAllAction.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAllAction;

  /// No description provided for @claimDentalCheckup.
  ///
  /// In en, this message translates to:
  /// **'Dental check-up'**
  String get claimDentalCheckup;

  /// No description provided for @claimMedicalConsultation.
  ///
  /// In en, this message translates to:
  /// **'Medical consultation'**
  String get claimMedicalConsultation;

  /// No description provided for @claimSummaryFormat.
  ///
  /// In en, this message translates to:
  /// **'Claim {id} · {amount}'**
  String claimSummaryFormat(String id, String amount);

  /// No description provided for @claimStepReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get claimStepReceived;

  /// No description provided for @claimStepInReview.
  ///
  /// In en, this message translates to:
  /// **'In review'**
  String get claimStepInReview;

  /// No description provided for @claimStepDecision.
  ///
  /// In en, this message translates to:
  /// **'Decision'**
  String get claimStepDecision;

  /// No description provided for @claimStepCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get claimStepCurrent;

  /// No description provided for @claimStepPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get claimStepPending;

  /// No description provided for @anytimeBadge.
  ///
  /// In en, this message translates to:
  /// **'Anytime'**
  String get anytimeBadge;

  /// No description provided for @talkToADoctorTitle.
  ///
  /// In en, this message translates to:
  /// **'Talk to a doctor'**
  String get talkToADoctorTitle;

  /// No description provided for @callNowAction.
  ///
  /// In en, this message translates to:
  /// **'Call now'**
  String get callNowAction;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @providersDirectorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Search network hospitals, clinics, and pharmacies near you.'**
  String get providersDirectorySubtitle;

  /// No description provided for @claimsOverviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your submitted reimbursements and pre-approvals.'**
  String get claimsOverviewSubtitle;

  /// No description provided for @profileAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your language, policy details, and account session.'**
  String get profileAccountSubtitle;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @exitDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit?'**
  String get exitDialogTitle;

  /// No description provided for @exitDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'You are about to exit the application.'**
  String get exitDialogMessage;

  /// No description provided for @cancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelAction;

  /// No description provided for @exitAction.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exitAction;

  /// No description provided for @comingSoonMessage.
  ///
  /// In en, this message translates to:
  /// **'{feature} will be available soon.'**
  String comingSoonMessage(String feature);

  /// No description provided for @homeWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get homeWelcomeTitle;

  /// No description provided for @homeDashboardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your healthcare & insurance hub is ready.'**
  String get homeDashboardSubtitle;

  /// No description provided for @homePlaceholderCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Active Coverage Overview'**
  String get homePlaceholderCardTitle;

  /// No description provided for @homePlaceholderCardBody.
  ///
  /// In en, this message translates to:
  /// **'Dummy home screen with bottom navigation. Policy and claim modules will appear here.'**
  String get homePlaceholderCardBody;

  /// No description provided for @signOutAction.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOutAction;

  /// No description provided for @validationRequiredField.
  ///
  /// In en, this message translates to:
  /// **'Please fill in this required field.'**
  String get validationRequiredField;

  /// No description provided for @validationPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get validationPasswordsDoNotMatch;

  /// No description provided for @validationAcceptTerms.
  ///
  /// In en, this message translates to:
  /// **'Please accept the Terms & Conditions to continue.'**
  String get validationAcceptTerms;

  /// No description provided for @validationCompleteOtp.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 6-digit verification code.'**
  String get validationCompleteOtp;

  /// No description provided for @otpResentMessage.
  ///
  /// In en, this message translates to:
  /// **'A new verification code has been sent.'**
  String get otpResentMessage;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
