// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'سلامة';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get noInternet => 'لا يوجد اتصال بالإنترنت.';

  @override
  String get somethingWentWrong => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get languageEn => 'EN';

  @override
  String get languageAr => 'عَرَبِيّ';

  @override
  String get helloPrefix => 'مرحباً، ';

  @override
  String get welcomeEmphasis => 'أهلاً بك';

  @override
  String get memberId => 'رقم العضوية';

  @override
  String get emiratesId => 'الهوية الإماراتية';

  @override
  String get emailAddress => 'البريد الإلكتروني';

  @override
  String get enterMemberIdPrompt =>
      'أدخل رقم العضوية للمتابعة. سنرسل رمزاً إلى بريدك الإلكتروني';

  @override
  String get enterEmiratesIdPrompt =>
      'أدخل رقم الهوية الإماراتية للمتابعة. سنرسل رمزاً إلى بريدك الإلكتروني';

  @override
  String get enterEmailPrompt =>
      'أدخل بريدك الإلكتروني للمتابعة. سنرسل رمزاً إلى بريدك الإلكتروني';

  @override
  String get memberIdHint => 'SC 0000 0000 00';

  @override
  String get emiratesIdHint => '784-XXXX-XXXXXX-X';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get enterPasswordHint => 'أدخل كلمة المرور';

  @override
  String get forgetPassword => 'نسيت كلمة المرور؟';

  @override
  String get continueAction => 'متابعة';

  @override
  String get newMemberQuestion => 'عضو جديد؟  ';

  @override
  String get registerNow => 'سجل الآن';

  @override
  String get getHelpWithoutSigningIn => 'احصل على المساعدة بدون تسجيل الدخول';

  @override
  String get createAccountTitlePrefix => 'أنشئ';

  @override
  String get createAccountTitleEmphasis => ' حسابك';

  @override
  String get countryLabel => 'الدولة';

  @override
  String get countryUae => 'الإمارات العربية المتحدة';

  @override
  String get countrySaudiArabia => 'المملكة العربية السعودية';

  @override
  String get countryKuwait => 'الكويت';

  @override
  String get countryBahrain => 'البحرين';

  @override
  String get countryOman => 'عُمان';

  @override
  String get countryQatar => 'قطر';

  @override
  String get selectDocumentTypeLabel => 'اختر نوع الوثيقة';

  @override
  String get enterYourMemberIdHint => 'أدخل رقم العضوية';

  @override
  String get emailAddressFieldLabel => 'البريد الإلكتروني';

  @override
  String get enterYourEmailHint => 'أدخل بريدك الإلكتروني';

  @override
  String get mobileNumberLabel => 'رقم الجوال';

  @override
  String get mobileNumberHint => '88 645 6333';

  @override
  String get dateOfBirthLabel => 'تاريخ الميلاد';

  @override
  String get dateOfBirthHint => '30-12-2002';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get iAmNotARobot => 'أنا لست برنامج روبوت';

  @override
  String get captchaBadgeTitle => 'reCAPTCHA';

  @override
  String get captchaPrivacyTerms => 'الخصوصية · الشروط';

  @override
  String get validationCompleteCaptcha =>
      'يرجى التأكد من أنك لست برنامج روبوت.';

  @override
  String get iAgreeToThe => 'أوافق على ';

  @override
  String get termsAndConditions => 'الشروط والأحكام';

  @override
  String get registerAction => 'تسجيل';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟  ';

  @override
  String get signInAction => 'تسجيل الدخول';

  @override
  String get enterYourCodePrefix => 'أدخل';

  @override
  String get enterYourCodeEmphasis => ' الرمز';

  @override
  String get forgotPasswordPrefix => 'نسيت';

  @override
  String get forgotPasswordEmphasis => ' كلمة المرور';

  @override
  String get otpSentEmailPrefix =>
      'لقد أرسلنا رمزاً مكوناً من 6 أرقام إلى بريدك الإلكتروني المسجل ';

  @override
  String get otpSentPhonePrefix =>
      'لقد أرسلنا رمزاً مكوناً من 6 أرقام إلى رقم جوالك المسجل ';

  @override
  String get verifyAction => 'تحقق';

  @override
  String resendCodeIn(String time) {
    return 'إعادة إرسال الرمز خلال $time';
  }

  @override
  String get resendCodeNow => 'إعادة إرسال الرمز';

  @override
  String getOtpViaPhone(String phone) {
    return 'احصل على الرمز عبر الهاتف $phone';
  }

  @override
  String get createNewPasswordTitle => 'إنشاء كلمة مرور جديدة';

  @override
  String get createNewPasswordSubtitle => 'قم بتعيين كلمة مرور جديدة لحسابك.';

  @override
  String get newPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get resetPasswordAction => 'إعادة تعيين كلمة المرور';

  @override
  String get resetPasswordSuccessPrefix => 'تمت إعادة تعيين كلمة المرور ';

  @override
  String get resetPasswordSuccessEmphasis => 'بنجاح';

  @override
  String get resetPasswordSuccessMessage =>
      'تمت إعادة تعيين كلمة المرور الخاصة بك. يمكنك الآن تسجيل الدخول بكلمة المرور الجديدة.';

  @override
  String get backToLogin => 'العودة إلى تسجيل الدخول';

  @override
  String get getHelpTitlePrefix => 'احصل على';

  @override
  String get getHelpTitleEmphasis => ' المساعدة';

  @override
  String get callUsInsideUae => 'اتصل بنا - داخل الإمارات';

  @override
  String get callUsOutsideUae => 'اتصل بنا - خارج الإمارات';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String copiedToClipboard(String value) {
    return 'تم نسخ $value إلى الحافظة';
  }

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navPolicies => 'الوثائق';

  @override
  String get navClaims => 'المطالبات';

  @override
  String get navProviders => 'مقدمو الخدمة';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get homeGreetingPrefix => 'مساء الخير،';

  @override
  String get homeSampleFirstName => 'فاطمة';

  @override
  String get homeSampleFullName => 'فاطمة أحمد';

  @override
  String get homeSampleInitials => 'ف أ';

  @override
  String get privilegeBadge => 'بريفليج';

  @override
  String validToPrefix(String date) {
    return 'صالح حتى $date';
  }

  @override
  String get eCardAction => 'بطاقتي';

  @override
  String get eCardSheetTitle => 'بطاقة العضوية الإلكترونية';

  @override
  String get eCardSheetSubtitle =>
      'اعرض هذه البطاقة لدى أي مزود رعاية صحية ضمن الشبكة.';

  @override
  String get quickActionFindCare => 'ابحث عن\nرعاية';

  @override
  String get quickActionSubmitClaim => 'تقديم\nمطالبة';

  @override
  String get quickActionYourPolicy => 'وثيقة\nالتأمين';

  @override
  String get quickActionTalkToDoctor => 'تحدث إلى\nطبيب';

  @override
  String get yourClaimsTitle => 'مطالباتك';

  @override
  String get viewAllAction => 'عرض الكل';

  @override
  String get claimDentalCheckup => 'فحص الأسنان';

  @override
  String get claimMedicalConsultation => 'استشارة طبية';

  @override
  String claimSummaryFormat(String id, String amount) {
    return 'مطالبة $id · $amount';
  }

  @override
  String get claimStepReceived => 'تم الاستلام';

  @override
  String get claimStepInReview => 'قيد المراجعة';

  @override
  String get claimStepDecision => 'القرار';

  @override
  String get claimStepCurrent => 'الحالية';

  @override
  String get claimStepPending => 'معلق';

  @override
  String get anytimeBadge => 'في أي وقت';

  @override
  String get talkToADoctorTitle => 'تحدث إلى طبيب';

  @override
  String get callNowAction => 'اتصل الآن';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get providersDirectorySubtitle =>
      'ابحث عن المستشفيات والعيادات والصيدليات ضمن الشبكة القريبة منك.';

  @override
  String get claimsOverviewSubtitle =>
      'تتبع مطالبات الاسترداد والموافقات المسبقة المقدمة.';

  @override
  String get profileAccountSubtitle =>
      'إدارة اللغة وتفاصيل الوثيقة وجلسة الحساب.';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get exitDialogTitle => 'هل أنت متأكد أنك تريد الخروج؟';

  @override
  String get exitDialogMessage => 'أنت على وشك الخروج من التطبيق.';

  @override
  String get cancelAction => 'إلغاء';

  @override
  String get exitAction => 'خروج';

  @override
  String comingSoonMessage(String feature) {
    return 'ستتوفر ميزة $feature قريباً.';
  }

  @override
  String get homeWelcomeTitle => 'مرحباً بعودتك';

  @override
  String get homeDashboardSubtitle =>
      'مركز الرعاية الصحية والتأمين الخاص بك جاهز.';

  @override
  String get homePlaceholderCardTitle => 'نظرة عامة على التغطية النشطة';

  @override
  String get homePlaceholderCardBody =>
      'شاشة رئيسية تجريبية مع شريط تنقل سفلي. ستظهر وحدات الوثائق والمطالبات هنا.';

  @override
  String get signOutAction => 'تسجيل الخروج';

  @override
  String get validationRequiredField => 'يرجى تعبئة هذا الحقل المطلوب.';

  @override
  String get validationPasswordsDoNotMatch => 'كلمات المرور غير متطابقة.';

  @override
  String get validationAcceptTerms =>
      'يرجى الموافقة على الشروط والأحكام للمتابعة.';

  @override
  String get validationCompleteOtp =>
      'يرجى إدخال رمز التحقق المكون من 6 أرقام.';

  @override
  String get otpResentMessage => 'تم إرسال رمز تحقق جديد.';
}
