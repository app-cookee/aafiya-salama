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

  @override
  String get submitClaimTitlePrefix => 'تقديم ';

  @override
  String get submitClaimTitleEmphasis => 'مطالبة';

  @override
  String get claimStepDetails => 'تفاصيل المطالبة';

  @override
  String get claimStepSupportingDocs => 'المستندات الداعمة';

  @override
  String get claimStepBankDetails => 'البيانات البنكية';

  @override
  String get claimStepReviewSubmit => 'المراجعة والإرسال';

  @override
  String get claimCountryLabel => 'الدولة';

  @override
  String get claimCountryHint => 'اختر الدولة';

  @override
  String get claimTreatmentReceiverLabel => 'من تلقى العلاج؟';

  @override
  String get claimTreatmentReceiverHint => 'اختر العضو';

  @override
  String get claimCareTypeLabel => 'ما نوع الرعاية التي تلقيتها؟';

  @override
  String get claimCareTypeHint => 'اختر نوع الرعاية';

  @override
  String get claimHospitalLabel => 'مكان تلقي العلاج';

  @override
  String get claimHospitalHint => 'أدخل اسم المستشفى';

  @override
  String get claimDoctorLabel => 'من الطبيب الذي عالجك؟';

  @override
  String get claimDoctorHint => 'أدخل اسم الطبيب';

  @override
  String get claimDateOfVisitLabel => 'تاريخ الزيارة';

  @override
  String get claimDateOfVisitHint => 'DD-MM-YYYY';

  @override
  String get claimAmountPaidLabel => 'المبلغ المدفوع';

  @override
  String get nextAction => 'التالي';

  @override
  String get uploadMedicalReportLabel => 'تحميل التقرير الطبي';

  @override
  String get uploadMedicalReportAction => 'إرفاق التقرير الطبي هنا';

  @override
  String get uploadReceiptLabel => 'تحميل الإيصال / إثبات الدفع';

  @override
  String get uploadReceiptAction => 'إرفاق إثبات الدفع';

  @override
  String get uploadPrescriptionLabel => 'إرفاق الوصفة الطبية';

  @override
  String get uploadPrescriptionAction => 'إرفاق الوصفة الطبية هنا';

  @override
  String get uploadLabResultsLabel => 'تحميل نتائج المختبر';

  @override
  String get uploadLabResultsAction => 'إرفاق نتائج المختبر هنا';

  @override
  String get uploadOtherDocsLabel => 'تحميل مستندات داعمة أخرى';

  @override
  String get uploadOtherDocsAction => 'إرفاق مستندات أخرى';

  @override
  String get uploadFormatHint => 'PDF أو JPG أو PNG • حتى 5 ميجابايت';

  @override
  String get uploadOptionTitlePrefix => 'اختر ';

  @override
  String get uploadOptionTitleEmphasis => 'طريقة التحميل';

  @override
  String get uploadOptionCamera => 'الكاميرا';

  @override
  String get uploadOptionFiles => 'الملفات';

  @override
  String get uploadStatusComplete => 'مكتمل';

  @override
  String get uploadStatusUploading => 'جارٍ التحميل...';

  @override
  String get uploadStatusFailed => 'فشل';

  @override
  String get validationUploadRequiredDocs =>
      'يرجى إرفاق التقرير الطبي وإثبات الدفع.';

  @override
  String get validationFileTooLarge =>
      'يجب أن يكون حجم الملف 5 ميجابايت أو أقل.';

  @override
  String get savedBankAccountsTitle => 'الحسابات البنكية المحفوظة مسبقاً';

  @override
  String get savedBankAccountsSubtitle =>
      'اختر حسابك البنكي المفضل أو أضف حساباً جديداً لاستلام مبلغ المطالبة.';

  @override
  String get useThisBankAccountAction => 'استخدم هذا الحساب البنكي';

  @override
  String get ibanNoLabel => 'رقم الآيبان';

  @override
  String get accountNoLabel => 'رقم الحساب';

  @override
  String get bankAccountHolderLabel => 'اسم صاحب الحساب';

  @override
  String get bankAccountHolderHint => 'الاسم كما يظهر في الحساب';

  @override
  String get bankNameLabel => 'اسم البنك';

  @override
  String get bankNameHint => 'اختر البنك';

  @override
  String get currencyLabel => 'العملة';

  @override
  String get currencyHint => 'اختر العملة';

  @override
  String get bankBranchLabel => 'فرع البنك';

  @override
  String get bankBranchHint => 'اسم الفرع';

  @override
  String get ibanLabel => 'رقم الآيبان';

  @override
  String get ibanHint => 'AE00 0000 0000 0000 0000 000';

  @override
  String get accountNoFieldLabel => 'رقم الحساب';

  @override
  String get accountNoHint => '0000 0000 0000 000';

  @override
  String get swiftCodeLabel => 'رمز السويفت';

  @override
  String get swiftCodeHint => 'xxxxxxxxx';

  @override
  String get reviewAlmostThereTitle => 'أوشكت على الانتهاء';

  @override
  String get reviewAlmostThereSubtitle =>
      'يرجى مراجعة التفاصيل والتأكد من صحة جميع المعلومات قبل تقديم المطالبة.';

  @override
  String get reviewTreatmentReceivedBy => 'المستفيد من العلاج';

  @override
  String get reviewDateOfVisit => 'تاريخ الزيارة';

  @override
  String get reviewBenefit => 'المنفعة';

  @override
  String get reviewWhere => 'مكان العلاج';

  @override
  String get reviewDoctor => 'الطبيب';

  @override
  String get reviewAmountPaid => 'المبلغ المدفوع';

  @override
  String get reviewAccountHolder => 'صاحب الحساب';

  @override
  String get reviewBankBranch => 'فرع البنك';

  @override
  String get reviewDocumentsTitle => 'المستندات';

  @override
  String get docTabMedicalReport => 'التقرير الطبي';

  @override
  String get docTabPrescription => 'الوصفة الطبية';

  @override
  String get docTabReceipt => 'الإيصال';

  @override
  String get docTabLabResults => 'نتائج المختبر';

  @override
  String get docTabOther => 'مستندات أخرى';

  @override
  String get reviewDisclaimerPrefix => 'بتقديم هذا النموذج...';

  @override
  String get readMoreAction => 'اقرأ المزيد';

  @override
  String get submitClaimAction => 'تقديم المطالبة';

  @override
  String get validationAcceptDisclaimer =>
      'يرجى الموافقة على إقرار تقديم المطالبة للمتابعة.';

  @override
  String get claimDisclaimerTitlePrefix => 'إقرار ';

  @override
  String get claimDisclaimerTitleEmphasis => 'تقديم المطالبة';

  @override
  String get claimDisclaimerBody =>
      'بتقديم هذا النموذج، أؤكد أنني المريض المعني أو، في حال كان المريض قاصراً، أنني أحد الوالدين أو الوصي القانوني للمريض. أطلب الحصول على المنافع بموجب هذه المطالبة وأقر بأن جميع المعلومات والتفاصيل الداعمة المقدمة صحيحة ودقيقة وكاملة حسب علمي واعتقادي. كما أفوّض وأوافق لأي طبيب أو أخصائي رعاية صحية أو مستشفى أو عيادة أو مؤسسة طبية ذات صلة بالإفصاح والمناقشة وتزويد شركة التأمين و/أو المسؤول بأي معلومات تتعلق بالحالة الطبية للمريض والعلاج والسجلات الصحية والتاريخ الطبي ومعلومات الخروج، سواء كانت سابقة أو حالية، لغرض تقييم ومعالجة وإدارة هذه المطالبة. وأقر وأوافق على أن النسخة المصورة أو الممسوحة ضوئياً أو الإلكترونية من هذا التفويض والموافقة تُعد صالحة وملزمة وقابلة للتنفيذ مثل المستند الأصلي الموقع.';

  @override
  String get okayAction => 'حسناً';

  @override
  String get claimSuccessTitleTop => 'تم تقديم المطالبة';

  @override
  String get claimSuccessTitleBottom => 'بنجاح';

  @override
  String get claimSuccessSubtitle =>
      'تم تقديم مطالبتك بنجاح. سيقوم فريقنا بمراجعتها وإبلاغك بمستجداتها.';

  @override
  String get backToHomeAction => 'العودة إلى الرئيسية';

  @override
  String get claimsHeaderPrefix => '';

  @override
  String get claimsHeaderClaimsEmphasis => 'مطالباتي';

  @override
  String get claimsHeaderPreApprovalsEmphasis => 'موافقاتي المسبقة';

  @override
  String get claimsTabReimbursement => 'التعويض';

  @override
  String get claimsTabPreApprovals => 'الموافقات المسبقة';

  @override
  String get claimFilterAll => 'الكل';

  @override
  String get claimStatusApproved => 'تمت الموافقة';

  @override
  String get claimStatusDeclined => 'مرفوض';

  @override
  String get claimsEmptyMessage => 'لا توجد مطالبات للتصفية المحددة.';

  @override
  String get claimDetailsPrefix => 'تفاصيل ';

  @override
  String get approvalDetailsPrefix => 'تفاصيل ';

  @override
  String get detailsEmphasis => 'المطالبة';

  @override
  String get claimMemberTitle => 'العضو';

  @override
  String get claimDetailsCardTitle => 'المطالبة';

  @override
  String get approvalDetailsCardTitle => 'الموافقة';

  @override
  String get claimTypeLabel => 'النوع';

  @override
  String get claimTypePreApproval => 'موافقة مسبقة';

  @override
  String get claimAmountApprovedLabel => 'المبلغ المعتمد';

  @override
  String get claimNotYetDecided => 'لم يُحدد بعد';

  @override
  String get downloadAllDocumentsAction => 'تنزيل جميع المستندات';

  @override
  String get downloadApprovalDetailsAction => 'تنزيل تفاصيل الموافقة';

  @override
  String get sampleClinicName => 'عيادة الأسنان العائلية';

  @override
  String get sampleHospitalName => 'العيادة الطبية';

  @override
  String get sampleDoctorShortName => 'أحمد';

  @override
  String get sampleMemberSpouseName => 'عائشة خالد';

  @override
  String get sampleMemberSpouseRelation => 'الزوجة';

  @override
  String get submitAClaimAction => 'تقديم مطالبة';

  @override
  String get findCareTitlePrefix => 'ابحث عن ';

  @override
  String get findCareTitleEmphasis => 'الرعاية';

  @override
  String get searchProvidersHint => 'ابحث عن مقدم خدمة';

  @override
  String get providerTypeAll => 'الكل';

  @override
  String get providerTypeHospital => 'مستشفى';

  @override
  String get providerTypeClinic => 'عيادة';

  @override
  String get providerTypePharmacy => 'صيدلية';

  @override
  String get filterResultsTitlePrefix => 'تصفية ';

  @override
  String get filterResultsTitleEmphasis => 'النتائج';

  @override
  String get providerTypeLabel => 'نوع مقدم الخدمة';

  @override
  String get chooseCountryLabel => 'اختر الدولة';

  @override
  String get selectEmirateLabel => 'اختر الإمارة';

  @override
  String get selectEmiratesHint => 'اختر الإمارة';

  @override
  String get preferredDistanceLabel => 'اختر المسافة المفضلة';

  @override
  String distanceKm(String km) {
    return '$km كم';
  }

  @override
  String get distance5Km => '5 كم';

  @override
  String get distance10Km => '10 كم';

  @override
  String get distance15Km => '15 كم';

  @override
  String get distance20PlusKm => '20+ كم';

  @override
  String get applyFiltersAction => 'تطبيق التصفية';

  @override
  String get clearFiltersAction => 'مسح التصفية';

  @override
  String get providersEmptyMessage =>
      'لا يوجد مقدمو خدمة يطابقون البحث أو التصفية الحالية.';

  @override
  String get countryUaeShort => 'الإمارات';

  @override
  String get countryKsa => 'المملكة العربية السعودية';

  @override
  String get countryKsaShort => 'السعودية';

  @override
  String get emirateDubai => 'دبي';

  @override
  String get emirateAbuDhabi => 'أبوظبي';

  @override
  String get emirateSharjah => 'الشارقة';

  @override
  String get emirateAjman => 'عجمان';

  @override
  String get emirateRiyadh => 'الرياض';

  @override
  String get providerPhoneLabel => 'الهاتف';

  @override
  String get providerEmailLabel => 'البريد الإلكتروني';

  @override
  String get providerWeekdaysLabel => 'أيام الأسبوع';

  @override
  String get providerOpeningHoursLabel => 'ساعات العمل';

  @override
  String get providerFridaysLabel => 'الجمعة';

  @override
  String get providerServicesTitle => 'الخدمات';

  @override
  String get careAcceptedSubtitle => 'أظهر بطاقتك الإلكترونية عند الاستقبال';

  @override
  String get callProviderAction => 'اتصل الآن';

  @override
  String get profileHeaderTitle => 'ملفي الشخصي';

  @override
  String get profileMemberNumber => 'عضو SC0000 0000 00';

  @override
  String get profileEmiratesIdMasked => '784 •••••••••••••••';

  @override
  String get profileEmiratesIdFull => '784-1990-1234567-1';

  @override
  String get profileEmailMasked => 'f•••••@••••••com';

  @override
  String get profileEmailFull => 'fatima.ahmed@salama.ae';

  @override
  String get profileMobileLabel => 'الجوال';

  @override
  String get profileMobileMasked => '+971 9•••••••00';

  @override
  String get profileMobileFull => '+971 50 123 4500';

  @override
  String get profileShowDetails => 'عرض التفاصيل';

  @override
  String get profileHideDetails => 'إخفاء التفاصيل';

  @override
  String get profileMyFamily => 'عائلتي';

  @override
  String get profileMyPolicy => 'وثيقتي';

  @override
  String get profileBankAccounts => 'الحسابات البنكية';

  @override
  String get profileDownloadCenter => 'مركز التنزيلات';

  @override
  String get profileMyEPrescriptions => 'وصفاتي الإلكترونية';

  @override
  String get profileEnquiriesComplaints => 'الاستفسارات والشكاوى';

  @override
  String get profileContactUs => 'تواصل معنا';

  @override
  String get profileLogOut => 'تسجيل الخروج';

  @override
  String get profileSettingsTitle => 'الإعدادات';

  @override
  String profileComingSoon(String feature) {
    return '$feature قريباً';
  }

  @override
  String get bankAccountsTitlePrefix => 'الحسابات ';

  @override
  String get bankAccountsTitleEmphasis => 'البنكية';

  @override
  String get bankAccountStatusActive => 'نشط';

  @override
  String get bankAccountStatusExpired => 'منتهي الصلاحية';

  @override
  String get addBankAccountAction => 'إضافة حساب بنكي';

  @override
  String get addBankAccountTitlePrefix => 'إضافة ';

  @override
  String get addBankAccountTitleEmphasis => 'حساب بنكي';

  @override
  String get saveBankAccountAction => 'حفظ الحساب البنكي';

  @override
  String get bankAccountAddedTitlePrefix => 'تمت إضافة الحساب البنكي ';

  @override
  String get bankAccountAddedTitleEmphasis => 'بنجاح';

  @override
  String get bankAccountAddedSubtitle =>
      'تم حفظ تفاصيل حسابك البنكي بنجاح. يمكنك الآن استخدام هذا الحساب لاستلام مبالغ تعويض المطالبات.';

  @override
  String get bankAccountRemovedMessage => 'تم حذف الحساب البنكي';

  @override
  String get bankAccountsEmptyTitle => 'لا توجد حسابات بنكية بعد';

  @override
  String get bankAccountsEmptySubtitle =>
      'أضف حساباً بنكياً لاستلام مبالغ تعويض المطالبات.';

  @override
  String get doneAction => 'تم';

  @override
  String get myPolicyHeaderTitle => 'وثيقتي';

  @override
  String get policyDetailsTitle => 'تفاصيل الوثيقة';

  @override
  String get policyNumberLabel => 'رقم الوثيقة';

  @override
  String get memberIdLabel => 'رقم العضوية';

  @override
  String get membershipStatusLabel => 'حالة العضوية';

  @override
  String get statusAssigned => 'مُفعّلة';

  @override
  String get coverStartedLabel => 'تاريخ بدء التغطية';

  @override
  String get validUntilLabel => 'صالحة حتى';

  @override
  String get tierLabel => 'الفئة';

  @override
  String get carePrivilegeTier => 'كير بريفيليج';

  @override
  String get whereCoveredLabel => 'نطاق التغطية';

  @override
  String get uaeAndGcc => 'الإمارات ودول الخليج';

  @override
  String get insurerLabel => 'شركة التأمين';

  @override
  String get yourFamilyLabel => 'عائلتك';

  @override
  String linkedMembersCount(int count) {
    return '$count أفراد مرتبطين';
  }

  @override
  String get whatIsCoveredTitle => 'ما الذي تشمله التغطية';

  @override
  String get coverageInpatient => 'العلاج الداخلي';

  @override
  String get coverageOutpatient => 'العلاج الخارجي';

  @override
  String get coverageEmergencyServices => 'خدمات الطوارئ';

  @override
  String get downloadTableOfBenefitsAction => 'تنزيل جدول المنافع';

  @override
  String get downloadPolicyDocumentAction => 'تنزيل وثيقة التأمين';

  @override
  String downloadingDocumentMessage(String document) {
    return 'جاري تنزيل $document...';
  }

  @override
  String get talkToDoctorSubtitle => 'تحدث مع طبيب مرخص، دون الحاجة إلى موعد';

  @override
  String get talkToDoctorLicensed => 'أطباء مرخصون';

  @override
  String get talkToDoctorNoAppointment => 'لا حاجة لموعد مسبق';

  @override
  String get talkToDoctorPrivateSecure => 'خاص وآمن';

  @override
  String doctorSupportLine(String number) {
    return 'دعم الأطباء $number';
  }

  @override
  String get myFamilyTitlePrefix => 'أفراد ';

  @override
  String get myFamilyTitleEmphasis => 'عائلتي';

  @override
  String get myPolicyTitlePrefix => 'وثيقتي';

  @override
  String get myPolicyTitleEmphasis => '';

  @override
  String memberPolicyTitlePrefix(String name) {
    return 'وثيقة ';
  }

  @override
  String memberPolicyTitleEmphasis(Object name) {
    return '$name';
  }

  @override
  String get appSettingsTitlePrefix => 'إعدادات ';

  @override
  String get appSettingsTitleEmphasis => 'التطبيق';

  @override
  String get generalSettingsSectionTitle => 'الإعدادات العامة';

  @override
  String get appLanguageLabel => 'لغة التطبيق';

  @override
  String get englishLanguageName => 'English';

  @override
  String get arabicLanguageName => 'عَرَبِيّ';

  @override
  String get changeMobileNoItem => 'تغيير رقم الجوال';

  @override
  String get changeEmailIdItem => 'تغيير البريد الإلكتروني';

  @override
  String get securitySettingsSectionTitle => 'إعدادات الأمان';

  @override
  String get changePasswordItem => 'تغيير كلمة المرور';

  @override
  String get setChangeAppPinItem => 'تعيين/تغيير رمز التطبيق';

  @override
  String get useBiometricsLabel => 'استخدام بصمة الوجه أو الإصبع';

  @override
  String get myAddressLabel => 'عنواني';

  @override
  String get editAction => 'تعديل';

  @override
  String get saveAction => 'حفظ';

  @override
  String get sampleAddress =>
      'شارع العليا، مبنى 2456، حي الملك فهد، الرياض 12271، المملكة العربية السعودية.';

  @override
  String get addressSavedMessage => 'تم تحديث العنوان';

  @override
  String get selectPreferredLanguagePrefix => 'اختر ';

  @override
  String get selectPreferredLanguageEmphasis => 'اللغة المفضلة';

  @override
  String get changeLanguageAction => 'تغيير اللغة';

  @override
  String get changeMobileTitlePrefix => 'تغيير ';

  @override
  String get changeMobileTitleEmphasis => 'رقم الجوال';

  @override
  String get newMobileNumberLabel => 'رقم الجوال الجديد';

  @override
  String get sendOtpAction => 'إرسال رمز التحقق';

  @override
  String get otpSentToDestination => 'لقد أرسلنا رمزاً مكوناً من 6 أرقام إلى';

  @override
  String get verifyAndChangeNumberAction => 'تحقق وتغيير الرقم';

  @override
  String get mobileUpdatedTitlePrefix => 'تم تحديث رقم الجوال ';

  @override
  String get mobileUpdatedTitleEmphasis => 'بنجاح';

  @override
  String get mobileUpdatedSubtitle =>
      'تم حفظ رقم جوالك الجديد وسيُستخدم للتواصل والتحقق عبر رمز OTP.';

  @override
  String get changeEmailTitlePrefix => 'تغيير ';

  @override
  String get changeEmailTitleEmphasis => 'البريد الإلكتروني';

  @override
  String get newEmailAddressLabel => 'البريد الإلكتروني الجديد';

  @override
  String get newEmailAddressHint => 'أدخل بريدك الإلكتروني الجديد';

  @override
  String get verifyAndChangeEmailAction => 'تحقق وتغيير البريد';

  @override
  String get emailUpdatedTitlePrefix => 'تم تحديث البريد الإلكتروني ';

  @override
  String get emailUpdatedTitleEmphasis => 'بنجاح';

  @override
  String get emailUpdatedSubtitle =>
      'تم حفظ بريدك الإلكتروني الجديد وسيُستخدم للتواصل والتحقق عبر رمز OTP.';

  @override
  String get changePinTitlePrefix => 'تغيير رمز ';

  @override
  String get changePinTitleEmphasis => 'التطبيق';

  @override
  String get currentPinLabel => 'الرمز الحالي';

  @override
  String get newPinLabel => 'الرمز الجديد';

  @override
  String get confirmNewPinLabel => 'تأكيد الرمز الجديد';

  @override
  String get changePinAction => 'تغيير الرمز';

  @override
  String get validationCompletePin => 'يرجى إدخال الرمز المكون من 4 أرقام.';

  @override
  String get validationPinsDoNotMatch => 'الرمزان غير متطابقين.';

  @override
  String get pinChangedTitlePrefix => 'تم تغيير رمز التطبيق ';

  @override
  String get pinChangedTitleEmphasis => 'بنجاح';

  @override
  String get pinChangedSubtitle =>
      'تم تحديث رمز التطبيق الخاص بك. استخدم رمزك الجديد في المرة القادمة لتسجيل الدخول.';

  @override
  String get changePasswordTitlePrefix => 'تغيير ';

  @override
  String get changePasswordTitleEmphasis => 'كلمة المرور';

  @override
  String get currentPasswordLabel => 'كلمة المرور الحالية';

  @override
  String get currentPasswordHint => 'أدخل كلمة المرور الحالية';

  @override
  String get enterNewPasswordHint => 'أدخل كلمة المرور الجديدة';

  @override
  String get changePasswordAction => 'تغيير كلمة المرور';

  @override
  String get passwordUpdatedTitlePrefix => 'تم تحديث كلمة المرور ';

  @override
  String get passwordUpdatedTitleEmphasis => 'بنجاح';

  @override
  String get passwordUpdatedSubtitle => 'تم تغيير كلمة المرور الخاصة بك بنجاح.';

  @override
  String get downloadCenterTitlePrefix => 'مركز ';

  @override
  String get downloadCenterTitleEmphasis => 'التنزيلات';

  @override
  String get downloadDocumentAction => 'تنزيل';

  @override
  String downloadingFileMessage(String title) {
    return 'جاري تنزيل $title...';
  }

  @override
  String get myEPrescriptionsTitlePrefix => 'وصفاتي ';

  @override
  String get myEPrescriptionsTitleEmphasis => 'الإلكترونية';

  @override
  String get prescriptionsTab => 'الوصفات';

  @override
  String get referralsTab => 'الإحالات';

  @override
  String get prescriptionDrugsAction => 'الأدوية';

  @override
  String get prescriptionStatusInReview => 'قيد المراجعة';

  @override
  String get prescriptionStatusApproved => 'موافق عليها';

  @override
  String get requestNewMedicineAction => 'طلب دواء جديد';

  @override
  String get noReferralsTitlePrefix => 'لا توجد ';

  @override
  String get noReferralsTitleEmphasis => 'إحالات بعد';

  @override
  String get noReferralsSubtitle => 'تحقق لاحقاً لمتابعة تحديثات إحالاتك.';

  @override
  String get drugDetailsTitlePrefix => 'تفاصيل ';

  @override
  String get drugDetailsTitleEmphasis => 'الأدوية';

  @override
  String get closeAction => 'إغلاق';

  @override
  String get newEPrescriptionTitlePrefix => 'وصفة إلكترونية ';

  @override
  String get newEPrescriptionTitleEmphasis => 'جديدة';

  @override
  String get prescriptionMemberLabel => 'العضو';

  @override
  String get prescriptionMemberHint => 'اختر العضو';

  @override
  String get attachPrescriptionTitle => 'أرفق الوصفة الطبية هنا';

  @override
  String get uploadIdOrInsuranceLabel =>
      'إرفاق الهوية الإماراتية أو بطاقة التأمين';

  @override
  String get idOrInsuranceTitle => 'الهوية الإماراتية أو بطاقة التأمين';

  @override
  String get idOrInsuranceSubtitle => 'صورة واضحة أو مسح ضوئي';

  @override
  String get deliveryAddressLabel => 'عنوان التوصيل';

  @override
  String get deliveryAddressHint => 'المبنى، الشارع، المنطقة، المدينة';

  @override
  String get notesLabel => 'ملاحظات';

  @override
  String get notesHint => 'أضف تعليمات التوصيل';

  @override
  String get submitRequestAction => 'إرسال الطلب';

  @override
  String get validationUploadPrescriptionDocs =>
      'يرجى إرفاق الوصفة الطبية والهوية الإماراتية أو بطاقة التأمين.';

  @override
  String get requestSubmittedTitlePrefix => 'تم إرسال الطلب ';

  @override
  String get requestSubmittedTitleEmphasis => 'بنجاح';

  @override
  String get requestSubmittedSubtitle =>
      'لقد استلمنا طلب الدواء الخاص بك. سنبلغك فور شحن أدويتك.';

  @override
  String get enquiriesComplaintsTitlePrefix => 'الاستفسارات ';

  @override
  String get enquiriesComplaintsTitleEmphasis => 'والشكاوى';

  @override
  String get addEnquiryComplaintTitlePrefix => 'إضافة ';

  @override
  String get addEnquiryComplaintTitleEmphasis => 'استفسار أو شكوى';

  @override
  String get addEnquiryComplaintAction => 'إضافة استفسار/شكوى';

  @override
  String get submitEnquiryComplaintAction => 'إرسال الاستفسار/الشكوى';

  @override
  String get enquiryStatusInReview => 'قيد المراجعة';

  @override
  String get enquiryStatusResolved => 'تم الحل';

  @override
  String enquiryDocsCount(int count) {
    return '$count مستندات';
  }

  @override
  String get enquirySubjectLabel => 'الموضوع';

  @override
  String get enquirySubjectHint => 'أدخل الموضوع';

  @override
  String get enquiryMessageLabel => 'الرسالة';

  @override
  String get enquiryMessageHint => 'قدم تفاصيل شكواك أو استفسارك';

  @override
  String get supportingDocumentsLabel => 'المستندات الداعمة';

  @override
  String get attachSupportingDocsTitle => 'إرفاق مستندات داعمة';

  @override
  String get supportingDocsSubtitle => 'PDF أو JPG أو PNG · حتى 5 ميجابايت';

  @override
  String get enquirySubmittedTitlePrefix => 'تم إرسال ';

  @override
  String get enquirySubmittedTitleEmphasis => 'الاستفسار';

  @override
  String get enquirySubmittedSubtitle =>
      'تم استلام استفسارك أو شكواك. سيقوم فريق الدعم بمراجعته والرد عليك قريباً.';

  @override
  String get noEnquiriesTitlePrefix => 'لا توجد ';

  @override
  String get noEnquiriesTitleEmphasis => 'استفسارات بعد';

  @override
  String get noEnquiriesSubtitle => 'لم تقم بإرسال أي استفسارات أو شكاوى بعد.';

  @override
  String get sampleEnquiryTitle => 'مشكلة في المطالبة';

  @override
  String get sampleEnquiryDescription =>
      'قدمت مطالبة استرداد قبل بضعة أيام، لكن الحالة لا تزال قيد المراجعة. أود معرفة ما إذا كانت هناك حاجة لأي معلومات أو مستندات إضافية للمتابعة.';

  @override
  String get notificationsFilterAll => 'الكل';

  @override
  String notificationsFilterUnread(int count) {
    return 'غير مقروءة ($count)';
  }

  @override
  String get markAllAsRead => 'تحديد الكل كمقروء';

  @override
  String get notificationsToday => 'اليوم';

  @override
  String get notificationsPrevious => 'السابق';

  @override
  String notificationsNewCount(int count) {
    return '$count جديد';
  }

  @override
  String get notificationsEmptyTitlePrefix => 'لا توجد ';

  @override
  String get notificationsEmptyTitleEmphasis => 'إشعارات';

  @override
  String get notificationsEmptySubtitle =>
      'لقد اطلعت على جميع الإشعارات! ستظهر التحديثات الجديدة هنا.';

  @override
  String get sampleNotificationTitle => 'تمت الموافقة على المطالبة';

  @override
  String get sampleNotificationBody =>
      'تمت الموافقة على مطالبة الاسترداد الخاصة بك.';

  @override
  String get sampleNotificationStatus => 'الحالة';

  @override
  String get sampleNotificationType => 'النوع';

  @override
  String get noConnectionTitlePrefix => 'لا يوجد ';

  @override
  String get noConnectionTitleEmphasis => 'اتصال';

  @override
  String get noConnectionSubtitle => 'تحقق من اتصالك بالإنترنت وحاول مرة أخرى';

  @override
  String get tryAgainAction => 'حاول مرة أخرى';

  @override
  String get logoutDialogTitle => 'تسجيل الخروج؟';

  @override
  String get logoutDialogMessage => 'ستحتاج إلى تسجيل الدخول مرة أخرى للمتابعة';

  @override
  String get logoutAction => 'تسجيل الخروج';

  @override
  String get emptyStateDefaultTitlePrefix => 'لا توجد ';

  @override
  String get emptyStateDefaultTitleEmphasis => 'بيانات بعد';

  @override
  String get emptyStateDefaultSubtitle => 'لا يوجد شيء لعرضه هنا حالياً.';

  @override
  String get noClaimsTitlePrefix => 'لا توجد ';

  @override
  String get noClaimsTitleEmphasis => 'مطالبات بعد';

  @override
  String get noClaimsSubtitle => 'ستظهر مطالباتك المقدمة هنا.';

  @override
  String get noProvidersTitlePrefix => 'لا يوجد ';

  @override
  String get noProvidersTitleEmphasis => 'مقدمو خدمات';

  @override
  String get noProvidersSubtitle => 'حاول تعديل معايير البحث أو التصفية.';

  @override
  String get createPinTitlePrefix => 'أنشئ ';

  @override
  String get createPinTitleEmphasis => 'رمز PIN';

  @override
  String get createPinSubtitle =>
      'استخدم رمز PIN المكون من 4 أرقام للوصول السريع والآمن.';

  @override
  String get confirmYourPinLabel => 'تأكيد رمز PIN';

  @override
  String get confirmPinAction => 'تأكيد رمز PIN';

  @override
  String get pinCreatedTitlePrefix => 'تم إنشاء ';

  @override
  String get pinCreatedTitleEmphasis => 'رمز PIN';

  @override
  String get pinCreatedSubtitle => 'تم تعيين رمز PIN المكون من 4 أرقام بنجاح.';

  @override
  String get validationCurrentPinIncorrect => 'رمز PIN الحالي غير صحيح.';

  @override
  String get welcomeBackPrefix => 'مرحباً بعودتك، ';

  @override
  String get enterPinToContinue => 'أدخل رمز PIN للمتابعة.';

  @override
  String get forgotPin => 'نسيت رمز PIN؟';

  @override
  String notUserSignInAgain(String name) {
    return 'لست $name؟ سجّل الدخول مجدداً';
  }

  @override
  String get validationIncorrectPin =>
      'رمز PIN غير صحيح. يرجى المحاولة مرة أخرى.';

  @override
  String get toastErrorTitle => 'فشل الإجراء';

  @override
  String get toastSuccessTitle => 'تم الإجراء بنجاح';

  @override
  String get toastInfoTitle => 'معلومة';

  @override
  String get toastValidationTitle => 'معلومات مطلوبة';

  @override
  String get toastNoInternetTitle => 'لا يوجد اتصال';

  @override
  String get toastIncorrectPinTitle => 'رمز PIN غير صحيح';

  @override
  String get toastFileTooLargeTitle => 'الملف كبير جداً';

  @override
  String get toastCopiedTitle => 'تم النسخ';

  @override
  String get toastDownloadingTitle => 'جاري التنزيل';

  @override
  String get biometricAuthReason =>
      'قم بالمصادقة لفتح التطبيق باستخدام بصمة الوجه أو الإصبع';

  @override
  String get biometricEnableReason =>
      'قم بالمصادقة لتفعيل تسجيل الدخول ببصمة الوجه أو الإصبع';

  @override
  String get biometricVerificationFailed =>
      'تم إلغاء المصادقة البيومترية أو فشلت.';

  @override
  String get setPinRequiredTitle => 'تعيين رمز التطبيق أولاً';

  @override
  String get setPinRequiredMessage =>
      'يرجى تعيين رمز تطبيق مكون من 4 أرقام أولاً قبل تفعيل بصمة الوجه أو الإصبع.';

  @override
  String get setPinAction => 'تعيين الرمز';
}
