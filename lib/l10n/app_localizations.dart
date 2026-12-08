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

  /// No description provided for @submitClaimTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Submit a '**
  String get submitClaimTitlePrefix;

  /// No description provided for @submitClaimTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'claim'**
  String get submitClaimTitleEmphasis;

  /// No description provided for @claimStepDetails.
  ///
  /// In en, this message translates to:
  /// **'Claim Details'**
  String get claimStepDetails;

  /// No description provided for @claimStepSupportingDocs.
  ///
  /// In en, this message translates to:
  /// **'Supporting Docs'**
  String get claimStepSupportingDocs;

  /// No description provided for @claimStepBankDetails.
  ///
  /// In en, this message translates to:
  /// **'Bank Details'**
  String get claimStepBankDetails;

  /// No description provided for @claimStepReviewSubmit.
  ///
  /// In en, this message translates to:
  /// **'Review & Submit'**
  String get claimStepReviewSubmit;

  /// No description provided for @claimCountryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get claimCountryLabel;

  /// No description provided for @claimCountryHint.
  ///
  /// In en, this message translates to:
  /// **'Select country'**
  String get claimCountryHint;

  /// No description provided for @claimTreatmentReceiverLabel.
  ///
  /// In en, this message translates to:
  /// **'Who received the treatment?'**
  String get claimTreatmentReceiverLabel;

  /// No description provided for @claimTreatmentReceiverHint.
  ///
  /// In en, this message translates to:
  /// **'Select member'**
  String get claimTreatmentReceiverHint;

  /// No description provided for @claimCareTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'What kind of care did you receive?'**
  String get claimCareTypeLabel;

  /// No description provided for @claimCareTypeHint.
  ///
  /// In en, this message translates to:
  /// **'Select care type'**
  String get claimCareTypeHint;

  /// No description provided for @claimHospitalLabel.
  ///
  /// In en, this message translates to:
  /// **'Where you were treated'**
  String get claimHospitalLabel;

  /// No description provided for @claimHospitalHint.
  ///
  /// In en, this message translates to:
  /// **'Enter hospital name'**
  String get claimHospitalHint;

  /// No description provided for @claimDoctorLabel.
  ///
  /// In en, this message translates to:
  /// **'Which doctor treated you?'**
  String get claimDoctorLabel;

  /// No description provided for @claimDoctorHint.
  ///
  /// In en, this message translates to:
  /// **'Enter doctor name'**
  String get claimDoctorHint;

  /// No description provided for @claimDateOfVisitLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of visit'**
  String get claimDateOfVisitLabel;

  /// No description provided for @claimDateOfVisitHint.
  ///
  /// In en, this message translates to:
  /// **'DD-MM-YYYY'**
  String get claimDateOfVisitHint;

  /// No description provided for @claimAmountPaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount you paid'**
  String get claimAmountPaidLabel;

  /// No description provided for @nextAction.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextAction;

  /// No description provided for @uploadMedicalReportLabel.
  ///
  /// In en, this message translates to:
  /// **'Upload your medical report'**
  String get uploadMedicalReportLabel;

  /// No description provided for @uploadMedicalReportAction.
  ///
  /// In en, this message translates to:
  /// **'Attach medical report here'**
  String get uploadMedicalReportAction;

  /// No description provided for @uploadReceiptLabel.
  ///
  /// In en, this message translates to:
  /// **'Upload receipt / Proof of payment'**
  String get uploadReceiptLabel;

  /// No description provided for @uploadReceiptAction.
  ///
  /// In en, this message translates to:
  /// **'Attach proof of payment'**
  String get uploadReceiptAction;

  /// No description provided for @uploadPrescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Upload your prescription'**
  String get uploadPrescriptionLabel;

  /// No description provided for @uploadPrescriptionAction.
  ///
  /// In en, this message translates to:
  /// **'Attach prescription here'**
  String get uploadPrescriptionAction;

  /// No description provided for @uploadLabResultsLabel.
  ///
  /// In en, this message translates to:
  /// **'Upload your lab results'**
  String get uploadLabResultsLabel;

  /// No description provided for @uploadLabResultsAction.
  ///
  /// In en, this message translates to:
  /// **'Attach lab results here'**
  String get uploadLabResultsAction;

  /// No description provided for @uploadOtherDocsLabel.
  ///
  /// In en, this message translates to:
  /// **'Upload other supporting documents'**
  String get uploadOtherDocsLabel;

  /// No description provided for @uploadOtherDocsAction.
  ///
  /// In en, this message translates to:
  /// **'Attach other docs'**
  String get uploadOtherDocsAction;

  /// No description provided for @uploadFormatHint.
  ///
  /// In en, this message translates to:
  /// **'PDF, JPG or PNG • Up to 5 MB'**
  String get uploadFormatHint;

  /// No description provided for @uploadOptionTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Select a '**
  String get uploadOptionTitlePrefix;

  /// No description provided for @uploadOptionTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'upload option'**
  String get uploadOptionTitleEmphasis;

  /// No description provided for @uploadOptionCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get uploadOptionCamera;

  /// No description provided for @uploadOptionFiles.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get uploadOptionFiles;

  /// No description provided for @uploadStatusComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get uploadStatusComplete;

  /// No description provided for @uploadStatusUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get uploadStatusUploading;

  /// No description provided for @uploadStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get uploadStatusFailed;

  /// No description provided for @validationUploadRequiredDocs.
  ///
  /// In en, this message translates to:
  /// **'Please attach your medical report and proof of payment.'**
  String get validationUploadRequiredDocs;

  /// No description provided for @validationFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'File must be 5 MB or smaller.'**
  String get validationFileTooLarge;

  /// No description provided for @savedBankAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Previously Saved Bank Accounts'**
  String get savedBankAccountsTitle;

  /// No description provided for @savedBankAccountsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select your preferred bank account, or add a new one to receive your claim amount.'**
  String get savedBankAccountsSubtitle;

  /// No description provided for @useThisBankAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Use this bank account'**
  String get useThisBankAccountAction;

  /// No description provided for @ibanNoLabel.
  ///
  /// In en, this message translates to:
  /// **'IBAN No'**
  String get ibanNoLabel;

  /// No description provided for @accountNoLabel.
  ///
  /// In en, this message translates to:
  /// **'Account No'**
  String get accountNoLabel;

  /// No description provided for @bankAccountHolderLabel.
  ///
  /// In en, this message translates to:
  /// **'Account holder name'**
  String get bankAccountHolderLabel;

  /// No description provided for @bankAccountHolderHint.
  ///
  /// In en, this message translates to:
  /// **'Name as it appears on the account'**
  String get bankAccountHolderHint;

  /// No description provided for @bankNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank name'**
  String get bankNameLabel;

  /// No description provided for @bankNameHint.
  ///
  /// In en, this message translates to:
  /// **'Select bank'**
  String get bankNameHint;

  /// No description provided for @currencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currencyLabel;

  /// No description provided for @currencyHint.
  ///
  /// In en, this message translates to:
  /// **'Select currency'**
  String get currencyHint;

  /// No description provided for @bankBranchLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank branch'**
  String get bankBranchLabel;

  /// No description provided for @bankBranchHint.
  ///
  /// In en, this message translates to:
  /// **'Branch name'**
  String get bankBranchHint;

  /// No description provided for @ibanLabel.
  ///
  /// In en, this message translates to:
  /// **'IBAN'**
  String get ibanLabel;

  /// No description provided for @ibanHint.
  ///
  /// In en, this message translates to:
  /// **'AE00 0000 0000 0000 0000 000'**
  String get ibanHint;

  /// No description provided for @accountNoFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Account No'**
  String get accountNoFieldLabel;

  /// No description provided for @accountNoHint.
  ///
  /// In en, this message translates to:
  /// **'0000 0000 0000 000'**
  String get accountNoHint;

  /// No description provided for @swiftCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'SWIFT code'**
  String get swiftCodeLabel;

  /// No description provided for @swiftCodeHint.
  ///
  /// In en, this message translates to:
  /// **'xxxxxxxxx'**
  String get swiftCodeHint;

  /// No description provided for @reviewAlmostThereTitle.
  ///
  /// In en, this message translates to:
  /// **'Almost there'**
  String get reviewAlmostThereTitle;

  /// No description provided for @reviewAlmostThereSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please take a moment to review your details. Make sure everything looks correct before submitting your claim.'**
  String get reviewAlmostThereSubtitle;

  /// No description provided for @reviewTreatmentReceivedBy.
  ///
  /// In en, this message translates to:
  /// **'Treatment received by'**
  String get reviewTreatmentReceivedBy;

  /// No description provided for @reviewDateOfVisit.
  ///
  /// In en, this message translates to:
  /// **'Date of visit'**
  String get reviewDateOfVisit;

  /// No description provided for @reviewBenefit.
  ///
  /// In en, this message translates to:
  /// **'Benefit'**
  String get reviewBenefit;

  /// No description provided for @reviewWhere.
  ///
  /// In en, this message translates to:
  /// **'Where'**
  String get reviewWhere;

  /// No description provided for @reviewDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get reviewDoctor;

  /// No description provided for @reviewAmountPaid.
  ///
  /// In en, this message translates to:
  /// **'Amount paid'**
  String get reviewAmountPaid;

  /// No description provided for @reviewAccountHolder.
  ///
  /// In en, this message translates to:
  /// **'Account Holder'**
  String get reviewAccountHolder;

  /// No description provided for @reviewBankBranch.
  ///
  /// In en, this message translates to:
  /// **'Bank Branch'**
  String get reviewBankBranch;

  /// No description provided for @reviewDocumentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get reviewDocumentsTitle;

  /// No description provided for @docTabMedicalReport.
  ///
  /// In en, this message translates to:
  /// **'Medical Report'**
  String get docTabMedicalReport;

  /// No description provided for @docTabPrescription.
  ///
  /// In en, this message translates to:
  /// **'Prescription'**
  String get docTabPrescription;

  /// No description provided for @docTabReceipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get docTabReceipt;

  /// No description provided for @docTabLabResults.
  ///
  /// In en, this message translates to:
  /// **'Lab Results'**
  String get docTabLabResults;

  /// No description provided for @docTabOther.
  ///
  /// In en, this message translates to:
  /// **'Other Docs'**
  String get docTabOther;

  /// No description provided for @reviewDisclaimerPrefix.
  ///
  /// In en, this message translates to:
  /// **'By submitting this form...'**
  String get reviewDisclaimerPrefix;

  /// No description provided for @readMoreAction.
  ///
  /// In en, this message translates to:
  /// **'Read More'**
  String get readMoreAction;

  /// No description provided for @submitClaimAction.
  ///
  /// In en, this message translates to:
  /// **'Submit claim'**
  String get submitClaimAction;

  /// No description provided for @validationAcceptDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Please accept the claim submission disclaimer to continue.'**
  String get validationAcceptDisclaimer;

  /// No description provided for @claimDisclaimerTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Claim submission '**
  String get claimDisclaimerTitlePrefix;

  /// No description provided for @claimDisclaimerTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'disclaimer'**
  String get claimDisclaimerTitleEmphasis;

  /// No description provided for @claimDisclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'By submitting this form, I confirm that I am the patient concerned or, where the patient is under age, the patient\'s parent or legal guardian. I am requesting benefits under this claim and certify that all information and supporting details provided are, to the best of my knowledge and belief, true, accurate, and complete. I further authorize and consent to any physician, healthcare professional, hospital, clinic, or other relevant medical institution to release, discuss, and provide to the Insurer and/or Administrator any information relating to the patient\'s medical condition, treatment, healthcare records, medical history, and discharge information, whether historical or current, for the purpose of evaluating, processing, and administering this claim. I acknowledge and agree that a photocopy, scanned copy, or electronic copy of this authorization and consent shall be considered as valid, binding, and enforceable as the original signed document.'**
  String get claimDisclaimerBody;

  /// No description provided for @okayAction.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get okayAction;

  /// No description provided for @claimSuccessTitleTop.
  ///
  /// In en, this message translates to:
  /// **'Claim Submitted'**
  String get claimSuccessTitleTop;

  /// No description provided for @claimSuccessTitleBottom.
  ///
  /// In en, this message translates to:
  /// **'Successfully'**
  String get claimSuccessTitleBottom;

  /// No description provided for @claimSuccessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your claim has been submitted. Our team will review it and keep you updated on its progress.'**
  String get claimSuccessSubtitle;

  /// No description provided for @backToHomeAction.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get backToHomeAction;

  /// No description provided for @claimsHeaderPrefix.
  ///
  /// In en, this message translates to:
  /// **'My '**
  String get claimsHeaderPrefix;

  /// No description provided for @claimsHeaderClaimsEmphasis.
  ///
  /// In en, this message translates to:
  /// **'claims'**
  String get claimsHeaderClaimsEmphasis;

  /// No description provided for @claimsHeaderPreApprovalsEmphasis.
  ///
  /// In en, this message translates to:
  /// **'pre-approvals'**
  String get claimsHeaderPreApprovalsEmphasis;

  /// No description provided for @claimsTabReimbursement.
  ///
  /// In en, this message translates to:
  /// **'Reimbursement'**
  String get claimsTabReimbursement;

  /// No description provided for @claimsTabPreApprovals.
  ///
  /// In en, this message translates to:
  /// **'Pre-approvals'**
  String get claimsTabPreApprovals;

  /// No description provided for @claimFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get claimFilterAll;

  /// No description provided for @claimStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get claimStatusApproved;

  /// No description provided for @claimStatusDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get claimStatusDeclined;

  /// No description provided for @claimsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No claims found for the selected filter.'**
  String get claimsEmptyMessage;

  /// No description provided for @claimDetailsPrefix.
  ///
  /// In en, this message translates to:
  /// **'Claim '**
  String get claimDetailsPrefix;

  /// No description provided for @approvalDetailsPrefix.
  ///
  /// In en, this message translates to:
  /// **'Approval '**
  String get approvalDetailsPrefix;

  /// No description provided for @detailsEmphasis.
  ///
  /// In en, this message translates to:
  /// **'details'**
  String get detailsEmphasis;

  /// No description provided for @claimMemberTitle.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get claimMemberTitle;

  /// No description provided for @claimDetailsCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get claimDetailsCardTitle;

  /// No description provided for @approvalDetailsCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Approval'**
  String get approvalDetailsCardTitle;

  /// No description provided for @claimTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get claimTypeLabel;

  /// No description provided for @claimTypePreApproval.
  ///
  /// In en, this message translates to:
  /// **'Pre-approval'**
  String get claimTypePreApproval;

  /// No description provided for @claimAmountApprovedLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount approved'**
  String get claimAmountApprovedLabel;

  /// No description provided for @claimNotYetDecided.
  ///
  /// In en, this message translates to:
  /// **'Not yet decided'**
  String get claimNotYetDecided;

  /// No description provided for @downloadAllDocumentsAction.
  ///
  /// In en, this message translates to:
  /// **'Download all documents'**
  String get downloadAllDocumentsAction;

  /// No description provided for @downloadApprovalDetailsAction.
  ///
  /// In en, this message translates to:
  /// **'Download approval details'**
  String get downloadApprovalDetailsAction;

  /// No description provided for @sampleClinicName.
  ///
  /// In en, this message translates to:
  /// **'Family dental clinic'**
  String get sampleClinicName;

  /// No description provided for @sampleHospitalName.
  ///
  /// In en, this message translates to:
  /// **'Medical Clinic'**
  String get sampleHospitalName;

  /// No description provided for @sampleDoctorShortName.
  ///
  /// In en, this message translates to:
  /// **'Ahmed'**
  String get sampleDoctorShortName;

  /// No description provided for @sampleMemberSpouseName.
  ///
  /// In en, this message translates to:
  /// **'Aisha Khalid'**
  String get sampleMemberSpouseName;

  /// No description provided for @sampleMemberSpouseRelation.
  ///
  /// In en, this message translates to:
  /// **'Spouse'**
  String get sampleMemberSpouseRelation;

  /// No description provided for @submitAClaimAction.
  ///
  /// In en, this message translates to:
  /// **'Submit a claim'**
  String get submitAClaimAction;

  /// No description provided for @findCareTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Find '**
  String get findCareTitlePrefix;

  /// No description provided for @findCareTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'care'**
  String get findCareTitleEmphasis;

  /// No description provided for @searchProvidersHint.
  ///
  /// In en, this message translates to:
  /// **'Search providers'**
  String get searchProvidersHint;

  /// No description provided for @providerTypeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get providerTypeAll;

  /// No description provided for @providerTypeHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get providerTypeHospital;

  /// No description provided for @providerTypeClinic.
  ///
  /// In en, this message translates to:
  /// **'Clinic'**
  String get providerTypeClinic;

  /// No description provided for @providerTypePharmacy.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get providerTypePharmacy;

  /// No description provided for @filterResultsTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Filter '**
  String get filterResultsTitlePrefix;

  /// No description provided for @filterResultsTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'results'**
  String get filterResultsTitleEmphasis;

  /// No description provided for @providerTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Provider Type'**
  String get providerTypeLabel;

  /// No description provided for @chooseCountryLabel.
  ///
  /// In en, this message translates to:
  /// **'Choose a country'**
  String get chooseCountryLabel;

  /// No description provided for @selectEmirateLabel.
  ///
  /// In en, this message translates to:
  /// **'Select an emirate'**
  String get selectEmirateLabel;

  /// No description provided for @selectEmiratesHint.
  ///
  /// In en, this message translates to:
  /// **'Select emirates'**
  String get selectEmiratesHint;

  /// No description provided for @preferredDistanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred distance'**
  String get preferredDistanceLabel;

  /// No description provided for @distanceKm.
  ///
  /// In en, this message translates to:
  /// **'{km} Km'**
  String distanceKm(String km);

  /// No description provided for @distance5Km.
  ///
  /// In en, this message translates to:
  /// **'5 Km'**
  String get distance5Km;

  /// No description provided for @distance10Km.
  ///
  /// In en, this message translates to:
  /// **'10 Km'**
  String get distance10Km;

  /// No description provided for @distance15Km.
  ///
  /// In en, this message translates to:
  /// **'15 Km'**
  String get distance15Km;

  /// No description provided for @distance20PlusKm.
  ///
  /// In en, this message translates to:
  /// **'20+ Km'**
  String get distance20PlusKm;

  /// No description provided for @applyFiltersAction.
  ///
  /// In en, this message translates to:
  /// **'Apply filters'**
  String get applyFiltersAction;

  /// No description provided for @clearFiltersAction.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFiltersAction;

  /// No description provided for @providersEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No providers match your current search or filters.'**
  String get providersEmptyMessage;

  /// No description provided for @countryUaeShort.
  ///
  /// In en, this message translates to:
  /// **'UAE'**
  String get countryUaeShort;

  /// No description provided for @countryKsa.
  ///
  /// In en, this message translates to:
  /// **'Saudi Arabia'**
  String get countryKsa;

  /// No description provided for @countryKsaShort.
  ///
  /// In en, this message translates to:
  /// **'KSA'**
  String get countryKsaShort;

  /// No description provided for @emirateDubai.
  ///
  /// In en, this message translates to:
  /// **'Dubai'**
  String get emirateDubai;

  /// No description provided for @emirateAbuDhabi.
  ///
  /// In en, this message translates to:
  /// **'Abu Dhabi'**
  String get emirateAbuDhabi;

  /// No description provided for @emirateSharjah.
  ///
  /// In en, this message translates to:
  /// **'Sharjah'**
  String get emirateSharjah;

  /// No description provided for @emirateAjman.
  ///
  /// In en, this message translates to:
  /// **'Ajman'**
  String get emirateAjman;

  /// No description provided for @emirateRiyadh.
  ///
  /// In en, this message translates to:
  /// **'Riyadh'**
  String get emirateRiyadh;

  /// No description provided for @providerPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get providerPhoneLabel;

  /// No description provided for @providerEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get providerEmailLabel;

  /// No description provided for @providerWeekdaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Weekdays'**
  String get providerWeekdaysLabel;

  /// No description provided for @providerOpeningHoursLabel.
  ///
  /// In en, this message translates to:
  /// **'Opening hours'**
  String get providerOpeningHoursLabel;

  /// No description provided for @providerFridaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Fridays'**
  String get providerFridaysLabel;

  /// No description provided for @providerServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get providerServicesTitle;

  /// No description provided for @careAcceptedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show your e-card at reception'**
  String get careAcceptedSubtitle;

  /// No description provided for @callProviderAction.
  ///
  /// In en, this message translates to:
  /// **'Call Now'**
  String get callProviderAction;

  /// No description provided for @profileHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get profileHeaderTitle;

  /// No description provided for @profileMemberNumber.
  ///
  /// In en, this message translates to:
  /// **'Member SC0000 0000 00'**
  String get profileMemberNumber;

  /// No description provided for @profileEmiratesIdMasked.
  ///
  /// In en, this message translates to:
  /// **'784 •••••••••••••••'**
  String get profileEmiratesIdMasked;

  /// No description provided for @profileEmiratesIdFull.
  ///
  /// In en, this message translates to:
  /// **'784-1990-1234567-1'**
  String get profileEmiratesIdFull;

  /// No description provided for @profileEmailMasked.
  ///
  /// In en, this message translates to:
  /// **'f•••••@••••••com'**
  String get profileEmailMasked;

  /// No description provided for @profileEmailFull.
  ///
  /// In en, this message translates to:
  /// **'fatima.ahmed@salama.ae'**
  String get profileEmailFull;

  /// No description provided for @profileMobileLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get profileMobileLabel;

  /// No description provided for @profileMobileMasked.
  ///
  /// In en, this message translates to:
  /// **'+971 9•••••••00'**
  String get profileMobileMasked;

  /// No description provided for @profileMobileFull.
  ///
  /// In en, this message translates to:
  /// **'+971 50 123 4500'**
  String get profileMobileFull;

  /// No description provided for @profileShowDetails.
  ///
  /// In en, this message translates to:
  /// **'Show details'**
  String get profileShowDetails;

  /// No description provided for @profileHideDetails.
  ///
  /// In en, this message translates to:
  /// **'Hide details'**
  String get profileHideDetails;

  /// No description provided for @profileMyFamily.
  ///
  /// In en, this message translates to:
  /// **'My Family'**
  String get profileMyFamily;

  /// No description provided for @profileMyPolicy.
  ///
  /// In en, this message translates to:
  /// **'My Policy'**
  String get profileMyPolicy;

  /// No description provided for @profileBankAccounts.
  ///
  /// In en, this message translates to:
  /// **'Bank Accounts'**
  String get profileBankAccounts;

  /// No description provided for @profileDownloadCenter.
  ///
  /// In en, this message translates to:
  /// **'Download Center'**
  String get profileDownloadCenter;

  /// No description provided for @profileMyEPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'My ePrescriptions'**
  String get profileMyEPrescriptions;

  /// No description provided for @profileEnquiriesComplaints.
  ///
  /// In en, this message translates to:
  /// **'Enquires & Complaints'**
  String get profileEnquiriesComplaints;

  /// No description provided for @profileContactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get profileContactUs;

  /// No description provided for @profileLogOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get profileLogOut;

  /// No description provided for @profileSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get profileSettingsTitle;

  /// No description provided for @profileComingSoon.
  ///
  /// In en, this message translates to:
  /// **'{feature} is coming soon'**
  String profileComingSoon(String feature);

  /// No description provided for @bankAccountsTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Bank '**
  String get bankAccountsTitlePrefix;

  /// No description provided for @bankAccountsTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'accounts'**
  String get bankAccountsTitleEmphasis;

  /// No description provided for @bankAccountStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get bankAccountStatusActive;

  /// No description provided for @bankAccountStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get bankAccountStatusExpired;

  /// No description provided for @addBankAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Add bank account'**
  String get addBankAccountAction;

  /// No description provided for @addBankAccountTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Add '**
  String get addBankAccountTitlePrefix;

  /// No description provided for @addBankAccountTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'bank account'**
  String get addBankAccountTitleEmphasis;

  /// No description provided for @saveBankAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Save bank account'**
  String get saveBankAccountAction;

  /// No description provided for @bankAccountAddedTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Bank Account Added '**
  String get bankAccountAddedTitlePrefix;

  /// No description provided for @bankAccountAddedTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'Successfully'**
  String get bankAccountAddedTitleEmphasis;

  /// No description provided for @bankAccountAddedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your bank details have been saved successfully. You can now use this account to receive your claim reimbursements.'**
  String get bankAccountAddedSubtitle;

  /// No description provided for @bankAccountRemovedMessage.
  ///
  /// In en, this message translates to:
  /// **'Bank account removed'**
  String get bankAccountRemovedMessage;

  /// No description provided for @bankAccountsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No bank accounts yet'**
  String get bankAccountsEmptyTitle;

  /// No description provided for @bankAccountsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add a bank account to receive your claim reimbursements.'**
  String get bankAccountsEmptySubtitle;

  /// No description provided for @doneAction.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneAction;

  /// No description provided for @myPolicyHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'My policy'**
  String get myPolicyHeaderTitle;

  /// No description provided for @policyDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Policy Details'**
  String get policyDetailsTitle;

  /// No description provided for @policyNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Policy Number'**
  String get policyNumberLabel;

  /// No description provided for @memberIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Member ID'**
  String get memberIdLabel;

  /// No description provided for @membershipStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Membership Status'**
  String get membershipStatusLabel;

  /// No description provided for @statusAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get statusAssigned;

  /// No description provided for @coverStartedLabel.
  ///
  /// In en, this message translates to:
  /// **'Cover Started'**
  String get coverStartedLabel;

  /// No description provided for @validUntilLabel.
  ///
  /// In en, this message translates to:
  /// **'Valid until'**
  String get validUntilLabel;

  /// No description provided for @tierLabel.
  ///
  /// In en, this message translates to:
  /// **'Tier'**
  String get tierLabel;

  /// No description provided for @carePrivilegeTier.
  ///
  /// In en, this message translates to:
  /// **'Care Privilege'**
  String get carePrivilegeTier;

  /// No description provided for @whereCoveredLabel.
  ///
  /// In en, this message translates to:
  /// **'Where you are covered'**
  String get whereCoveredLabel;

  /// No description provided for @uaeAndGcc.
  ///
  /// In en, this message translates to:
  /// **'UAE & GCC'**
  String get uaeAndGcc;

  /// No description provided for @insurerLabel.
  ///
  /// In en, this message translates to:
  /// **'Insurer'**
  String get insurerLabel;

  /// No description provided for @yourFamilyLabel.
  ///
  /// In en, this message translates to:
  /// **'Your family'**
  String get yourFamilyLabel;

  /// No description provided for @linkedMembersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Linked members'**
  String linkedMembersCount(int count);

  /// No description provided for @whatIsCoveredTitle.
  ///
  /// In en, this message translates to:
  /// **'What is covered'**
  String get whatIsCoveredTitle;

  /// No description provided for @coverageInpatient.
  ///
  /// In en, this message translates to:
  /// **'Inpatient'**
  String get coverageInpatient;

  /// No description provided for @coverageOutpatient.
  ///
  /// In en, this message translates to:
  /// **'Outpatient'**
  String get coverageOutpatient;

  /// No description provided for @coverageEmergencyServices.
  ///
  /// In en, this message translates to:
  /// **'Emergency services'**
  String get coverageEmergencyServices;

  /// No description provided for @downloadTableOfBenefitsAction.
  ///
  /// In en, this message translates to:
  /// **'Download Table of Benefits'**
  String get downloadTableOfBenefitsAction;

  /// No description provided for @downloadPolicyDocumentAction.
  ///
  /// In en, this message translates to:
  /// **'Download Policy Document'**
  String get downloadPolicyDocumentAction;

  /// No description provided for @downloadingDocumentMessage.
  ///
  /// In en, this message translates to:
  /// **'Downloading {document}...'**
  String downloadingDocumentMessage(String document);

  /// No description provided for @talkToDoctorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Speak with a licensed doctor, without an appointment'**
  String get talkToDoctorSubtitle;

  /// No description provided for @talkToDoctorLicensed.
  ///
  /// In en, this message translates to:
  /// **'Licensed doctors'**
  String get talkToDoctorLicensed;

  /// No description provided for @talkToDoctorNoAppointment.
  ///
  /// In en, this message translates to:
  /// **'No appointment needed'**
  String get talkToDoctorNoAppointment;

  /// No description provided for @talkToDoctorPrivateSecure.
  ///
  /// In en, this message translates to:
  /// **'Private and secure'**
  String get talkToDoctorPrivateSecure;

  /// No description provided for @doctorSupportLine.
  ///
  /// In en, this message translates to:
  /// **'Doctor support {number}'**
  String doctorSupportLine(String number);

  /// No description provided for @myFamilyTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'My '**
  String get myFamilyTitlePrefix;

  /// No description provided for @myFamilyTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'family'**
  String get myFamilyTitleEmphasis;

  /// No description provided for @myPolicyTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'My '**
  String get myPolicyTitlePrefix;

  /// No description provided for @myPolicyTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'policy'**
  String get myPolicyTitleEmphasis;

  /// No description provided for @memberPolicyTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s '**
  String memberPolicyTitlePrefix(String name);

  /// No description provided for @memberPolicyTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'policy'**
  String memberPolicyTitleEmphasis(Object name);

  /// No description provided for @appSettingsTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'App '**
  String get appSettingsTitlePrefix;

  /// No description provided for @appSettingsTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'settings'**
  String get appSettingsTitleEmphasis;

  /// No description provided for @generalSettingsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'General Settings'**
  String get generalSettingsSectionTitle;

  /// No description provided for @appLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get appLanguageLabel;

  /// No description provided for @englishLanguageName.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishLanguageName;

  /// No description provided for @arabicLanguageName.
  ///
  /// In en, this message translates to:
  /// **'عَرَبِيّ'**
  String get arabicLanguageName;

  /// No description provided for @changeMobileNoItem.
  ///
  /// In en, this message translates to:
  /// **'Change Mobile No'**
  String get changeMobileNoItem;

  /// No description provided for @changeEmailIdItem.
  ///
  /// In en, this message translates to:
  /// **'Change Email ID'**
  String get changeEmailIdItem;

  /// No description provided for @securitySettingsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Security Settings'**
  String get securitySettingsSectionTitle;

  /// No description provided for @changePasswordItem.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePasswordItem;

  /// No description provided for @setChangeAppPinItem.
  ///
  /// In en, this message translates to:
  /// **'Set/Change App PIN'**
  String get setChangeAppPinItem;

  /// No description provided for @useBiometricsLabel.
  ///
  /// In en, this message translates to:
  /// **'Use Face ID or fingerprint'**
  String get useBiometricsLabel;

  /// No description provided for @myAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'My address'**
  String get myAddressLabel;

  /// No description provided for @editAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editAction;

  /// No description provided for @saveAction.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveAction;

  /// No description provided for @sampleAddress.
  ///
  /// In en, this message translates to:
  /// **'Al Olaya Street, Building 2456, King Fahd District, Riyadh 12271, Saudi Arabia.'**
  String get sampleAddress;

  /// No description provided for @addressSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Address updated'**
  String get addressSavedMessage;

  /// No description provided for @selectPreferredLanguagePrefix.
  ///
  /// In en, this message translates to:
  /// **'Select '**
  String get selectPreferredLanguagePrefix;

  /// No description provided for @selectPreferredLanguageEmphasis.
  ///
  /// In en, this message translates to:
  /// **'preferred language'**
  String get selectPreferredLanguageEmphasis;

  /// No description provided for @changeLanguageAction.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguageAction;

  /// No description provided for @changeMobileTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Change '**
  String get changeMobileTitlePrefix;

  /// No description provided for @changeMobileTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'mobile No'**
  String get changeMobileTitleEmphasis;

  /// No description provided for @newMobileNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'New Mobile number'**
  String get newMobileNumberLabel;

  /// No description provided for @sendOtpAction.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get sendOtpAction;

  /// No description provided for @otpSentToDestination.
  ///
  /// In en, this message translates to:
  /// **'We have sent a 6 digit code to'**
  String get otpSentToDestination;

  /// No description provided for @verifyAndChangeNumberAction.
  ///
  /// In en, this message translates to:
  /// **'Verify & Change Number'**
  String get verifyAndChangeNumberAction;

  /// No description provided for @mobileUpdatedTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number Updated '**
  String get mobileUpdatedTitlePrefix;

  /// No description provided for @mobileUpdatedTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'Successfully'**
  String get mobileUpdatedTitleEmphasis;

  /// No description provided for @mobileUpdatedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your new mobile number has been saved and will be used for contact and OTP verification.'**
  String get mobileUpdatedSubtitle;

  /// No description provided for @changeEmailTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Change '**
  String get changeEmailTitlePrefix;

  /// No description provided for @changeEmailTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'email ID'**
  String get changeEmailTitleEmphasis;

  /// No description provided for @newEmailAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'New email address'**
  String get newEmailAddressLabel;

  /// No description provided for @newEmailAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your new email address'**
  String get newEmailAddressHint;

  /// No description provided for @verifyAndChangeEmailAction.
  ///
  /// In en, this message translates to:
  /// **'Verify & Change Email'**
  String get verifyAndChangeEmailAction;

  /// No description provided for @emailUpdatedTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Email Address Updated '**
  String get emailUpdatedTitlePrefix;

  /// No description provided for @emailUpdatedTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'Successfully'**
  String get emailUpdatedTitleEmphasis;

  /// No description provided for @emailUpdatedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your new email address has been saved and will be used for communication and OTP verification.'**
  String get emailUpdatedSubtitle;

  /// No description provided for @changePinTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Change app '**
  String get changePinTitlePrefix;

  /// No description provided for @changePinTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get changePinTitleEmphasis;

  /// No description provided for @currentPinLabel.
  ///
  /// In en, this message translates to:
  /// **'Current PIN'**
  String get currentPinLabel;

  /// No description provided for @newPinLabel.
  ///
  /// In en, this message translates to:
  /// **'New PIN'**
  String get newPinLabel;

  /// No description provided for @confirmNewPinLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm new PIN'**
  String get confirmNewPinLabel;

  /// No description provided for @changePinAction.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get changePinAction;

  /// No description provided for @validationCompletePin.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 4-digit PIN.'**
  String get validationCompletePin;

  /// No description provided for @validationPinsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'PINs do not match.'**
  String get validationPinsDoNotMatch;

  /// No description provided for @pinChangedTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'App PIN Changed '**
  String get pinChangedTitlePrefix;

  /// No description provided for @pinChangedTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'Successfully'**
  String get pinChangedTitleEmphasis;

  /// No description provided for @pinChangedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your App PIN has been updated. Use your new PIN the next time you log in.'**
  String get pinChangedSubtitle;

  /// No description provided for @changePasswordTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Change '**
  String get changePasswordTitlePrefix;

  /// No description provided for @changePasswordTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'password'**
  String get changePasswordTitleEmphasis;

  /// No description provided for @currentPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPasswordLabel;

  /// No description provided for @currentPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter current password'**
  String get currentPasswordHint;

  /// No description provided for @enterNewPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter new password'**
  String get enterNewPasswordHint;

  /// No description provided for @changePasswordAction.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePasswordAction;

  /// No description provided for @passwordUpdatedTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Password updated '**
  String get passwordUpdatedTitlePrefix;

  /// No description provided for @passwordUpdatedTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'Successfully'**
  String get passwordUpdatedTitleEmphasis;

  /// No description provided for @passwordUpdatedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your password has been changed successfully.'**
  String get passwordUpdatedSubtitle;

  /// No description provided for @downloadCenterTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Download '**
  String get downloadCenterTitlePrefix;

  /// No description provided for @downloadCenterTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'center'**
  String get downloadCenterTitleEmphasis;

  /// No description provided for @downloadDocumentAction.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get downloadDocumentAction;

  /// No description provided for @downloadingFileMessage.
  ///
  /// In en, this message translates to:
  /// **'Downloading {title}...'**
  String downloadingFileMessage(String title);

  /// No description provided for @myEPrescriptionsTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'My '**
  String get myEPrescriptionsTitlePrefix;

  /// No description provided for @myEPrescriptionsTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'ePrescriptions'**
  String get myEPrescriptionsTitleEmphasis;

  /// No description provided for @prescriptionsTab.
  ///
  /// In en, this message translates to:
  /// **'Prescriptions'**
  String get prescriptionsTab;

  /// No description provided for @referralsTab.
  ///
  /// In en, this message translates to:
  /// **'Referrals'**
  String get referralsTab;

  /// No description provided for @prescriptionDrugsAction.
  ///
  /// In en, this message translates to:
  /// **'Drugs'**
  String get prescriptionDrugsAction;

  /// No description provided for @prescriptionStatusInReview.
  ///
  /// In en, this message translates to:
  /// **'In review'**
  String get prescriptionStatusInReview;

  /// No description provided for @prescriptionStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get prescriptionStatusApproved;

  /// No description provided for @requestNewMedicineAction.
  ///
  /// In en, this message translates to:
  /// **'Request new medicine'**
  String get requestNewMedicineAction;

  /// No description provided for @noReferralsTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'No '**
  String get noReferralsTitlePrefix;

  /// No description provided for @noReferralsTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'referrals yet'**
  String get noReferralsTitleEmphasis;

  /// No description provided for @noReferralsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check back later for updates on your referrals.'**
  String get noReferralsSubtitle;

  /// No description provided for @drugDetailsTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Drug '**
  String get drugDetailsTitlePrefix;

  /// No description provided for @drugDetailsTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'details'**
  String get drugDetailsTitleEmphasis;

  /// No description provided for @closeAction.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeAction;

  /// No description provided for @newEPrescriptionTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'New '**
  String get newEPrescriptionTitlePrefix;

  /// No description provided for @newEPrescriptionTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'ePrescription'**
  String get newEPrescriptionTitleEmphasis;

  /// No description provided for @prescriptionMemberLabel.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get prescriptionMemberLabel;

  /// No description provided for @prescriptionMemberHint.
  ///
  /// In en, this message translates to:
  /// **'Select member'**
  String get prescriptionMemberHint;

  /// No description provided for @attachPrescriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Attach prescription here'**
  String get attachPrescriptionTitle;

  /// No description provided for @uploadIdOrInsuranceLabel.
  ///
  /// In en, this message translates to:
  /// **'Upload emirates ID or insurance card'**
  String get uploadIdOrInsuranceLabel;

  /// No description provided for @idOrInsuranceTitle.
  ///
  /// In en, this message translates to:
  /// **'Emirates ID or insurance'**
  String get idOrInsuranceTitle;

  /// No description provided for @idOrInsuranceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A clear photo or scan'**
  String get idOrInsuranceSubtitle;

  /// No description provided for @deliveryAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get deliveryAddressLabel;

  /// No description provided for @deliveryAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Building, street, area, city'**
  String get deliveryAddressHint;

  /// No description provided for @notesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesLabel;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Add delivery instructions'**
  String get notesHint;

  /// No description provided for @submitRequestAction.
  ///
  /// In en, this message translates to:
  /// **'Submit request'**
  String get submitRequestAction;

  /// No description provided for @validationUploadPrescriptionDocs.
  ///
  /// In en, this message translates to:
  /// **'Please attach your prescription and Emirates ID or insurance card.'**
  String get validationUploadPrescriptionDocs;

  /// No description provided for @requestSubmittedTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Request '**
  String get requestSubmittedTitlePrefix;

  /// No description provided for @requestSubmittedTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'Submitted Successfully'**
  String get requestSubmittedTitleEmphasis;

  /// No description provided for @requestSubmittedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We have received your medicine request. We will let you know as soon as your medicine is on its way.'**
  String get requestSubmittedSubtitle;

  /// No description provided for @enquiriesComplaintsTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Enquiries & '**
  String get enquiriesComplaintsTitlePrefix;

  /// No description provided for @enquiriesComplaintsTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'complaints'**
  String get enquiriesComplaintsTitleEmphasis;

  /// No description provided for @addEnquiryComplaintTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Add '**
  String get addEnquiryComplaintTitlePrefix;

  /// No description provided for @addEnquiryComplaintTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'Enquiries & complaints'**
  String get addEnquiryComplaintTitleEmphasis;

  /// No description provided for @addEnquiryComplaintAction.
  ///
  /// In en, this message translates to:
  /// **'Add enquiry/complaint'**
  String get addEnquiryComplaintAction;

  /// No description provided for @submitEnquiryComplaintAction.
  ///
  /// In en, this message translates to:
  /// **'Submit enquiry/complaint'**
  String get submitEnquiryComplaintAction;

  /// No description provided for @enquiryStatusInReview.
  ///
  /// In en, this message translates to:
  /// **'Inreview'**
  String get enquiryStatusInReview;

  /// No description provided for @enquiryStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get enquiryStatusResolved;

  /// No description provided for @enquiryDocsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Docs'**
  String enquiryDocsCount(int count);

  /// No description provided for @enquirySubjectLabel.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get enquirySubjectLabel;

  /// No description provided for @enquirySubjectHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a subject'**
  String get enquirySubjectHint;

  /// No description provided for @enquiryMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get enquiryMessageLabel;

  /// No description provided for @enquiryMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Provide details of your complaint or enquiry'**
  String get enquiryMessageHint;

  /// No description provided for @supportingDocumentsLabel.
  ///
  /// In en, this message translates to:
  /// **'Supporting Documents'**
  String get supportingDocumentsLabel;

  /// No description provided for @attachSupportingDocsTitle.
  ///
  /// In en, this message translates to:
  /// **'Attach supporting docs'**
  String get attachSupportingDocsTitle;

  /// No description provided for @supportingDocsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'PDF, JPG or PNG · Up to 5 MB'**
  String get supportingDocsSubtitle;

  /// No description provided for @enquirySubmittedTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Enquiry '**
  String get enquirySubmittedTitlePrefix;

  /// No description provided for @enquirySubmittedTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get enquirySubmittedTitleEmphasis;

  /// No description provided for @enquirySubmittedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your enquiry or complaint has been received. Our support team will review it and get back to you shortly.'**
  String get enquirySubmittedSubtitle;

  /// No description provided for @noEnquiriesTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'No '**
  String get noEnquiriesTitlePrefix;

  /// No description provided for @noEnquiriesTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'enquiries yet'**
  String get noEnquiriesTitleEmphasis;

  /// No description provided for @noEnquiriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t submitted any enquiries or complaints yet.'**
  String get noEnquiriesSubtitle;

  /// No description provided for @sampleEnquiryTitle.
  ///
  /// In en, this message translates to:
  /// **'Issue with Claim'**
  String get sampleEnquiryTitle;

  /// No description provided for @sampleEnquiryDescription.
  ///
  /// In en, this message translates to:
  /// **'I submitted a reimbursement claim a few days ago, but the status is still showing as under review. I would like to know if any additional information or documents are required to proceed.'**
  String get sampleEnquiryDescription;

  /// No description provided for @notificationsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notificationsFilterAll;

  /// No description provided for @notificationsFilterUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread({count})'**
  String notificationsFilterUnread(int count);

  /// No description provided for @markAllAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllAsRead;

  /// No description provided for @notificationsToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get notificationsToday;

  /// No description provided for @notificationsPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get notificationsPrevious;

  /// No description provided for @notificationsNewCount.
  ///
  /// In en, this message translates to:
  /// **'{count} New'**
  String notificationsNewCount(int count);

  /// No description provided for @notificationsEmptyTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'No '**
  String get notificationsEmptyTitlePrefix;

  /// No description provided for @notificationsEmptyTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'notifications'**
  String get notificationsEmptyTitleEmphasis;

  /// No description provided for @notificationsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up! New updates will appear here.'**
  String get notificationsEmptySubtitle;

  /// No description provided for @sampleNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Claim Approved'**
  String get sampleNotificationTitle;

  /// No description provided for @sampleNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Your reimbursement claim has been approved.'**
  String get sampleNotificationBody;

  /// No description provided for @sampleNotificationStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get sampleNotificationStatus;

  /// No description provided for @sampleNotificationType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get sampleNotificationType;

  /// No description provided for @noConnectionTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'No '**
  String get noConnectionTitlePrefix;

  /// No description provided for @noConnectionTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'connection'**
  String get noConnectionTitleEmphasis;

  /// No description provided for @noConnectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'check your internet connection and try again'**
  String get noConnectionSubtitle;

  /// No description provided for @tryAgainAction.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgainAction;

  /// No description provided for @logoutDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Logout ?'**
  String get logoutDialogTitle;

  /// No description provided for @logoutDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to continue'**
  String get logoutDialogMessage;

  /// No description provided for @logoutAction.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutAction;

  /// No description provided for @emptyStateDefaultTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'No '**
  String get emptyStateDefaultTitlePrefix;

  /// No description provided for @emptyStateDefaultTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'data yet'**
  String get emptyStateDefaultTitleEmphasis;

  /// No description provided for @emptyStateDefaultSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show here right now.'**
  String get emptyStateDefaultSubtitle;

  /// No description provided for @noClaimsTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'No '**
  String get noClaimsTitlePrefix;

  /// No description provided for @noClaimsTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'claims yet'**
  String get noClaimsTitleEmphasis;

  /// No description provided for @noClaimsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your submitted claims will appear here.'**
  String get noClaimsSubtitle;

  /// No description provided for @noProvidersTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'No '**
  String get noProvidersTitlePrefix;

  /// No description provided for @noProvidersTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'providers found'**
  String get noProvidersTitleEmphasis;

  /// No description provided for @noProvidersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your search or filter criteria.'**
  String get noProvidersSubtitle;

  /// No description provided for @createPinTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Create your '**
  String get createPinTitlePrefix;

  /// No description provided for @createPinTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get createPinTitleEmphasis;

  /// No description provided for @createPinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use this 4-digit PIN for quick and secure access.'**
  String get createPinSubtitle;

  /// No description provided for @confirmYourPinLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm your PIN'**
  String get confirmYourPinLabel;

  /// No description provided for @confirmPinAction.
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get confirmPinAction;

  /// No description provided for @pinCreatedTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'PIN '**
  String get pinCreatedTitlePrefix;

  /// No description provided for @pinCreatedTitleEmphasis.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get pinCreatedTitleEmphasis;

  /// No description provided for @pinCreatedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your 4-digit app PIN has been set successfully.'**
  String get pinCreatedSubtitle;

  /// No description provided for @validationCurrentPinIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Current PIN is incorrect.'**
  String get validationCurrentPinIncorrect;

  /// No description provided for @welcomeBackPrefix.
  ///
  /// In en, this message translates to:
  /// **'Welcome back, '**
  String get welcomeBackPrefix;

  /// No description provided for @enterPinToContinue.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN to continue.'**
  String get enterPinToContinue;

  /// No description provided for @forgotPin.
  ///
  /// In en, this message translates to:
  /// **'Forgot PIN?'**
  String get forgotPin;

  /// No description provided for @notUserSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Not {name}? Sign in again'**
  String notUserSignInAgain(String name);

  /// No description provided for @validationIncorrectPin.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN. Please try again.'**
  String get validationIncorrectPin;

  /// No description provided for @toastErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Action Failed'**
  String get toastErrorTitle;

  /// No description provided for @toastSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Action Successful'**
  String get toastSuccessTitle;

  /// No description provided for @toastInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get toastInfoTitle;

  /// No description provided for @toastValidationTitle.
  ///
  /// In en, this message translates to:
  /// **'Required Information'**
  String get toastValidationTitle;

  /// No description provided for @toastNoInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'No Connection'**
  String get toastNoInternetTitle;

  /// No description provided for @toastIncorrectPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN'**
  String get toastIncorrectPinTitle;

  /// No description provided for @toastFileTooLargeTitle.
  ///
  /// In en, this message translates to:
  /// **'File Too Large'**
  String get toastFileTooLargeTitle;

  /// No description provided for @toastCopiedTitle.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get toastCopiedTitle;

  /// No description provided for @toastDownloadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get toastDownloadingTitle;

  /// No description provided for @biometricAuthReason.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to unlock with Face ID or fingerprint'**
  String get biometricAuthReason;

  /// No description provided for @biometricEnableReason.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to enable Face ID or fingerprint login'**
  String get biometricEnableReason;

  /// No description provided for @biometricVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'Biometric verification was cancelled or failed.'**
  String get biometricVerificationFailed;

  /// No description provided for @setPinRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Set App PIN First'**
  String get setPinRequiredTitle;

  /// No description provided for @setPinRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Please set a 4-digit App PIN first before enabling Face ID or fingerprint.'**
  String get setPinRequiredMessage;

  /// No description provided for @setPinAction.
  ///
  /// In en, this message translates to:
  /// **'Set PIN'**
  String get setPinAction;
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
