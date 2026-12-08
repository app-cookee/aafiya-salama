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
  String get navProviders => 'Providers';

  @override
  String get navProfile => 'Profile';

  @override
  String get homeGreetingPrefix => 'Good afternoon,';

  @override
  String get homeSampleFirstName => 'Fatima';

  @override
  String get homeSampleFullName => 'Fatima Ahmed';

  @override
  String get homeSampleInitials => 'FA';

  @override
  String get privilegeBadge => 'Privilege';

  @override
  String validToPrefix(String date) {
    return 'Valid to $date';
  }

  @override
  String get eCardAction => 'E-Card';

  @override
  String get eCardSheetTitle => 'Digital Membership E-Card';

  @override
  String get eCardSheetSubtitle =>
      'Present this card at any network healthcare provider.';

  @override
  String get quickActionFindCare => 'Find\nCare';

  @override
  String get quickActionSubmitClaim => 'Submit\na claim';

  @override
  String get quickActionYourPolicy => 'Your\npolicy';

  @override
  String get quickActionTalkToDoctor => 'Talk to\ndoctor';

  @override
  String get yourClaimsTitle => 'Your claims';

  @override
  String get viewAllAction => 'View all';

  @override
  String get claimDentalCheckup => 'Dental check-up';

  @override
  String get claimMedicalConsultation => 'Medical consultation';

  @override
  String claimSummaryFormat(String id, String amount) {
    return 'Claim $id · $amount';
  }

  @override
  String get claimStepReceived => 'Received';

  @override
  String get claimStepInReview => 'In review';

  @override
  String get claimStepDecision => 'Decision';

  @override
  String get claimStepCurrent => 'Current';

  @override
  String get claimStepPending => 'Pending';

  @override
  String get anytimeBadge => 'Anytime';

  @override
  String get talkToADoctorTitle => 'Talk to a doctor';

  @override
  String get callNowAction => 'Call now';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get providersDirectorySubtitle =>
      'Search network hospitals, clinics, and pharmacies near you.';

  @override
  String get claimsOverviewSubtitle =>
      'Track your submitted reimbursements and pre-approvals.';

  @override
  String get profileAccountSubtitle =>
      'Manage your language, policy details, and account session.';

  @override
  String get languageLabel => 'Language';

  @override
  String get exitDialogTitle => 'Are you sure you want to exit?';

  @override
  String get exitDialogMessage => 'You are about to exit the application.';

  @override
  String get cancelAction => 'Cancel';

  @override
  String get exitAction => 'Exit';

  @override
  String comingSoonMessage(String feature) {
    return '$feature will be available soon.';
  }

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

  @override
  String get submitClaimTitlePrefix => 'Submit a ';

  @override
  String get submitClaimTitleEmphasis => 'claim';

  @override
  String get claimStepDetails => 'Claim Details';

  @override
  String get claimStepSupportingDocs => 'Supporting Docs';

  @override
  String get claimStepBankDetails => 'Bank Details';

  @override
  String get claimStepReviewSubmit => 'Review & Submit';

  @override
  String get claimCountryLabel => 'Country';

  @override
  String get claimCountryHint => 'Select country';

  @override
  String get claimTreatmentReceiverLabel => 'Who received the treatment?';

  @override
  String get claimTreatmentReceiverHint => 'Select member';

  @override
  String get claimCareTypeLabel => 'What kind of care did you receive?';

  @override
  String get claimCareTypeHint => 'Select care type';

  @override
  String get claimHospitalLabel => 'Where you were treated';

  @override
  String get claimHospitalHint => 'Enter hospital name';

  @override
  String get claimDoctorLabel => 'Which doctor treated you?';

  @override
  String get claimDoctorHint => 'Enter doctor name';

  @override
  String get claimDateOfVisitLabel => 'Date of visit';

  @override
  String get claimDateOfVisitHint => 'DD-MM-YYYY';

  @override
  String get claimAmountPaidLabel => 'Amount you paid';

  @override
  String get nextAction => 'Next';

  @override
  String get uploadMedicalReportLabel => 'Upload your medical report';

  @override
  String get uploadMedicalReportAction => 'Attach medical report here';

  @override
  String get uploadReceiptLabel => 'Upload receipt / Proof of payment';

  @override
  String get uploadReceiptAction => 'Attach proof of payment';

  @override
  String get uploadPrescriptionLabel => 'Upload your prescription';

  @override
  String get uploadPrescriptionAction => 'Attach prescription here';

  @override
  String get uploadLabResultsLabel => 'Upload your lab results';

  @override
  String get uploadLabResultsAction => 'Attach lab results here';

  @override
  String get uploadOtherDocsLabel => 'Upload other supporting documents';

  @override
  String get uploadOtherDocsAction => 'Attach other docs';

  @override
  String get uploadFormatHint => 'PDF, JPG or PNG • Up to 5 MB';

  @override
  String get uploadOptionTitlePrefix => 'Select a ';

  @override
  String get uploadOptionTitleEmphasis => 'upload option';

  @override
  String get uploadOptionCamera => 'Camera';

  @override
  String get uploadOptionFiles => 'Files';

  @override
  String get uploadStatusComplete => 'Complete';

  @override
  String get uploadStatusUploading => 'Uploading...';

  @override
  String get uploadStatusFailed => 'Failed';

  @override
  String get validationUploadRequiredDocs =>
      'Please attach your medical report and proof of payment.';

  @override
  String get validationFileTooLarge => 'File must be 5 MB or smaller.';

  @override
  String get savedBankAccountsTitle => 'Previously Saved Bank Accounts';

  @override
  String get savedBankAccountsSubtitle =>
      'Select your preferred bank account, or add a new one to receive your claim amount.';

  @override
  String get useThisBankAccountAction => 'Use this bank account';

  @override
  String get ibanNoLabel => 'IBAN No';

  @override
  String get accountNoLabel => 'Account No';

  @override
  String get bankAccountHolderLabel => 'Account holder name';

  @override
  String get bankAccountHolderHint => 'Name as it appears on the account';

  @override
  String get bankNameLabel => 'Bank name';

  @override
  String get bankNameHint => 'Select bank';

  @override
  String get currencyLabel => 'Currency';

  @override
  String get currencyHint => 'Select currency';

  @override
  String get bankBranchLabel => 'Bank branch';

  @override
  String get bankBranchHint => 'Branch name';

  @override
  String get ibanLabel => 'IBAN';

  @override
  String get ibanHint => 'AE00 0000 0000 0000 0000 000';

  @override
  String get accountNoFieldLabel => 'Account No';

  @override
  String get accountNoHint => '0000 0000 0000 000';

  @override
  String get swiftCodeLabel => 'SWIFT code';

  @override
  String get swiftCodeHint => 'xxxxxxxxx';

  @override
  String get reviewAlmostThereTitle => 'Almost there';

  @override
  String get reviewAlmostThereSubtitle =>
      'Please take a moment to review your details. Make sure everything looks correct before submitting your claim.';

  @override
  String get reviewTreatmentReceivedBy => 'Treatment received by';

  @override
  String get reviewDateOfVisit => 'Date of visit';

  @override
  String get reviewBenefit => 'Benefit';

  @override
  String get reviewWhere => 'Where';

  @override
  String get reviewDoctor => 'Doctor';

  @override
  String get reviewAmountPaid => 'Amount paid';

  @override
  String get reviewAccountHolder => 'Account Holder';

  @override
  String get reviewBankBranch => 'Bank Branch';

  @override
  String get reviewDocumentsTitle => 'Documents';

  @override
  String get docTabMedicalReport => 'Medical Report';

  @override
  String get docTabPrescription => 'Prescription';

  @override
  String get docTabReceipt => 'Receipt';

  @override
  String get docTabLabResults => 'Lab Results';

  @override
  String get docTabOther => 'Other Docs';

  @override
  String get reviewDisclaimerPrefix => 'By submitting this form...';

  @override
  String get readMoreAction => 'Read More';

  @override
  String get submitClaimAction => 'Submit claim';

  @override
  String get validationAcceptDisclaimer =>
      'Please accept the claim submission disclaimer to continue.';

  @override
  String get claimDisclaimerTitlePrefix => 'Claim submission ';

  @override
  String get claimDisclaimerTitleEmphasis => 'disclaimer';

  @override
  String get claimDisclaimerBody =>
      'By submitting this form, I confirm that I am the patient concerned or, where the patient is under age, the patient\'s parent or legal guardian. I am requesting benefits under this claim and certify that all information and supporting details provided are, to the best of my knowledge and belief, true, accurate, and complete. I further authorize and consent to any physician, healthcare professional, hospital, clinic, or other relevant medical institution to release, discuss, and provide to the Insurer and/or Administrator any information relating to the patient\'s medical condition, treatment, healthcare records, medical history, and discharge information, whether historical or current, for the purpose of evaluating, processing, and administering this claim. I acknowledge and agree that a photocopy, scanned copy, or electronic copy of this authorization and consent shall be considered as valid, binding, and enforceable as the original signed document.';

  @override
  String get okayAction => 'Okay';

  @override
  String get claimSuccessTitleTop => 'Claim Submitted';

  @override
  String get claimSuccessTitleBottom => 'Successfully';

  @override
  String get claimSuccessSubtitle =>
      'Your claim has been submitted. Our team will review it and keep you updated on its progress.';

  @override
  String get backToHomeAction => 'Back to home';

  @override
  String get claimsHeaderPrefix => 'My ';

  @override
  String get claimsHeaderClaimsEmphasis => 'claims';

  @override
  String get claimsHeaderPreApprovalsEmphasis => 'pre-approvals';

  @override
  String get claimsTabReimbursement => 'Reimbursement';

  @override
  String get claimsTabPreApprovals => 'Pre-approvals';

  @override
  String get claimFilterAll => 'All';

  @override
  String get claimStatusApproved => 'Approved';

  @override
  String get claimStatusDeclined => 'Declined';

  @override
  String get claimsEmptyMessage => 'No claims found for the selected filter.';

  @override
  String get claimDetailsPrefix => 'Claim ';

  @override
  String get approvalDetailsPrefix => 'Approval ';

  @override
  String get detailsEmphasis => 'details';

  @override
  String get claimMemberTitle => 'Member';

  @override
  String get claimDetailsCardTitle => 'Claim';

  @override
  String get approvalDetailsCardTitle => 'Approval';

  @override
  String get claimTypeLabel => 'Type';

  @override
  String get claimTypePreApproval => 'Pre-approval';

  @override
  String get claimAmountApprovedLabel => 'Amount approved';

  @override
  String get claimNotYetDecided => 'Not yet decided';

  @override
  String get downloadAllDocumentsAction => 'Download all documents';

  @override
  String get downloadApprovalDetailsAction => 'Download approval details';

  @override
  String get sampleClinicName => 'Family dental clinic';

  @override
  String get sampleHospitalName => 'Medical Clinic';

  @override
  String get sampleDoctorShortName => 'Ahmed';

  @override
  String get sampleMemberSpouseName => 'Aisha Khalid';

  @override
  String get sampleMemberSpouseRelation => 'Spouse';

  @override
  String get submitAClaimAction => 'Submit a claim';

  @override
  String get findCareTitlePrefix => 'Find ';

  @override
  String get findCareTitleEmphasis => 'care';

  @override
  String get searchProvidersHint => 'Search providers';

  @override
  String get providerTypeAll => 'All';

  @override
  String get providerTypeHospital => 'Hospital';

  @override
  String get providerTypeClinic => 'Clinic';

  @override
  String get providerTypePharmacy => 'Pharmacy';

  @override
  String get filterResultsTitlePrefix => 'Filter ';

  @override
  String get filterResultsTitleEmphasis => 'results';

  @override
  String get providerTypeLabel => 'Provider Type';

  @override
  String get chooseCountryLabel => 'Choose a country';

  @override
  String get selectEmirateLabel => 'Select an emirate';

  @override
  String get selectEmiratesHint => 'Select emirates';

  @override
  String get preferredDistanceLabel => 'Choose your preferred distance';

  @override
  String distanceKm(String km) {
    return '$km Km';
  }

  @override
  String get distance5Km => '5 Km';

  @override
  String get distance10Km => '10 Km';

  @override
  String get distance15Km => '15 Km';

  @override
  String get distance20PlusKm => '20+ Km';

  @override
  String get applyFiltersAction => 'Apply filters';

  @override
  String get clearFiltersAction => 'Clear filters';

  @override
  String get providersEmptyMessage =>
      'No providers match your current search or filters.';

  @override
  String get countryUaeShort => 'UAE';

  @override
  String get countryKsa => 'Saudi Arabia';

  @override
  String get countryKsaShort => 'KSA';

  @override
  String get emirateDubai => 'Dubai';

  @override
  String get emirateAbuDhabi => 'Abu Dhabi';

  @override
  String get emirateSharjah => 'Sharjah';

  @override
  String get emirateAjman => 'Ajman';

  @override
  String get emirateRiyadh => 'Riyadh';

  @override
  String get providerPhoneLabel => 'Phone';

  @override
  String get providerEmailLabel => 'Email';

  @override
  String get providerWeekdaysLabel => 'Weekdays';

  @override
  String get providerOpeningHoursLabel => 'Opening hours';

  @override
  String get providerFridaysLabel => 'Fridays';

  @override
  String get providerServicesTitle => 'Services';

  @override
  String get careAcceptedSubtitle => 'Show your e-card at reception';

  @override
  String get callProviderAction => 'Call Now';

  @override
  String get profileHeaderTitle => 'My profile';

  @override
  String get profileMemberNumber => 'Member SC0000 0000 00';

  @override
  String get profileEmiratesIdMasked => '784 •••••••••••••••';

  @override
  String get profileEmiratesIdFull => '784-1990-1234567-1';

  @override
  String get profileEmailMasked => 'f•••••@••••••com';

  @override
  String get profileEmailFull => 'fatima.ahmed@salama.ae';

  @override
  String get profileMobileLabel => 'Mobile';

  @override
  String get profileMobileMasked => '+971 9•••••••00';

  @override
  String get profileMobileFull => '+971 50 123 4500';

  @override
  String get profileShowDetails => 'Show details';

  @override
  String get profileHideDetails => 'Hide details';

  @override
  String get profileMyFamily => 'My Family';

  @override
  String get profileMyPolicy => 'My Policy';

  @override
  String get profileBankAccounts => 'Bank Accounts';

  @override
  String get profileDownloadCenter => 'Download Center';

  @override
  String get profileMyEPrescriptions => 'My ePrescriptions';

  @override
  String get profileEnquiriesComplaints => 'Enquires & Complaints';

  @override
  String get profileContactUs => 'Contact Us';

  @override
  String get profileLogOut => 'Log out';

  @override
  String get profileSettingsTitle => 'Settings';

  @override
  String profileComingSoon(String feature) {
    return '$feature is coming soon';
  }

  @override
  String get bankAccountsTitlePrefix => 'Bank ';

  @override
  String get bankAccountsTitleEmphasis => 'accounts';

  @override
  String get bankAccountStatusActive => 'Active';

  @override
  String get bankAccountStatusExpired => 'Expired';

  @override
  String get addBankAccountAction => 'Add bank account';

  @override
  String get addBankAccountTitlePrefix => 'Add ';

  @override
  String get addBankAccountTitleEmphasis => 'bank account';

  @override
  String get saveBankAccountAction => 'Save bank account';

  @override
  String get bankAccountAddedTitlePrefix => 'Bank Account Added ';

  @override
  String get bankAccountAddedTitleEmphasis => 'Successfully';

  @override
  String get bankAccountAddedSubtitle =>
      'Your bank details have been saved successfully. You can now use this account to receive your claim reimbursements.';

  @override
  String get bankAccountRemovedMessage => 'Bank account removed';

  @override
  String get bankAccountsEmptyTitle => 'No bank accounts yet';

  @override
  String get bankAccountsEmptySubtitle =>
      'Add a bank account to receive your claim reimbursements.';

  @override
  String get doneAction => 'Done';

  @override
  String get myPolicyHeaderTitle => 'My policy';

  @override
  String get policyDetailsTitle => 'Policy Details';

  @override
  String get policyNumberLabel => 'Policy Number';

  @override
  String get memberIdLabel => 'Member ID';

  @override
  String get membershipStatusLabel => 'Membership Status';

  @override
  String get statusAssigned => 'Assigned';

  @override
  String get coverStartedLabel => 'Cover Started';

  @override
  String get validUntilLabel => 'Valid until';

  @override
  String get tierLabel => 'Tier';

  @override
  String get carePrivilegeTier => 'Care Privilege';

  @override
  String get whereCoveredLabel => 'Where you are covered';

  @override
  String get uaeAndGcc => 'UAE & GCC';

  @override
  String get insurerLabel => 'Insurer';

  @override
  String get yourFamilyLabel => 'Your family';

  @override
  String linkedMembersCount(int count) {
    return '$count Linked members';
  }

  @override
  String get whatIsCoveredTitle => 'What is covered';

  @override
  String get coverageInpatient => 'Inpatient';

  @override
  String get coverageOutpatient => 'Outpatient';

  @override
  String get coverageEmergencyServices => 'Emergency services';

  @override
  String get downloadTableOfBenefitsAction => 'Download Table of Benefits';

  @override
  String get downloadPolicyDocumentAction => 'Download Policy Document';

  @override
  String downloadingDocumentMessage(String document) {
    return 'Downloading $document...';
  }

  @override
  String get talkToDoctorSubtitle =>
      'Speak with a licensed doctor, without an appointment';

  @override
  String get talkToDoctorLicensed => 'Licensed doctors';

  @override
  String get talkToDoctorNoAppointment => 'No appointment needed';

  @override
  String get talkToDoctorPrivateSecure => 'Private and secure';

  @override
  String doctorSupportLine(String number) {
    return 'Doctor support $number';
  }

  @override
  String get myFamilyTitlePrefix => 'My ';

  @override
  String get myFamilyTitleEmphasis => 'family';

  @override
  String get myPolicyTitlePrefix => 'My ';

  @override
  String get myPolicyTitleEmphasis => 'policy';

  @override
  String memberPolicyTitlePrefix(String name) {
    return '$name\'s ';
  }

  @override
  String memberPolicyTitleEmphasis(Object name) {
    return 'policy';
  }

  @override
  String get appSettingsTitlePrefix => 'App ';

  @override
  String get appSettingsTitleEmphasis => 'settings';

  @override
  String get generalSettingsSectionTitle => 'General Settings';

  @override
  String get appLanguageLabel => 'App Language';

  @override
  String get englishLanguageName => 'English';

  @override
  String get arabicLanguageName => 'عَرَبِيّ';

  @override
  String get changeMobileNoItem => 'Change Mobile No';

  @override
  String get changeEmailIdItem => 'Change Email ID';

  @override
  String get securitySettingsSectionTitle => 'Security Settings';

  @override
  String get changePasswordItem => 'Change Password';

  @override
  String get setChangeAppPinItem => 'Set/Change App PIN';

  @override
  String get useBiometricsLabel => 'Use Face ID or fingerprint';

  @override
  String get myAddressLabel => 'My address';

  @override
  String get editAction => 'Edit';

  @override
  String get saveAction => 'Save';

  @override
  String get sampleAddress =>
      'Al Olaya Street, Building 2456, King Fahd District, Riyadh 12271, Saudi Arabia.';

  @override
  String get addressSavedMessage => 'Address updated';

  @override
  String get selectPreferredLanguagePrefix => 'Select ';

  @override
  String get selectPreferredLanguageEmphasis => 'preferred language';

  @override
  String get changeLanguageAction => 'Change language';

  @override
  String get changeMobileTitlePrefix => 'Change ';

  @override
  String get changeMobileTitleEmphasis => 'mobile No';

  @override
  String get newMobileNumberLabel => 'New Mobile number';

  @override
  String get sendOtpAction => 'Send OTP';

  @override
  String get otpSentToDestination => 'We have sent a 6 digit code to';

  @override
  String get verifyAndChangeNumberAction => 'Verify & Change Number';

  @override
  String get mobileUpdatedTitlePrefix => 'Mobile Number Updated ';

  @override
  String get mobileUpdatedTitleEmphasis => 'Successfully';

  @override
  String get mobileUpdatedSubtitle =>
      'Your new mobile number has been saved and will be used for contact and OTP verification.';

  @override
  String get changeEmailTitlePrefix => 'Change ';

  @override
  String get changeEmailTitleEmphasis => 'email ID';

  @override
  String get newEmailAddressLabel => 'New email address';

  @override
  String get newEmailAddressHint => 'Enter your new email address';

  @override
  String get verifyAndChangeEmailAction => 'Verify & Change Email';

  @override
  String get emailUpdatedTitlePrefix => 'Email Address Updated ';

  @override
  String get emailUpdatedTitleEmphasis => 'Successfully';

  @override
  String get emailUpdatedSubtitle =>
      'Your new email address has been saved and will be used for communication and OTP verification.';

  @override
  String get changePinTitlePrefix => 'Change app ';

  @override
  String get changePinTitleEmphasis => 'PIN';

  @override
  String get currentPinLabel => 'Current PIN';

  @override
  String get newPinLabel => 'New PIN';

  @override
  String get confirmNewPinLabel => 'Confirm new PIN';

  @override
  String get changePinAction => 'Change PIN';

  @override
  String get validationCompletePin => 'Please enter the 4-digit PIN.';

  @override
  String get validationPinsDoNotMatch => 'PINs do not match.';

  @override
  String get pinChangedTitlePrefix => 'App PIN Changed ';

  @override
  String get pinChangedTitleEmphasis => 'Successfully';

  @override
  String get pinChangedSubtitle =>
      'Your App PIN has been updated. Use your new PIN the next time you log in.';

  @override
  String get changePasswordTitlePrefix => 'Change ';

  @override
  String get changePasswordTitleEmphasis => 'password';

  @override
  String get currentPasswordLabel => 'Current password';

  @override
  String get currentPasswordHint => 'Enter current password';

  @override
  String get enterNewPasswordHint => 'Enter new password';

  @override
  String get changePasswordAction => 'Change password';

  @override
  String get passwordUpdatedTitlePrefix => 'Password updated ';

  @override
  String get passwordUpdatedTitleEmphasis => 'Successfully';

  @override
  String get passwordUpdatedSubtitle =>
      'Your password has been changed successfully.';

  @override
  String get downloadCenterTitlePrefix => 'Download ';

  @override
  String get downloadCenterTitleEmphasis => 'center';

  @override
  String get downloadDocumentAction => 'Download';

  @override
  String downloadingFileMessage(String title) {
    return 'Downloading $title...';
  }

  @override
  String get myEPrescriptionsTitlePrefix => 'My ';

  @override
  String get myEPrescriptionsTitleEmphasis => 'ePrescriptions';

  @override
  String get prescriptionsTab => 'Prescriptions';

  @override
  String get referralsTab => 'Referrals';

  @override
  String get prescriptionDrugsAction => 'Drugs';

  @override
  String get prescriptionStatusInReview => 'In review';

  @override
  String get prescriptionStatusApproved => 'Approved';

  @override
  String get requestNewMedicineAction => 'Request new medicine';

  @override
  String get noReferralsTitlePrefix => 'No ';

  @override
  String get noReferralsTitleEmphasis => 'referrals yet';

  @override
  String get noReferralsSubtitle =>
      'Check back later for updates on your referrals.';

  @override
  String get drugDetailsTitlePrefix => 'Drug ';

  @override
  String get drugDetailsTitleEmphasis => 'details';

  @override
  String get closeAction => 'Close';

  @override
  String get newEPrescriptionTitlePrefix => 'New ';

  @override
  String get newEPrescriptionTitleEmphasis => 'ePrescription';

  @override
  String get prescriptionMemberLabel => 'Member';

  @override
  String get prescriptionMemberHint => 'Select member';

  @override
  String get attachPrescriptionTitle => 'Attach prescription here';

  @override
  String get uploadIdOrInsuranceLabel => 'Upload emirates ID or insurance card';

  @override
  String get idOrInsuranceTitle => 'Emirates ID or insurance';

  @override
  String get idOrInsuranceSubtitle => 'A clear photo or scan';

  @override
  String get deliveryAddressLabel => 'Delivery address';

  @override
  String get deliveryAddressHint => 'Building, street, area, city';

  @override
  String get notesLabel => 'Notes';

  @override
  String get notesHint => 'Add delivery instructions';

  @override
  String get submitRequestAction => 'Submit request';

  @override
  String get validationUploadPrescriptionDocs =>
      'Please attach your prescription and Emirates ID or insurance card.';

  @override
  String get requestSubmittedTitlePrefix => 'Request ';

  @override
  String get requestSubmittedTitleEmphasis => 'Submitted Successfully';

  @override
  String get requestSubmittedSubtitle =>
      'We have received your medicine request. We will let you know as soon as your medicine is on its way.';

  @override
  String get enquiriesComplaintsTitlePrefix => 'Enquiries & ';

  @override
  String get enquiriesComplaintsTitleEmphasis => 'complaints';

  @override
  String get addEnquiryComplaintTitlePrefix => 'Add ';

  @override
  String get addEnquiryComplaintTitleEmphasis => 'Enquiries & complaints';

  @override
  String get addEnquiryComplaintAction => 'Add enquiry/complaint';

  @override
  String get submitEnquiryComplaintAction => 'Submit enquiry/complaint';

  @override
  String get enquiryStatusInReview => 'Inreview';

  @override
  String get enquiryStatusResolved => 'Resolved';

  @override
  String enquiryDocsCount(int count) {
    return '$count Docs';
  }

  @override
  String get enquirySubjectLabel => 'Subject';

  @override
  String get enquirySubjectHint => 'Enter a subject';

  @override
  String get enquiryMessageLabel => 'Message';

  @override
  String get enquiryMessageHint =>
      'Provide details of your complaint or enquiry';

  @override
  String get supportingDocumentsLabel => 'Supporting Documents';

  @override
  String get attachSupportingDocsTitle => 'Attach supporting docs';

  @override
  String get supportingDocsSubtitle => 'PDF, JPG or PNG · Up to 5 MB';

  @override
  String get enquirySubmittedTitlePrefix => 'Enquiry ';

  @override
  String get enquirySubmittedTitleEmphasis => 'Submitted';

  @override
  String get enquirySubmittedSubtitle =>
      'Your enquiry or complaint has been received. Our support team will review it and get back to you shortly.';

  @override
  String get noEnquiriesTitlePrefix => 'No ';

  @override
  String get noEnquiriesTitleEmphasis => 'enquiries yet';

  @override
  String get noEnquiriesSubtitle =>
      'You haven\'t submitted any enquiries or complaints yet.';

  @override
  String get sampleEnquiryTitle => 'Issue with Claim';

  @override
  String get sampleEnquiryDescription =>
      'I submitted a reimbursement claim a few days ago, but the status is still showing as under review. I would like to know if any additional information or documents are required to proceed.';

  @override
  String get notificationsFilterAll => 'All';

  @override
  String notificationsFilterUnread(int count) {
    return 'Unread($count)';
  }

  @override
  String get markAllAsRead => 'Mark all as read';

  @override
  String get notificationsToday => 'Today';

  @override
  String get notificationsPrevious => 'Previous';

  @override
  String notificationsNewCount(int count) {
    return '$count New';
  }

  @override
  String get notificationsEmptyTitlePrefix => 'No ';

  @override
  String get notificationsEmptyTitleEmphasis => 'notifications';

  @override
  String get notificationsEmptySubtitle =>
      'You\'re all caught up! New updates will appear here.';

  @override
  String get sampleNotificationTitle => 'Claim Approved';

  @override
  String get sampleNotificationBody =>
      'Your reimbursement claim has been approved.';

  @override
  String get sampleNotificationStatus => 'Status';

  @override
  String get sampleNotificationType => 'Type';

  @override
  String get noConnectionTitlePrefix => 'No ';

  @override
  String get noConnectionTitleEmphasis => 'connection';

  @override
  String get noConnectionSubtitle =>
      'check your internet connection and try again';

  @override
  String get tryAgainAction => 'Try again';

  @override
  String get logoutDialogTitle => 'Logout ?';

  @override
  String get logoutDialogMessage =>
      'You will need to sign in again to continue';

  @override
  String get logoutAction => 'Logout';

  @override
  String get emptyStateDefaultTitlePrefix => 'No ';

  @override
  String get emptyStateDefaultTitleEmphasis => 'data yet';

  @override
  String get emptyStateDefaultSubtitle => 'Nothing to show here right now.';

  @override
  String get noClaimsTitlePrefix => 'No ';

  @override
  String get noClaimsTitleEmphasis => 'claims yet';

  @override
  String get noClaimsSubtitle => 'Your submitted claims will appear here.';

  @override
  String get noProvidersTitlePrefix => 'No ';

  @override
  String get noProvidersTitleEmphasis => 'providers found';

  @override
  String get noProvidersSubtitle =>
      'Try adjusting your search or filter criteria.';

  @override
  String get createPinTitlePrefix => 'Create your ';

  @override
  String get createPinTitleEmphasis => 'PIN';

  @override
  String get createPinSubtitle =>
      'Use this 4-digit PIN for quick and secure access.';

  @override
  String get confirmYourPinLabel => 'Confirm your PIN';

  @override
  String get confirmPinAction => 'Confirm PIN';

  @override
  String get pinCreatedTitlePrefix => 'PIN ';

  @override
  String get pinCreatedTitleEmphasis => 'Created';

  @override
  String get pinCreatedSubtitle =>
      'Your 4-digit app PIN has been set successfully.';

  @override
  String get validationCurrentPinIncorrect => 'Current PIN is incorrect.';

  @override
  String get welcomeBackPrefix => 'Welcome back, ';

  @override
  String get enterPinToContinue => 'Enter your PIN to continue.';

  @override
  String get forgotPin => 'Forgot PIN?';

  @override
  String notUserSignInAgain(String name) {
    return 'Not $name? Sign in again';
  }

  @override
  String get validationIncorrectPin => 'Incorrect PIN. Please try again.';

  @override
  String get toastErrorTitle => 'Action Failed';

  @override
  String get toastSuccessTitle => 'Action Successful';

  @override
  String get toastInfoTitle => 'Information';

  @override
  String get toastValidationTitle => 'Required Information';

  @override
  String get toastNoInternetTitle => 'No Connection';

  @override
  String get toastIncorrectPinTitle => 'Incorrect PIN';

  @override
  String get toastFileTooLargeTitle => 'File Too Large';

  @override
  String get toastCopiedTitle => 'Copied';

  @override
  String get toastDownloadingTitle => 'Downloading';

  @override
  String get biometricAuthReason =>
      'Authenticate to unlock with Face ID or fingerprint';

  @override
  String get biometricEnableReason =>
      'Authenticate to enable Face ID or fingerprint login';

  @override
  String get biometricVerificationFailed =>
      'Biometric verification was cancelled or failed.';

  @override
  String get setPinRequiredTitle => 'Set App PIN First';

  @override
  String get setPinRequiredMessage =>
      'Please set a 4-digit App PIN first before enabling Face ID or fingerprint.';

  @override
  String get setPinAction => 'Set PIN';
}
