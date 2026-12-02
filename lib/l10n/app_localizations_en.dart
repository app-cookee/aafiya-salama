// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Salama';

  @override
  String get retry => 'Retry';

  @override
  String get noInternet => 'No internet connection.';

  @override
  String get somethingWentWrong => 'Something went wrong. Please try again.';

  @override
  String get languageEn => 'EN';

  @override
  String get languageAr => 'عَرَبِيّ';

  @override
  String get helloPrefix => 'Hello, ';

  @override
  String get welcomeEmphasis => 'welcome';

  @override
  String get memberId => 'Member ID';

  @override
  String get emiratesId => 'Emirates ID';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get enterMemberIdPrompt =>
      'Enter your Member ID to continue. We will send a code to your email';

  @override
  String get enterEmiratesIdPrompt =>
      'Enter your Emirates ID to continue. We will send a code to your email';

  @override
  String get enterEmailPrompt =>
      'Enter your Email Address to continue. We will send a code to your email';

  @override
  String get memberIdHint => 'SC 0000 0000 00';

  @override
  String get emiratesIdHint => '784-XXXX-XXXXXX-X';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get enterPasswordHint => 'Enter password';

  @override
  String get forgetPassword => 'Forget Password?';

  @override
  String get continueAction => 'Continue';

  @override
  String get newMemberQuestion => 'New Member?  ';

  @override
  String get registerNow => 'Register Now';

  @override
  String get getHelpWithoutSigningIn => 'Get help without signing in';

  @override
  String get createAccountTitlePrefix => 'Create your';

  @override
  String get createAccountTitleEmphasis => ' account';

  @override
  String get countryLabel => 'Country';

  @override
  String get countryUae => 'United Arab Emirates';

  @override
  String get countrySaudiArabia => 'Saudi Arabia';

  @override
  String get countryKuwait => 'Kuwait';

  @override
  String get countryBahrain => 'Bahrain';

  @override
  String get countryOman => 'Oman';

  @override
  String get countryQatar => 'Qatar';

  @override
  String get selectDocumentTypeLabel => 'Select your document type';

  @override
  String get enterYourMemberIdHint => 'Enter your member ID';

  @override
  String get emailAddressFieldLabel => 'Email address';

  @override
  String get enterYourEmailHint => 'Enter your email address';

  @override
  String get mobileNumberLabel => 'Mobile number';

  @override
  String get mobileNumberHint => '88 645 6333';

  @override
  String get dateOfBirthLabel => 'Date of birth';

  @override
  String get dateOfBirthHint => '30-12-2002';

  @override
  String get passwordLabel => 'Password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get iAmNotARobot => 'I\'m not a robot';

  @override
  String get captchaBadgeTitle => 'reCAPTCHA';

  @override
  String get captchaPrivacyTerms => 'Privacy · Terms';

  @override
  String get validationCompleteCaptcha =>
      'Please verify that you are not a robot.';

  @override
  String get iAgreeToThe => 'I agree to the ';

  @override
  String get termsAndConditions => 'Terms & Conditions';

  @override
  String get registerAction => 'Register';

  @override
  String get alreadyHaveAccount => 'Already have an account?  ';

  @override
  String get signInAction => 'Sign in';

  @override
  String get enterYourCodePrefix => 'Enter your';

  @override
  String get enterYourCodeEmphasis => ' code';

  @override
  String get forgotPasswordPrefix => 'Forgot';

  @override
  String get forgotPasswordEmphasis => ' password';

  @override
  String get otpSentEmailPrefix =>
      'We have sent a 6 digit code to your registered email address you used during registration ';

  @override
  String get otpSentPhonePrefix =>
      'We have sent a 6 digit code to your registered phone number you used during registration ';

  @override
  String get verifyAction => 'Verify';

  @override
  String resendCodeIn(String time) {
    return 'Resend Code in $time';
  }

  @override
  String get resendCodeNow => 'Resend Code';

  @override
  String getOtpViaPhone(String phone) {
    return 'Get OTP via Phone $phone';
  }

  @override
  String get createNewPasswordTitle => 'Create New Password';

  @override
  String get createNewPasswordSubtitle =>
      'Set a new password for your account.';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get resetPasswordAction => 'Reset password';

  @override
  String get resetPasswordSuccessPrefix => 'Reset Password ';

  @override
  String get resetPasswordSuccessEmphasis => 'Successful';

  @override
  String get resetPasswordSuccessMessage =>
      'Your password has been reset. You can now log in with your new password.';

  @override
  String get backToLogin => 'Back to login';

  @override
  String get getHelpTitlePrefix => 'Get';

  @override
  String get getHelpTitleEmphasis => ' help';

  @override
  String get callUsInsideUae => 'Call Us - Inside UAE';

  @override
  String get callUsOutsideUae => 'Call Us - Outside UAE';

  @override
  String get emailLabel => 'Email';

  @override
  String copiedToClipboard(String value) {
    return 'Copied $value to clipboard';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navPolicies => 'Policies';

  @override
  String get navClaims => 'Claims';

  @override
  String get navProfile => 'Profile';

  @override
  String get homeWelcomeTitle => 'Welcome back';

  @override
  String get homeDashboardSubtitle =>
      'Your healthcare & insurance hub is ready.';

  @override
  String get homePlaceholderCardTitle => 'Active Coverage Overview';

  @override
  String get homePlaceholderCardBody =>
      'Dummy home screen with bottom navigation. Policy and claim modules will appear here.';

  @override
  String get signOutAction => 'Sign Out';

  @override
  String get validationRequiredField => 'Please fill in this required field.';

  @override
  String get validationPasswordsDoNotMatch => 'Passwords do not match.';

  @override
  String get validationAcceptTerms =>
      'Please accept the Terms & Conditions to continue.';

  @override
  String get validationCompleteOtp =>
      'Please enter the 6-digit verification code.';

  @override
  String get otpResentMessage => 'A new verification code has been sent.';
}
