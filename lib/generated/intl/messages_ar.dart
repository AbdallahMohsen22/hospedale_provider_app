// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ar';

  static String m0(errCode, err) => "خطأ: ${errCode}, ${err}";

  static String m1(errCode) => "خطأ ${errCode}";

  static String m2(location) => "${location} بعيد عن موقعك";

  static String m3(error) => "تعذر تحديد الموقع: ${error}";

  static String m4(value) => "الترميز: ${value}";

  static String m5(phoneNumber) =>
      "أدخل الأرقام الأربعة التي تم إرسالها إلى رقم هاتفك <a>${phoneNumber}</a>";

  static String m6(size) => "الحجم: ${size}";

  static String m7(errCode) => "خطأ: ${errCode}";

  static String m8(userName) => "مرحبًا\n<a>${userName}</a>";

  static String m9(position) => "الترتيب #${position} في المسار";

  static String m10(time) => "ستتمكن من الانضمام في ${time}";

  static String m11(date) => "عضو منذ ${date}";

  static String m12(name, mins) => "الممرضة ${name} على بعد ${mins} دقائق";

  static String m13(name) => "تم تسجيل الدخول باسم ${name}";

  static String m14(phoneNumber) =>
      "تم ارسال رمز OTP الى <a>${phoneNumber}</a>";

  static String m15(dateTime) => "تم الحجز في ${dateTime}";

  static String m16(id) => "#BK-${id}";

  static String m17(price) => "${price} <a>/شهر</a>";

  static String m18(ratingCount) => "${ratingCount} تقييم";

  static String m19(count) => "${count} تقييم";

  static String m20(name) =>
      "هل أنت متأكد أنك تريد إزالة ${name} من قائمة عائلتك؟";

  static String m21(count) => "(${count} مراجعات)";

  static String m22(productId) =>
      "اطلع على هذا الإعلان https://akark.coddiv.com/product/${productId}";

  static String m23(date) => "تم التوقيع في ${date}";

  static String m24(count) => "${count} فترات";

  static String m25(count) =>
      "${Intl.plural(count, zero: 'الآن', one: 'منذ ثانية واحدة', two: 'منذ ثانيتين', other: 'منذ ${count} ثوانٍ')}";

  static String m26(count) =>
      "${Intl.plural(count, one: 'منذ يوم واحد', two: 'منذ يومين', other: 'منذ ${count} أيام')}";

  static String m27(count) =>
      "${Intl.plural(count, one: 'منذ ساعة واحدة', two: 'منذ ساعتين', other: 'منذ ${count} ساعات')}";

  static String m28(count) =>
      "${Intl.plural(count, one: 'منذ دقيقة واحدة', two: 'منذ دقيقتين', other: 'منذ ${count} دقائق')}";

  static String m29(date) => "تم الرفع في ${date}";

  static String m30(description, price, id) =>
      "مرحبًا، أنا مهتم بالعقار *${description}* المعروض بسعر *${price} دينار عراقي*. هل يمكنك تقديم المزيد من التفاصيل؟\nhttps://akark.coddiv.com/product/${id}";

  static String m31(years) => "${years} سنوات في الممارسة السريرية";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "A_fee_of_SAR_will_be_deducted_from_your_card":
        MessageLookupByLibrary.simpleMessage(
          "سيتم خصم مبلغ 3.67 ريال سعودي للتحقق من بطاقتك. سيتم استرداد المبلغ على الفور",
        ),
    "ErrorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
      "بيانات غير صالحة، يرجى المحاولة مرة أخرى.",
    ),
    "ErrorHandler_badRequestError": MessageLookupByLibrary.simpleMessage(
      "طلب خاطئ. حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
      "خطأ في التخزين المؤقت، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_conflictError": MessageLookupByLibrary.simpleMessage(
      "تم العثور على تعارض، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_connectionError": MessageLookupByLibrary.simpleMessage(
      "فشل الاتصال بالخادم.",
    ),
    "ErrorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الاتصال بالخادم.",
    ),
    "ErrorHandler_connectionToServerFailed":
        MessageLookupByLibrary.simpleMessage(
          "فشل الاتصال بالخادم بسبب مشاكل في الشبكة.",
        ),
    "ErrorHandler_defaultError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_forbiddenError": MessageLookupByLibrary.simpleMessage(
      "طلب ممنوع. حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_internalServerError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_methodNotAllowedError": MessageLookupByLibrary.simpleMessage(
      "غير مدعوم، يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
      "هذا الرابط لم يعد متاحًا.",
    ),
    "ErrorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
      "اختر خيارًا للاستمرار.",
    ),
    "ErrorHandler_noContent": MessageLookupByLibrary.simpleMessage(
      "نجاح ولكن لا يوجد محتوى.",
    ),
    "ErrorHandler_noInternetError": MessageLookupByLibrary.simpleMessage(
      "يرجى التحقق من اتصال الإنترنت لديك.",
    ),
    "ErrorHandler_notFoundError": MessageLookupByLibrary.simpleMessage(
      "الرابط غير موجود، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_paymentRequired": MessageLookupByLibrary.simpleMessage(
      "الدفع مطلوب.",
    ),
    "ErrorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
      "إعادة توجيه دائمة، لن يتغير الأسلوب والجسم.",
    ),
    "ErrorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الاستقبال في الاتصال بالخادم.",
    ),
    "ErrorHandler_requestError": MessageLookupByLibrary.simpleMessage(
      "تم إلغاء الطلب إلى الخادم.",
    ),
    "ErrorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الإرسال في الاتصال بالخادم.",
    ),
    "ErrorHandler_serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "الخادم تحت الصيانة.",
    ),
    "ErrorHandler_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما",
    ),
    "ErrorHandler_success": MessageLookupByLibrary.simpleMessage("نجاح"),
    "ErrorHandler_timeoutError": MessageLookupByLibrary.simpleMessage(
      "انتهت المهلة، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "عدد كبير جدًا من الطلبات. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_unauthorizedError": MessageLookupByLibrary.simpleMessage(
      "المستخدم غير مصرح له، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_unavailableForLegalReasons":
        MessageLookupByLibrary.simpleMessage(
          "تم حظر الوصول إلى هذا المورد لأسباب قانونية.",
        ),
    "ErrorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_unknownErrorOccurred": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ غير معروف.",
    ),
    "ErrorHandler_unprocessableContentError":
        MessageLookupByLibrary.simpleMessage(
          "بيانات غير قابلة للمعالجة، تحقق منها وحاول مرة أخرى.",
        ),
    "ErrorWidgets_errorCode": MessageLookupByLibrary.simpleMessage("رمز الخطأ"),
    "ErrorWidgets_errorContext": MessageLookupByLibrary.simpleMessage(
      "سياق الخطأ",
    ),
    "ErrorWidgets_errorOccurred": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ!",
    ),
    "ErrorWidgets_errorSummary": MessageLookupByLibrary.simpleMessage(
      "ملخص الخطأ",
    ),
    "ErrorWidgets_exception": MessageLookupByLibrary.simpleMessage("استثناء"),
    "GeneralMessages_error": m0,
    "GeneralMessages_noImageAvailable": MessageLookupByLibrary.simpleMessage(
      "لا توجد صورة متاحة",
    ),
    "GeneralMessages_stateError": m1,
    "New": MessageLookupByLibrary.simpleMessage("جديد"),
    "NoInternetWidget_checkInternetConnection":
        MessageLookupByLibrary.simpleMessage(
          "هناك خطأ في الاتصال، يرجى المحاولة مرة أخرى بعد قليل",
        ),
    "NoInternetWidget_noInternetConnection":
        MessageLookupByLibrary.simpleMessage("لا يوجد اتصال بالإنترنت"),
    "aboutUs": MessageLookupByLibrary.simpleMessage("من نحن"),
    "about_app": MessageLookupByLibrary.simpleMessage("عن التطبيق"),
    "about_app_description": MessageLookupByLibrary.simpleMessage(
      "\"تاسكورا بروفايدر\" هو تطبيق شامل يربطك بمجموعة واسعة من مزودي الخدمات المنزلية والفنية بكل سهولة واحترافية. سواء كنت بحاجة إلى سباك، فني أجهزة منزلية، مختص في الإلكترونيات، أو أي خدمة أخرى، يوفر لك التطبيق تجربة مرنة وآمنة لحجز الخدمة المناسبة في الوقت الذي تختاره. يهدف \"رغوة بروفايدر\" إلى تسهيل حياتك اليومية من خلال واجهة استخدام بسيطة، وتقييمات شفافة لمزودي الخدمة، وتحديثات لحظية لحالة الطلب.",
    ),
    "about_label": MessageLookupByLibrary.simpleMessage("حول"),
    "accept_assignment": MessageLookupByLibrary.simpleMessage("قبول التعيين"),
    "accept_assignment_button": MessageLookupByLibrary.simpleMessage(
      "قبول التكليف",
    ),
    "accept_continue": MessageLookupByLibrary.simpleMessage("قبول واستمرار"),
    "accept_label": MessageLookupByLibrary.simpleMessage("قبول"),
    "accept_visit": MessageLookupByLibrary.simpleMessage("قبول الزيارة"),
    "acceptance_rate": MessageLookupByLibrary.simpleMessage("معدل القبول"),
    "accepted_caps": MessageLookupByLibrary.simpleMessage("مقبول"),
    "accepting_new_patients": MessageLookupByLibrary.simpleMessage(
      "قبول مرضى جدد",
    ),
    "account": MessageLookupByLibrary.simpleMessage("الحساب"),
    "account_records": MessageLookupByLibrary.simpleMessage("الحساب والسجلات"),
    "account_settings": MessageLookupByLibrary.simpleMessage("إعدادات الحساب"),
    "active_assignment_caps": MessageLookupByLibrary.simpleMessage(
      "التعيين الحالي",
    ),
    "active_badge": MessageLookupByLibrary.simpleMessage("نشط"),
    "active_bookings": MessageLookupByLibrary.simpleMessage("حجوزات نشطة"),
    "active_care_plan": MessageLookupByLibrary.simpleMessage(
      "خطة الرعاية الفعالة",
    ),
    "active_case_caps": MessageLookupByLibrary.simpleMessage("الحالة النشطة"),
    "active_documents": MessageLookupByLibrary.simpleMessage(
      "المستندات الفعالة",
    ),
    "active_label": MessageLookupByLibrary.simpleMessage("نشط"),
    "active_patient_workspace_label": MessageLookupByLibrary.simpleMessage(
      "مساحة عمل المريض النشط",
    ),
    "active_patients_label": MessageLookupByLibrary.simpleMessage(
      "المرضى النشطون",
    ),
    "active_status_label": MessageLookupByLibrary.simpleMessage(
      "الحالة النشطة",
    ),
    "active_visit_none": MessageLookupByLibrary.simpleMessage("لا يوجد"),
    "active_visit_yes": MessageLookupByLibrary.simpleMessage("قيد التنفيذ"),
    "ad": MessageLookupByLibrary.simpleMessage("اعلان"),
    "adDescription": MessageLookupByLibrary.simpleMessage("وصف الاعلان"),
    "adTitle": MessageLookupByLibrary.simpleMessage("عنوان الاعلان"),
    "addAnAd": MessageLookupByLibrary.simpleMessage("أضافة اعلان"),
    "addImages": MessageLookupByLibrary.simpleMessage("اضافة صور"),
    "addMore": MessageLookupByLibrary.simpleMessage("إضافة المزيد"),
    "addPhotosOfYourProperty": MessageLookupByLibrary.simpleMessage(
      "أضف <a>صورًا</a> لعقارك",
    ),
    "addYourReview": MessageLookupByLibrary.simpleMessage("أضف تقييمك"),
    "add_allergy_button": MessageLookupByLibrary.simpleMessage("إضافة حساسية"),
    "add_another_member": MessageLookupByLibrary.simpleMessage("إضافة فرد آخر"),
    "add_break": MessageLookupByLibrary.simpleMessage("إضافة استراحة"),
    "add_chat_subtitle": MessageLookupByLibrary.simpleMessage(
      "ابدأ محادثة مع طبيبك أو الدعم",
    ),
    "add_chat_title": MessageLookupByLibrary.simpleMessage("محادثة جديدة"),
    "add_coupon_code": MessageLookupByLibrary.simpleMessage("اضف رمز القسيمه"),
    "add_family_desc": MessageLookupByLibrary.simpleMessage(
      "أضف أفراد العائلة لإدارة صحتهم",
    ),
    "add_first_member": MessageLookupByLibrary.simpleMessage("إضافة أول فرد"),
    "add_label": MessageLookupByLibrary.simpleMessage("إضافة"),
    "add_locations_desc": MessageLookupByLibrary.simpleMessage(
      "أضف مواقع مثل المنزل أو العمل لحجز الخدمات بسرعة.",
    ),
    "add_member": MessageLookupByLibrary.simpleMessage("إضافة فرد"),
    "add_new_address": MessageLookupByLibrary.simpleMessage("إضافة عنوان جديد"),
    "add_new_allergy_title": MessageLookupByLibrary.simpleMessage(
      "إضافة حساسية جديدة",
    ),
    "add_new_card": MessageLookupByLibrary.simpleMessage("إضافة بطاقة جديدة"),
    "add_new_goal": MessageLookupByLibrary.simpleMessage("+ إضافة هدف جديد"),
    "add_new_label": MessageLookupByLibrary.simpleMessage("+ إضافة جديد"),
    "add_new_location": MessageLookupByLibrary.simpleMessage("إضافة موقع جديد"),
    "add_new_slot": MessageLookupByLibrary.simpleMessage("إضافة فترة جديدة"),
    "add_note": MessageLookupByLibrary.simpleMessage("إضافة ملاحظة"),
    "add_other": MessageLookupByLibrary.simpleMessage("إضافة أخرى"),
    "add_other_condition": MessageLookupByLibrary.simpleMessage(
      "إضافة حالة أخرى",
    ),
    "add_other_condition_title": MessageLookupByLibrary.simpleMessage(
      "إضافة حالة أخرى",
    ),
    "add_other_label": MessageLookupByLibrary.simpleMessage("إضافة أخرى"),
    "add_saved_location_title": MessageLookupByLibrary.simpleMessage(
      "إضافة موقع محفوظ",
    ),
    "add_specialization_hint": MessageLookupByLibrary.simpleMessage(
      "مثال: طب الأطفال",
    ),
    "additional_clinical_notes": MessageLookupByLibrary.simpleMessage(
      "ملاحظات سريرية إضافية حول التفاعل أو خصوصيات الإعطاء...",
    ),
    "additional_notes_hint": MessageLookupByLibrary.simpleMessage(
      "أدخل أي ملاحظات إضافية...",
    ),
    "address": MessageLookupByLibrary.simpleMessage("العنوان"),
    "addressDetails": MessageLookupByLibrary.simpleMessage("تفاصيل العنوان"),
    "address_details": MessageLookupByLibrary.simpleMessage("تفاصيل العنوان"),
    "address_hint": MessageLookupByLibrary.simpleMessage(
      "العنوان (الشارع، المدينة)",
    ),
    "address_label": MessageLookupByLibrary.simpleMessage("العنوان"),
    "address_required": MessageLookupByLibrary.simpleMessage("العنوان مطلوب"),
    "address_verification_desc": MessageLookupByLibrary.simpleMessage(
      "يساعدنا التحقق من عناوينك في مطابقتك مع مقدمي الخدمات المحليين.",
    ),
    "adjust_goals": MessageLookupByLibrary.simpleMessage("تعديل الأهداف ›"),
    "administration_details": MessageLookupByLibrary.simpleMessage(
      "تفاصيل الإعطاء",
    ),
    "age_label": MessageLookupByLibrary.simpleMessage("العمر"),
    "agree_terms": MessageLookupByLibrary.simpleMessage(
      "اوافق على الشروط والأحكام",
    ),
    "ai_assistant_active": MessageLookupByLibrary.simpleMessage(
      "مساعد الذكاء الاصطناعي نشط",
    ),
    "ai_critical_flags": MessageLookupByLibrary.simpleMessage(
      "إشارات حرجة بالذكاء الاصطناعي",
    ),
    "ai_health_insight": MessageLookupByLibrary.simpleMessage(
      "رؤية صحية بالذكاء الاصطناعي",
    ),
    "ai_score_label": MessageLookupByLibrary.simpleMessage(
      "درجة الذكاء الاصطناعي",
    ),
    "airConditioning": MessageLookupByLibrary.simpleMessage("التكييف"),
    "alerts": MessageLookupByLibrary.simpleMessage("الاشعارات"),
    "all": MessageLookupByLibrary.simpleMessage("الكل"),
    "allergies_label": MessageLookupByLibrary.simpleMessage("الحساسية"),
    "allergy_warning_label": MessageLookupByLibrary.simpleMessage(
      "تحذير من الحساسية",
    ),
    "allow_data_exchange": MessageLookupByLibrary.simpleMessage(
      "السماح بتبادل البيانات مع الشركاء",
    ),
    "almostDoneContinueFillingOutTheInformation":
        MessageLookupByLibrary.simpleMessage(
          "اقتربنا من الانتهاء. تابع ملء المعلومات",
        ),
    "alreadyHaveAccount": MessageLookupByLibrary.simpleMessage(
      "لديك حساب بالفعل؟ ",
    ),
    "alreadyHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "لدي حساب بالفعل,",
    ),
    "already_have_account": MessageLookupByLibrary.simpleMessage(
      "لديك حساب بالفعل؟ ",
    ),
    "amount_label": MessageLookupByLibrary.simpleMessage("المبلغ"),
    "amount_reserved": MessageLookupByLibrary.simpleMessage(
      "حجز المبلغ عبر Xescrow",
    ),
    "and": MessageLookupByLibrary.simpleMessage(" و "),
    "apartment_label": MessageLookupByLibrary.simpleMessage("شقة"),
    "apartment_number": MessageLookupByLibrary.simpleMessage("رقم الشقة"),
    "apartment_number_hint": MessageLookupByLibrary.simpleMessage("رقم الشقة"),
    "app_brand_name": MessageLookupByLibrary.simpleMessage("هوسبيدال - الممرض"),
    "app_version": MessageLookupByLibrary.simpleMessage("إصدار التطبيق"),
    "appointments_history": MessageLookupByLibrary.simpleMessage(
      "سجل المواعيد",
    ),
    "approved": MessageLookupByLibrary.simpleMessage("مقبول"),
    "areYouSureYouWantToCloseTheApp": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد أنك تريد إغلاق التطبيق؟",
    ),
    "areYouSureYouWantToDeleteYourAccount":
        MessageLookupByLibrary.simpleMessage(
          "هل أنت متأكد أنك تريد حذف حسابك؟",
        ),
    "areYouWastingYourTimeLookingForSpareParts":
        MessageLookupByLibrary.simpleMessage(
          "وقتك ضاع وانت تدور علي قطع ؟ في كارك جمعنا لك\n الافضل والاقل سعراًً",
        ),
    "are_you_sure_exit": MessageLookupByLibrary.simpleMessage(
      "هل انت متأكد انك تريد الخروج؟",
    ),
    "arrived_at_location": MessageLookupByLibrary.simpleMessage(
      "وصلت إلى الموقع.",
    ),
    "arrived_label": MessageLookupByLibrary.simpleMessage("وصلت"),
    "arrived_step": MessageLookupByLibrary.simpleMessage("وصل"),
    "arthritis": MessageLookupByLibrary.simpleMessage("التهاب المفاصل"),
    "assessment_caps": MessageLookupByLibrary.simpleMessage("التقييم"),
    "assessment_diagnosis": MessageLookupByLibrary.simpleMessage(
      "التقييم / التشخيص",
    ),
    "assessment_diagnosis_hint": MessageLookupByLibrary.simpleMessage(
      "التقييم / التشخيص",
    ),
    "assign_substitute": MessageLookupByLibrary.simpleMessage("تعيين بديل"),
    "assigned_label": MessageLookupByLibrary.simpleMessage("تم التعيين"),
    "assigned_patients_label": MessageLookupByLibrary.simpleMessage(
      "المرضى المسندون",
    ),
    "assigned_provider": MessageLookupByLibrary.simpleMessage(
      "مقدم الخدمة المعين",
    ),
    "assigned_step": MessageLookupByLibrary.simpleMessage("مخصص"),
    "assist_desc": MessageLookupByLibrary.simpleMessage(
      "نحن هنا لمساعدتك في أي أسئلة أو استفسارات قد تكون لديك.",
    ),
    "asthma": MessageLookupByLibrary.simpleMessage("الربو"),
    "auction": MessageLookupByLibrary.simpleMessage("مزاد"),
    "auctions": MessageLookupByLibrary.simpleMessage("المزادات"),
    "authorization_medical_procedures": MessageLookupByLibrary.simpleMessage(
      "ترخيص الإجراءات الطبية",
    ),
    "availability_available": MessageLookupByLibrary.simpleMessage("متاح"),
    "availability_busy": MessageLookupByLibrary.simpleMessage("مشغول"),
    "availability_offline": MessageLookupByLibrary.simpleMessage("غير متصل"),
    "availability_status_label": MessageLookupByLibrary.simpleMessage("التوفر"),
    "availability_title": MessageLookupByLibrary.simpleMessage("التوفر"),
    "available": MessageLookupByLibrary.simpleMessage("متاح"),
    "available_assignments_caps": MessageLookupByLibrary.simpleMessage(
      "التعيينات المتاحة",
    ),
    "available_balance_caps": MessageLookupByLibrary.simpleMessage(
      "الرصيد المتاح",
    ),
    "available_caps": MessageLookupByLibrary.simpleMessage("متاح"),
    "available_for_payout_caps": MessageLookupByLibrary.simpleMessage(
      "المتاح للسحب",
    ),
    "available_label": MessageLookupByLibrary.simpleMessage("متاح"),
    "available_label_caps": MessageLookupByLibrary.simpleMessage("متاح"),
    "available_services": MessageLookupByLibrary.simpleMessage(
      "الخدمات المتاحة",
    ),
    "average_rating": MessageLookupByLibrary.simpleMessage("متوسط التقييم"),
    "awaiting_check_in": MessageLookupByLibrary.simpleMessage(
      "في انتظار تسجيل الوصول",
    ),
    "awaiting_signature": MessageLookupByLibrary.simpleMessage(
      "في انتظار التوقيع",
    ),
    "awaiting_start": MessageLookupByLibrary.simpleMessage("في انتظار البدء"),
    "awaiting_verification": MessageLookupByLibrary.simpleMessage(
      "بانتظار التحقق",
    ),
    "awayFromYourLocation": m2,
    "back": MessageLookupByLibrary.simpleMessage("عودة"),
    "back_label": MessageLookupByLibrary.simpleMessage("رجوع"),
    "back_to_dashboard": MessageLookupByLibrary.simpleMessage(
      "العودة إلى لوحة التحكم",
    ),
    "back_to_dashboard_button": MessageLookupByLibrary.simpleMessage(
      "العودة إلى لوحة التحكم",
    ),
    "back_to_login_button": MessageLookupByLibrary.simpleMessage(
      "العودة لتسجيل الدخول",
    ),
    "back_to_sign_in": MessageLookupByLibrary.simpleMessage(
      "العودة لتسجيل الدخول",
    ),
    "bad": MessageLookupByLibrary.simpleMessage("سيئ"),
    "balcony": MessageLookupByLibrary.simpleMessage("شرفة"),
    "balconyTerrace": MessageLookupByLibrary.simpleMessage("شرفة / تراس"),
    "bank_card_number": MessageLookupByLibrary.simpleMessage(
      "رقم البطاقة البنكية",
    ),
    "bank_details": MessageLookupByLibrary.simpleMessage("البيانات البنكية"),
    "batch_number_caps": MessageLookupByLibrary.simpleMessage("رقم الدفعة"),
    "bathroom": MessageLookupByLibrary.simpleMessage("حمام"),
    "bbqArea": MessageLookupByLibrary.simpleMessage("منطقة شواء"),
    "beTheFirstToReviewThisProperty": MessageLookupByLibrary.simpleMessage(
      "كن أول من يراجع هذا العقار",
    ),
    "bedroom": MessageLookupByLibrary.simpleMessage("غرفة نوم"),
    "bestConstructionCompanies": MessageLookupByLibrary.simpleMessage(
      "أفضل شركات البناء",
    ),
    "bikeStorage": MessageLookupByLibrary.simpleMessage("موقف دراجات"),
    "bio_about": MessageLookupByLibrary.simpleMessage("نبذة / حول"),
    "bio_hint": MessageLookupByLibrary.simpleMessage("اكتب شيئًا عن نفسك..."),
    "bio_label": MessageLookupByLibrary.simpleMessage("نبذة شخصية"),
    "biometric_vitals": MessageLookupByLibrary.simpleMessage(
      "العلامات الحيوية",
    ),
    "blog": MessageLookupByLibrary.simpleMessage("المدونة"),
    "blood_glucose": MessageLookupByLibrary.simpleMessage("سكر الدم"),
    "blood_group": MessageLookupByLibrary.simpleMessage("فصيلة الدم"),
    "blood_group_label": MessageLookupByLibrary.simpleMessage("فصيلة الدم"),
    "blood_pressure": MessageLookupByLibrary.simpleMessage("ضغط الدم"),
    "blood_pressure_label": MessageLookupByLibrary.simpleMessage("ضغط الدم"),
    "blood_type_label": MessageLookupByLibrary.simpleMessage("فصيلة الدم"),
    "book_now": MessageLookupByLibrary.simpleMessage("احجز الآن"),
    "book_visit": MessageLookupByLibrary.simpleMessage("حجز زيارة"),
    "booked_on": MessageLookupByLibrary.simpleMessage("تم الحجز بتاريخ"),
    "booking_fee_label": MessageLookupByLibrary.simpleMessage("رسوم الحجز"),
    "booking_successful": MessageLookupByLibrary.simpleMessage(
      "تم الحجز بنجاح!",
    ),
    "booking_total": MessageLookupByLibrary.simpleMessage("إجمالي الحجز"),
    "booking_total_label": MessageLookupByLibrary.simpleMessage("إجمالي الحجز"),
    "bookings": MessageLookupByLibrary.simpleMessage("الحجوزات"),
    "bookmarks": MessageLookupByLibrary.simpleMessage("المفضلة"),
    "bp_diastolic_hint": MessageLookupByLibrary.simpleMessage("مثال: 80"),
    "bp_systolic_hint": MessageLookupByLibrary.simpleMessage("مثال: 120"),
    "bpm_unit": MessageLookupByLibrary.simpleMessage("نبضة/د"),
    "brief": MessageLookupByLibrary.simpleMessage("ملخص"),
    "buildingNumber": MessageLookupByLibrary.simpleMessage("رقم المبنى"),
    "busy": MessageLookupByLibrary.simpleMessage("مشغول"),
    "buy": MessageLookupByLibrary.simpleMessage("بيع"),
    "buyer_information": MessageLookupByLibrary.simpleMessage(
      "معلومات المشتري",
    ),
    "by_label": MessageLookupByLibrary.simpleMessage("بواسطة"),
    "cableTV": MessageLookupByLibrary.simpleMessage("التلفزيون الكابلي"),
    "cafeteria": MessageLookupByLibrary.simpleMessage("كافتيريا"),
    "call": MessageLookupByLibrary.simpleMessage("اتصل"),
    "callNow": MessageLookupByLibrary.simpleMessage("اتصل الآن"),
    "callNowOnWhatsapp": MessageLookupByLibrary.simpleMessage(
      "اتصل الآن على واتساب",
    ),
    "call_action": MessageLookupByLibrary.simpleMessage("اتصال"),
    "call_ended": MessageLookupByLibrary.simpleMessage("انتهت المكالمة"),
    "call_label": MessageLookupByLibrary.simpleMessage("اتصال"),
    "call_patient": MessageLookupByLibrary.simpleMessage("اتصال بالمريض"),
    "call_patient_button": MessageLookupByLibrary.simpleMessage(
      "الاتصال بالمريض",
    ),
    "call_setup_failed": MessageLookupByLibrary.simpleMessage(
      "تعذر بدء المكالمة. يرجى المحاولة مرة أخرى.",
    ),
    "camera_permission_required": MessageLookupByLibrary.simpleMessage(
      "إذن الكاميرا مطلوب لمكالمة الفيديو هذه.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("الغاء"),
    "cancel_booking": MessageLookupByLibrary.simpleMessage("إلغاء الحجز"),
    "cancel_button": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "cannot_proceed": MessageLookupByLibrary.simpleMessage("لا يمكن المتابعة"),
    "cannot_proceed_button": MessageLookupByLibrary.simpleMessage(
      "لا يمكن المتابعة",
    ),
    "cannot_proceed_label": MessageLookupByLibrary.simpleMessage(
      "تعذر المتابعة",
    ),
    "carChargingStations": MessageLookupByLibrary.simpleMessage(
      "محطات شحن السيارات الكهربائية",
    ),
    "card_method": MessageLookupByLibrary.simpleMessage("بطاقة"),
    "card_method_desc": MessageLookupByLibrary.simpleMessage(
      "ادفع بأمان باستخدام بطاقتك الائتمانية",
    ),
    "card_number": MessageLookupByLibrary.simpleMessage("رقم البطاقة البنكيه"),
    "care_package_label": MessageLookupByLibrary.simpleMessage("باقة الرعاية"),
    "care_plan_label": MessageLookupByLibrary.simpleMessage("خطة الرعاية"),
    "case_id_label": MessageLookupByLibrary.simpleMessage("رقم الحالة"),
    "case_prefix": MessageLookupByLibrary.simpleMessage("الحالة"),
    "cash_label": MessageLookupByLibrary.simpleMessage("نقداً"),
    "cash_method": MessageLookupByLibrary.simpleMessage("كاش"),
    "cash_method_desc": MessageLookupByLibrary.simpleMessage(
      "ادفع كاش للطبيب عند الوصول",
    ),
    "cash_subtitle": MessageLookupByLibrary.simpleMessage(
      "الدفع عند الزيارة المنزلية",
    ),
    "categories": MessageLookupByLibrary.simpleMessage("الفئات"),
    "category": MessageLookupByLibrary.simpleMessage("التصنيف"),
    "category_required": MessageLookupByLibrary.simpleMessage("الفئة مطلوبة"),
    "certify_documentation_accurate": MessageLookupByLibrary.simpleMessage(
      "أشهد بأن المعلومات السريرية المذكورة أعلاه دقيقة على حد علمي وتتبع بروتوكول رعاية المريض المعتمد.",
    ),
    "changePassRequestSuccess": MessageLookupByLibrary.simpleMessage(
      "تم إرسال طلب تغيير كلمة المرور إلى المسؤولين، وسيتواصلون معك قريبًا",
    ),
    "changePassword": MessageLookupByLibrary.simpleMessage(
      "تعيين كلمة مرور جديدة",
    ),
    "changeStatus": MessageLookupByLibrary.simpleMessage("تغيير الحالة"),
    "change_language": MessageLookupByLibrary.simpleMessage("تغيير اللغة"),
    "change_photo": MessageLookupByLibrary.simpleMessage("تغيير الصورة"),
    "changedMyMind": MessageLookupByLibrary.simpleMessage("غيرت رأيي"),
    "chart_label": MessageLookupByLibrary.simpleMessage("الملف الطبي"),
    "chat": MessageLookupByLibrary.simpleMessage("المحادثة"),
    "chat_with_doctor": MessageLookupByLibrary.simpleMessage("طبيبي"),
    "chat_with_support": MessageLookupByLibrary.simpleMessage("الدعم"),
    "chats": MessageLookupByLibrary.simpleMessage("المحادثات"),
    "checkOutThisAd": MessageLookupByLibrary.simpleMessage(
      "اطلع على هذا الإعلان",
    ),
    "checkPrivacy": MessageLookupByLibrary.simpleMessage(
      "من خلال إنشاء حساب، فإنك توافق على جميع شروطنا وأحكامنا",
    ),
    "checklist_at_least_8": MessageLookupByLibrary.simpleMessage(
      "8 أحرف على الأقل",
    ),
    "checklist_one_number": MessageLookupByLibrary.simpleMessage(
      "تضمين رقم واحد على الأقل",
    ),
    "checklist_special_char": MessageLookupByLibrary.simpleMessage(
      "تضمين حرف خاص واحد على الأقل (@#!)",
    ),
    "checkout_title": MessageLookupByLibrary.simpleMessage("الدفع والتأكيد"),
    "chief_complaint": MessageLookupByLibrary.simpleMessage("الشكوى الرئيسية"),
    "chief_complaint_hint": MessageLookupByLibrary.simpleMessage(
      "الشكوى الرئيسية",
    ),
    "choose_doctor_hint": MessageLookupByLibrary.simpleMessage(
      "اختر طبيبًا...",
    ),
    "choose_from_gallery": MessageLookupByLibrary.simpleMessage(
      "اختيار من المعرض",
    ),
    "choose_from_list": MessageLookupByLibrary.simpleMessage("اختر من القائمة"),
    "choose_payment_header": MessageLookupByLibrary.simpleMessage(
      "اختر طريقة الدفع",
    ),
    "choose_payment_subtitle": MessageLookupByLibrary.simpleMessage(
      "اختر كيف ترغب في دفع تكاليف زيارتك المنزلية.",
    ),
    "chronic_conditions": MessageLookupByLibrary.simpleMessage(
      "الأمراض المزمنة",
    ),
    "chronic_conditions_label": MessageLookupByLibrary.simpleMessage(
      "الأمراض المزمنة",
    ),
    "chronological_journey": MessageLookupByLibrary.simpleMessage(
      "رحلة زمنية للمريض والتاريخ الطبي.",
    ),
    "city": MessageLookupByLibrary.simpleMessage("المدينة"),
    "city_hint": MessageLookupByLibrary.simpleMessage("المدينة"),
    "class_private": MessageLookupByLibrary.simpleMessage("خاص"),
    "class_public": MessageLookupByLibrary.simpleMessage("عام"),
    "classification": MessageLookupByLibrary.simpleMessage("التصنيف"),
    "clear": MessageLookupByLibrary.simpleMessage("مسح"),
    "clear_pad": MessageLookupByLibrary.simpleMessage("مسح اللوحة"),
    "clinical_assessment_caps": MessageLookupByLibrary.simpleMessage(
      "التقييم السريري",
    ),
    "clinical_findings": MessageLookupByLibrary.simpleMessage("النتائج"),
    "clinical_findings_hint": MessageLookupByLibrary.simpleMessage(
      "النتائج السريرية",
    ),
    "clinical_forms": MessageLookupByLibrary.simpleMessage("النماذج السريرية"),
    "clinical_insights_history": MessageLookupByLibrary.simpleMessage(
      "رؤى وسجل سريري",
    ),
    "clinical_not_available_yet": MessageLookupByLibrary.simpleMessage(
      "لا توجد سجلات متاحة بعد - هذه الميزة قادمة قريبًا.",
    ),
    "clinical_notes": MessageLookupByLibrary.simpleMessage("ملاحظات سريرية"),
    "clinical_notes_label": MessageLookupByLibrary.simpleMessage("الملاحظات"),
    "clinical_portal_active": MessageLookupByLibrary.simpleMessage(
      "البوابة السريرية نشطة",
    ),
    "clinical_portal_desc": MessageLookupByLibrary.simpleMessage(
      "الوصول إلى سجلاتك الطبية الرسمية، والملاحظات السريرية، والوصفات الطبية النشطة الموقعة من طبيبك.",
    ),
    "clinical_report": MessageLookupByLibrary.simpleMessage("التقرير"),
    "clinical_search_hint": MessageLookupByLibrary.simpleMessage(
      "ابحث باسم السجل أو المريض أو السياسة...",
    ),
    "clinical_timeline_label": MessageLookupByLibrary.simpleMessage(
      "السجل الزمني السريري",
    ),
    "clinically_signed": MessageLookupByLibrary.simpleMessage("موقع سريريًا"),
    "clock_in_label": MessageLookupByLibrary.simpleMessage("بدء الوردية"),
    "clock_out_label": MessageLookupByLibrary.simpleMessage("إنهاء الوردية"),
    "clocked_in_label": MessageLookupByLibrary.simpleMessage("الوردية نشطة"),
    "clocked_out_label": MessageLookupByLibrary.simpleMessage("الوردية منتهية"),
    "clubhouse": MessageLookupByLibrary.simpleMessage("نادي اجتماعي"),
    "codeResend": MessageLookupByLibrary.simpleMessage(
      "تم ارسال الكود مرة اخرى",
    ),
    "codeResendError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ اثناء اعادة ارسال الكود",
    ),
    "code_hint": MessageLookupByLibrary.simpleMessage("الكود"),
    "come_back": MessageLookupByLibrary.simpleMessage("عودة"),
    "comment": MessageLookupByLibrary.simpleMessage("تعليق"),
    "comments_optional": MessageLookupByLibrary.simpleMessage(
      "تعليقات (اختياري)",
    ),
    "common_cancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "common_confirm": MessageLookupByLibrary.simpleMessage("تأكيد"),
    "common_error": MessageLookupByLibrary.simpleMessage("خطأ"),
    "common_next": MessageLookupByLibrary.simpleMessage("التالى"),
    "common_no": MessageLookupByLibrary.simpleMessage("لا"),
    "common_ok": MessageLookupByLibrary.simpleMessage("حسنًا"),
    "common_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما. يرجى إعادة تشغيل التطبيق.",
    ),
    "common_success": MessageLookupByLibrary.simpleMessage("نجاح"),
    "common_yes": MessageLookupByLibrary.simpleMessage("نعم"),
    "communityGarden": MessageLookupByLibrary.simpleMessage("حديقة مجتمعية"),
    "compareBetweenItems": MessageLookupByLibrary.simpleMessage(
      "مقارنة بين المنتجات",
    ),
    "complete_assessment": MessageLookupByLibrary.simpleMessage(
      "إكمال التقييم",
    ),
    "complete_booking": MessageLookupByLibrary.simpleMessage(
      "اتمام عمليه الحجز",
    ),
    "complete_previous_step_first": MessageLookupByLibrary.simpleMessage(
      "يرجى إكمال الخطوة السابقة أولاً.",
    ),
    "complete_request": MessageLookupByLibrary.simpleMessage("أكمل طلبك"),
    "complete_visit_btn": MessageLookupByLibrary.simpleMessage("إنهاء الزيارة"),
    "complete_visit_label": MessageLookupByLibrary.simpleMessage(
      "إنهاء الزيارة",
    ),
    "completed_label": MessageLookupByLibrary.simpleMessage("مكتمل"),
    "completed_tab": MessageLookupByLibrary.simpleMessage("مكتملة"),
    "completed_visits_label": MessageLookupByLibrary.simpleMessage(
      "الزيارات المكتملة",
    ),
    "completion_rate": MessageLookupByLibrary.simpleMessage("معدل الإنجاز"),
    "compliance_version": MessageLookupByLibrary.simpleMessage(
      "إصدار الامتثال 4.2.0 • آخر تحديث: 24 أكتوبر 2023",
    ),
    "conciergeService": MessageLookupByLibrary.simpleMessage("خدمة كونسيرج"),
    "conferenceRooms": MessageLookupByLibrary.simpleMessage("غرف اجتماعات"),
    "confirm": MessageLookupByLibrary.simpleMessage("تأكيد"),
    "confirmPassword": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور",
    ),
    "confirm_address_header": MessageLookupByLibrary.simpleMessage(
      "تأكيد العنوان",
    ),
    "confirm_administration": MessageLookupByLibrary.simpleMessage(
      "تأكيد الإعطاء",
    ),
    "confirm_complete_treatment_desc": MessageLookupByLibrary.simpleMessage(
      "سيؤدي هذا إلى وضع علامة على العلاج كمكتمل لهذه الزيارة.",
    ),
    "confirm_continue": MessageLookupByLibrary.simpleMessage("تأكيد ومتابعة"),
    "confirm_location": MessageLookupByLibrary.simpleMessage("تأكيد الموقع"),
    "confirm_mark_arrived_desc": MessageLookupByLibrary.simpleMessage(
      "سيؤدي هذا إلى تسجيلك كوصلت إلى موقع المريض.",
    ),
    "confirm_new_password_hint": MessageLookupByLibrary.simpleMessage(
      "كرر كلمة المرور الجديدة",
    ),
    "confirm_new_password_label": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور الجديدة",
    ),
    "confirm_order": MessageLookupByLibrary.simpleMessage("تاكيد الطلب"),
    "confirm_password": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور",
    ),
    "confirm_pay": MessageLookupByLibrary.simpleMessage("تأكيد ودفع"),
    "confirm_quick_booking": MessageLookupByLibrary.simpleMessage(
      "تأكيد الحجز السريع",
    ),
    "confirm_read": MessageLookupByLibrary.simpleMessage(
      "أؤكد أنني قرأت وأوافق على ",
    ),
    "confirm_request": MessageLookupByLibrary.simpleMessage("تأكيد الطلب"),
    "confirm_start_treatment_desc": MessageLookupByLibrary.simpleMessage(
      "سيؤدي هذا إلى بدء مؤقت العلاج لهذه الزيارة.",
    ),
    "connecting_call": MessageLookupByLibrary.simpleMessage("جارٍ الاتصال..."),
    "consent_confirmed": MessageLookupByLibrary.simpleMessage(
      "تم تأكيد الموافقة على العلاج وتوقيعها",
    ),
    "consent_confirmed_signed": MessageLookupByLibrary.simpleMessage(
      "تم تأكيد وتوقيع الموافقة على العلاج",
    ),
    "consent_required": MessageLookupByLibrary.simpleMessage(
      "يرجى تأكيد موافقة المريض قبل المتابعة",
    ),
    "consent_treatment_label": MessageLookupByLibrary.simpleMessage(
      "الموافقة على العلاج",
    ),
    "consents_and_legal": MessageLookupByLibrary.simpleMessage(
      "الموافقات والقانونية",
    ),
    "consents_legal_label": MessageLookupByLibrary.simpleMessage(
      "الموافقات والقانونية",
    ),
    "constructionCompanies": MessageLookupByLibrary.simpleMessage(
      "شركات البناء",
    ),
    "contactUs": MessageLookupByLibrary.simpleMessage("اتصل بنا"),
    "contact_medical": MessageLookupByLibrary.simpleMessage(
      "الاتصال والبيانات الطبية",
    ),
    "contact_provider": MessageLookupByLibrary.simpleMessage(
      "التواصل مع مقدم الرعاية",
    ),
    "contact_support": MessageLookupByLibrary.simpleMessage("تواصل مع الدعم"),
    "contact_us": MessageLookupByLibrary.simpleMessage("اتصل بنا"),
    "continueAsAGuest": MessageLookupByLibrary.simpleMessage("تابع كضيف"),
    "continueBtn": MessageLookupByLibrary.simpleMessage("متابعة"),
    "continue_apple": MessageLookupByLibrary.simpleMessage(
      "المتابعة باستخدام Apple",
    ),
    "continue_google": MessageLookupByLibrary.simpleMessage(
      "المتابعة باستخدام Google",
    ),
    "continue_to_assessment": MessageLookupByLibrary.simpleMessage(
      "المتابعة إلى التقييم",
    ),
    "continue_to_booking": MessageLookupByLibrary.simpleMessage(
      "المتابعة للحجز",
    ),
    "copy_monday_to_all": MessageLookupByLibrary.simpleMessage(
      "نسخ الاثنين للجميع",
    ),
    "could_not_launch_maps": MessageLookupByLibrary.simpleMessage(
      "تعذر فتح الخرائط",
    ),
    "coupon_code": MessageLookupByLibrary.simpleMessage("اضف رمز القسيمة"),
    "coverage_label": MessageLookupByLibrary.simpleMessage("التغطية"),
    "coverage_zones_label": MessageLookupByLibrary.simpleMessage(
      "مناطق التغطية",
    ),
    "createAccount": MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
    "createAd": MessageLookupByLibrary.simpleMessage("اضافة اعلان"),
    "createAdFormIndividuals": MessageLookupByLibrary.simpleMessage(
      "نموذج اضافة اعلان (افراد)",
    ),
    "createNewAccount": MessageLookupByLibrary.simpleMessage("انشاء حساب جديد"),
    "create_account": MessageLookupByLibrary.simpleMessage("إنشاء الحساب"),
    "create_new_password_desc": MessageLookupByLibrary.simpleMessage(
      "يجب أن تكون كلمة مرورك الجديدة فريدة ومختلفة عن كلمات المرور السابقة.",
    ),
    "create_new_password_title": MessageLookupByLibrary.simpleMessage(
      "إنشاء كلمة مرور جديدة",
    ),
    "created_at_label": MessageLookupByLibrary.simpleMessage("تم الحجز في"),
    "credentials_label": MessageLookupByLibrary.simpleMessage("الاعتمادات"),
    "credentials_subtitle": MessageLookupByLibrary.simpleMessage(
      "إدارة التراخيص الطبية والشهادات ومستندات الامتثال.",
    ),
    "credentials_title": MessageLookupByLibrary.simpleMessage(
      "المؤهلات المهنية",
    ),
    "critical_allergies_label": MessageLookupByLibrary.simpleMessage(
      "الحساسيات الحرجة",
    ),
    "critical_lab_result": MessageLookupByLibrary.simpleMessage(
      "نتيجة مخبرية حرجة",
    ),
    "critical_label": MessageLookupByLibrary.simpleMessage("حرجة"),
    "current_balance_label": MessageLookupByLibrary.simpleMessage(
      "الرصيد الحالي",
    ),
    "current_medications": MessageLookupByLibrary.simpleMessage(
      "الأدوية الحالية",
    ),
    "current_medications_label": MessageLookupByLibrary.simpleMessage(
      "الأدوية الحالية",
    ),
    "current_orders": MessageLookupByLibrary.simpleMessage("الطلبات الحاليه"),
    "current_status_label": MessageLookupByLibrary.simpleMessage(
      "الحالة الحالية",
    ),
    "custom_allergy_name": MessageLookupByLibrary.simpleMessage(
      "اسم الحساسية المخصصة",
    ),
    "cvv": MessageLookupByLibrary.simpleMessage("CVV رمز"),
    "cvv_code": MessageLookupByLibrary.simpleMessage("رمز CVV"),
    "dark_mode": MessageLookupByLibrary.simpleMessage("الوضع الداكن"),
    "data_collection_content": MessageLookupByLibrary.simpleMessage(
      "نحن نجمع المعلومات التي تقدمها لنا مباشرة عند إنشاء حساب، أو تحديث ملفك الشخصي، أو التواصل معنا. قد يشمل ذلك:\n\n• بيانات الهوية (الاسم، اسم المستخدم، أو معرف مماثل)\n• بيانات الاتصال (عنوان البريد الإلكتروني، عنوان الفواتير، رقم الهاتف)\n• البيانات التقنية (عنوان IP، بيانات تسجيل الدخول، نوع المتصفح وإصداره)",
    ),
    "data_collection_title": MessageLookupByLibrary.simpleMessage(
      "جمع البيانات",
    ),
    "data_completeness": MessageLookupByLibrary.simpleMessage(
      "اكتمال البيانات",
    ),
    "data_review": MessageLookupByLibrary.simpleMessage("مراجعة البيانات"),
    "data_security_content": MessageLookupByLibrary.simpleMessage(
      "لقد وضعنا تدابير أمنية مناسبة لمنع فقدان بياناتك الشخصية أو استخدامها أو الوصول إليها بطريقة غير مصرح بها عن طريق الخطأ. نحن نقصر الوصول إلى بياناتك الشخصية على الموظفين والوكلاء والمقاولين الذين لديهم حاجة عمل لمعرفتها.",
    ),
    "data_security_title": MessageLookupByLibrary.simpleMessage("أمن البيانات"),
    "dateOfBirth": MessageLookupByLibrary.simpleMessage("تاريخ الميلاد"),
    "date_label": MessageLookupByLibrary.simpleMessage("التاريخ"),
    "date_of_birth": MessageLookupByLibrary.simpleMessage("تاريخ الميلاد"),
    "day_of_week": MessageLookupByLibrary.simpleMessage("يوم الأسبوع"),
    "ddx_suggestions": MessageLookupByLibrary.simpleMessage(
      "اقتراحات التشخيص التفريقي",
    ),
    "decline_button": MessageLookupByLibrary.simpleMessage("رفض"),
    "decline_label": MessageLookupByLibrary.simpleMessage("رفض"),
    "delete": MessageLookupByLibrary.simpleMessage("حذف"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("حذف الحساب"),
    "deleteAd": MessageLookupByLibrary.simpleMessage("حذف الإعلان"),
    "delete_account": MessageLookupByLibrary.simpleMessage("حذف الحساب"),
    "delete_account_confirm": MessageLookupByLibrary.simpleMessage(
      "أوافق على حذف حسابي",
    ),
    "delete_account_desc": MessageLookupByLibrary.simpleMessage(
      "سيؤدي حذف حسابك إلى إزالة جميع بياناتك الشخصية والسجلات الطبية من نظامنا. هل أنت متأكد من رغبتك في حذف حسابك؟",
    ),
    "delete_allergy_confirm": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد أنك تريد إزالة هذه الحساسية من ملفك الشخصي؟",
    ),
    "delete_allergy_title": MessageLookupByLibrary.simpleMessage(
      "حذف الحساسية",
    ),
    "delete_vital_confirm": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد من حذف سجل العلامات الحيوية هذا؟",
    ),
    "delivery_clinic": MessageLookupByLibrary.simpleMessage("عيادة"),
    "delivery_home": MessageLookupByLibrary.simpleMessage("منزل"),
    "delivery_type": MessageLookupByLibrary.simpleMessage("نوع التقديم"),
    "describe_reaction_hint": MessageLookupByLibrary.simpleMessage(
      "صف رد فعلك...",
    ),
    "description": MessageLookupByLibrary.simpleMessage("الوصف"),
    "destination_label": MessageLookupByLibrary.simpleMessage("الوجهة"),
    "detect_location_error": m3,
    "diabetes": MessageLookupByLibrary.simpleMessage("السكري"),
    "diastolic": MessageLookupByLibrary.simpleMessage("الانبساطي"),
    "diastolic_label": MessageLookupByLibrary.simpleMessage("الانبساطي"),
    "didntReceiveTheVerificationCoderesendTheVerificationCode":
        MessageLookupByLibrary.simpleMessage(
          "لم تستلم رمز التحقق؟ <a>أعد إرسال رمز التحقق</a>",
        ),
    "didnt_receive_code": MessageLookupByLibrary.simpleMessage(
      "لم تصلك الرسالة؟",
    ),
    "directions_action": MessageLookupByLibrary.simpleMessage("الاتجاهات"),
    "directions_label": MessageLookupByLibrary.simpleMessage("الاتجاهات"),
    "dispatch_help": MessageLookupByLibrary.simpleMessage("إرسال المساعدة"),
    "displayAd": MessageLookupByLibrary.simpleMessage("عرض الإعلان"),
    "distance_label": MessageLookupByLibrary.simpleMessage("المسافة"),
    "distance_tracking_active": MessageLookupByLibrary.simpleMessage(
      "تتبع المسافة نشط.",
    ),
    "dizziness_option": MessageLookupByLibrary.simpleMessage("دوخة"),
    "doNotLetTheCostStopYou": MessageLookupByLibrary.simpleMessage(
      "لاتخلي التكلفة توقفك .. مع كارك قسطناهالك",
    ),
    "doNotShowAgain": MessageLookupByLibrary.simpleMessage(
      "عدم اظهارها مرة اخرى",
    ),
    "dob_hint": MessageLookupByLibrary.simpleMessage("السنة-الشهر-اليوم"),
    "dob_label": MessageLookupByLibrary.simpleMessage("تاريخ الميلاد"),
    "dob_short": MessageLookupByLibrary.simpleMessage("تاريخ الميلاد"),
    "doctor": MessageLookupByLibrary.simpleMessage("طبيب"),
    "doctor_info": MessageLookupByLibrary.simpleMessage("معلومات الطبيب"),
    "doctor_label": MessageLookupByLibrary.simpleMessage("طبيب"),
    "doctor_signature": MessageLookupByLibrary.simpleMessage(
      "توقيع الطبيب (الاسم)",
    ),
    "doctor_signature_hint": MessageLookupByLibrary.simpleMessage(
      "توقيع الطبيب",
    ),
    "doctor_visit": MessageLookupByLibrary.simpleMessage("زيارة طبيب"),
    "documentation_forms": MessageLookupByLibrary.simpleMessage(
      "التوثيق والنماذج",
    ),
    "documentation_label": MessageLookupByLibrary.simpleMessage("التوثيق"),
    "documentation_submitted": MessageLookupByLibrary.simpleMessage(
      "تم إرسال التوثيق بنجاح",
    ),
    "dogPark": MessageLookupByLibrary.simpleMessage("حديقة للكلاب"),
    "done_btn": MessageLookupByLibrary.simpleMessage("تم"),
    "done_label": MessageLookupByLibrary.simpleMessage("تم"),
    "dontHaveAnAccount": MessageLookupByLibrary.simpleMessage("ليس لدي حساب,"),
    "dont_have_account": MessageLookupByLibrary.simpleMessage(
      "ليس لديك حساب؟ ",
    ),
    "dose_administered": MessageLookupByLibrary.simpleMessage("الجرعة المعطاة"),
    "dose_hint": MessageLookupByLibrary.simpleMessage("مثال: 40 ملغ"),
    "dose_label": MessageLookupByLibrary.simpleMessage("الجرعة"),
    "down_from": MessageLookupByLibrary.simpleMessage("أقل من"),
    "download_pdf": MessageLookupByLibrary.simpleMessage("تحميل PDF"),
    "drip_rate_caps": MessageLookupByLibrary.simpleMessage(
      "معدل التنقيط (نقطة/دقيقة)",
    ),
    "duration_label": MessageLookupByLibrary.simpleMessage("المدة"),
    "earnings_label": MessageLookupByLibrary.simpleMessage("الأرباح ↗"),
    "earnings_label_caps": MessageLookupByLibrary.simpleMessage(
      "الأرباح لهذه الزيارة",
    ),
    "earnings_overview_label": MessageLookupByLibrary.simpleMessage("الأرباح"),
    "earnings_section_label": MessageLookupByLibrary.simpleMessage("الأرباح"),
    "earnings_stat": MessageLookupByLibrary.simpleMessage("الأرباح ↗"),
    "earnings_this_visit_caps": MessageLookupByLibrary.simpleMessage(
      "الأرباح لهذه الزيارة",
    ),
    "earnings_this_visit_label": MessageLookupByLibrary.simpleMessage(
      "أرباح هذه الزيارة",
    ),
    "earnings_title": MessageLookupByLibrary.simpleMessage("الأرباح"),
    "edit": MessageLookupByLibrary.simpleMessage("تعديل"),
    "edit_member": MessageLookupByLibrary.simpleMessage("تعديل الفرد"),
    "edit_member_details": MessageLookupByLibrary.simpleMessage(
      "تعديل تفاصيل الفرد",
    ),
    "edit_profile": MessageLookupByLibrary.simpleMessage("تعديل الملف الشخصي"),
    "edit_profile_button": MessageLookupByLibrary.simpleMessage(
      "تعديل الملف الشخصي",
    ),
    "electricity": MessageLookupByLibrary.simpleMessage("الكهرباء"),
    "elevator": MessageLookupByLibrary.simpleMessage("مصعد"),
    "email": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
    "emailAddress": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
    "email_address": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
    "email_label": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
    "email_or_phone": MessageLookupByLibrary.simpleMessage(
      "البريد الالكتروني أو رقم الجوال",
    ),
    "email_or_phone_hint": MessageLookupByLibrary.simpleMessage(
      "مثال: name@email.com أو +1...",
    ),
    "email_or_phone_label": MessageLookupByLibrary.simpleMessage(
      "البريد الإلكتروني أو رقم الهاتف",
    ),
    "emergency_contact": MessageLookupByLibrary.simpleMessage(
      "جهة اتصال للطوارئ",
    ),
    "emergency_contact_label": MessageLookupByLibrary.simpleMessage(
      "جهة اتصال الطوارئ",
    ),
    "emergency_dispatch": MessageLookupByLibrary.simpleMessage(
      "الاستجابة للطوارئ",
    ),
    "emergency_dispatch_desc": MessageLookupByLibrary.simpleMessage(
      "فعّل الحالة العالية الأولوية للإشارة إلى توفرك الفوري لحالات الرعاية الحرجة العاجلة. سيتم منحك أولوية في قائمة الإرسال.",
    ),
    "emergency_services": MessageLookupByLibrary.simpleMessage("خدمات الطوارئ"),
    "emergency_sos": MessageLookupByLibrary.simpleMessage(
      "نداء استغاثة للطوارئ",
    ),
    "emergency_standby_label": MessageLookupByLibrary.simpleMessage(
      "استعداد للطوارئ",
    ),
    "emr_coding_label": m4,
    "emr_instruction_status": MessageLookupByLibrary.simpleMessage(
      "التعليمات / الحالة",
    ),
    "emr_recorded_value": MessageLookupByLibrary.simpleMessage(
      "القيمة المسجلة",
    ),
    "emr_tab_all": MessageLookupByLibrary.simpleMessage("الكل"),
    "emr_tab_condition": MessageLookupByLibrary.simpleMessage("الحالات الطبية"),
    "emr_tab_medication_request": MessageLookupByLibrary.simpleMessage(
      "الوصفات الطبية",
    ),
    "emr_tab_observation": MessageLookupByLibrary.simpleMessage("الملاحظات"),
    "emr_tab_procedure": MessageLookupByLibrary.simpleMessage(
      "الإجراءات الطبية",
    ),
    "en_route_label": MessageLookupByLibrary.simpleMessage("في الطريق"),
    "en_route_step": MessageLookupByLibrary.simpleMessage("في الطريق"),
    "enabled": MessageLookupByLibrary.simpleMessage("مفعل"),
    "encryption_desc": MessageLookupByLibrary.simpleMessage(
      "يتم تشفير جميع البيانات أثناء النقل وأثناء السكون باستخدام بروتوكولات AES-256 القياسية في الصناعة.",
    ),
    "end_date": MessageLookupByLibrary.simpleMessage("نهايه التاريخ"),
    "end_time": MessageLookupByLibrary.simpleMessage("نهايه الوقت"),
    "energyEfficientAppliances": MessageLookupByLibrary.simpleMessage(
      "أجهزة موفرة للطاقة",
    ),
    "engineeringOffices": MessageLookupByLibrary.simpleMessage(
      "المكاتب الهندسية",
    ),
    "enterBasicDetails": MessageLookupByLibrary.simpleMessage(
      "اكتب المنطقة والغرض والنوع والتفاصيل",
    ),
    "enterConfirmationCode": MessageLookupByLibrary.simpleMessage(
      "أدخل رمز التأكيد",
    ),
    "enterNewPassword": MessageLookupByLibrary.simpleMessage(
      "ادخل كلمة المرور الجديدة",
    ),
    "enterOtpCode": MessageLookupByLibrary.simpleMessage("ادخل رمز OTP"),
    "enterPriceCorrectly": MessageLookupByLibrary.simpleMessage(
      "اكتب السعر بالشكل الصحيح (خانة اختيارية)",
    ),
    "enterThe4NumbersThatWereSentToYourPhone": m5,
    "enterTheCode": MessageLookupByLibrary.simpleMessage("أدخل الرمز"),
    "enter_address_details": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال تفاصيل العنوان",
    ),
    "enter_city": MessageLookupByLibrary.simpleMessage("يرجى إدخال المدينة"),
    "enter_clinical_indications": MessageLookupByLibrary.simpleMessage(
      "أدخل المؤشرات السريرية، رموز ICD-10، أو تعليمات محددة...",
    ),
    "enter_condition_name": MessageLookupByLibrary.simpleMessage(
      "أدخل اسم الحالة",
    ),
    "enter_condition_name_hint": MessageLookupByLibrary.simpleMessage(
      "أدخل اسم الحالة",
    ),
    "enter_house_number": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال رقم المنزل",
    ),
    "enter_password_hint": MessageLookupByLibrary.simpleMessage(
      "أدخل كلمة المرور",
    ),
    "enter_phone_error": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال رقم الهاتف",
    ),
    "enter_phone_hint": MessageLookupByLibrary.simpleMessage(
      "أدخل رقم الهاتف (مثال: +201...)",
    ),
    "enter_street_name": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال اسم الشارع",
    ),
    "environmentFacilities": MessageLookupByLibrary.simpleMessage(
      "البيئة/المرافق",
    ),
    "error": MessageLookupByLibrary.simpleMessage("خطأ"),
    "errorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
      "بيانات غير صالحة. يرجى المحاولة مرة أخرى.",
    ),
    "errorHandler_badRequest": MessageLookupByLibrary.simpleMessage(
      "طلب غير صالح. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
      "خطأ في ذاكرة التخزين المؤقت. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_conflict": MessageLookupByLibrary.simpleMessage(
      "تم العثور على تعارض. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_connectionError": MessageLookupByLibrary.simpleMessage(
      "فشل الاتصال بالخادم.",
    ),
    "errorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الاتصال بالخادم.",
    ),
    "errorHandler_forbidden": MessageLookupByLibrary.simpleMessage(
      "طلب محظور. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_genericError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "errorHandler_internalServerError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "errorHandler_methodNotAllowed": MessageLookupByLibrary.simpleMessage(
      "غير مدعوم. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "errorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
      "لم يعد هذا الرابط متاحًا.",
    ),
    "errorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار خيار للمتابعة.",
    ),
    "errorHandler_noContent": MessageLookupByLibrary.simpleMessage(
      "تم بنجاح ولكن بدون محتوى.",
    ),
    "errorHandler_noInternet": MessageLookupByLibrary.simpleMessage(
      "يرجى التحقق من اتصالك بالإنترنت.",
    ),
    "errorHandler_notFound": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على الرابط. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_paymentRequired": MessageLookupByLibrary.simpleMessage(
      "يتطلب الدفع.",
    ),
    "errorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
      "إعادة توجيه دائمة. لن تتغير الطريقة أو المحتوى.",
    ),
    "errorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة استقبال البيانات من الخادم.",
    ),
    "errorHandler_requestCancelled": MessageLookupByLibrary.simpleMessage(
      "تم إلغاء الطلب إلى الخادم.",
    ),
    "errorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة إرسال البيانات إلى الخادم.",
    ),
    "errorHandler_serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "الخادم تحت الصيانة.",
    ),
    "errorHandler_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما.",
    ),
    "errorHandler_success": MessageLookupByLibrary.simpleMessage("نجاح"),
    "errorHandler_timeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الطلب. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "طلبات كثيرة جدًا. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "errorHandler_unauthorized": MessageLookupByLibrary.simpleMessage(
      "المستخدم غير مصرح له. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_unavailableForLegalReasons":
        MessageLookupByLibrary.simpleMessage("تم رفض الوصول لأسباب قانونية."),
    "errorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ غير معروف.",
    ),
    "errorHandler_unprocessableContent": MessageLookupByLibrary.simpleMessage(
      "بيانات غير قابلة للمعالجة. تحقق وحاول مرة أخرى.",
    ),
    "errorWidgets_errorCode": MessageLookupByLibrary.simpleMessage("رمز الخطأ"),
    "errorWidgets_errorContext": MessageLookupByLibrary.simpleMessage(
      "تفاصيل الخطأ",
    ),
    "errorWidgets_errorOccurred": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ!",
    ),
    "errorWidgets_errorSummary": MessageLookupByLibrary.simpleMessage(
      "ملخص الخطأ",
    ),
    "errorWidgets_exception": MessageLookupByLibrary.simpleMessage("استثناء"),
    "error_label": MessageLookupByLibrary.simpleMessage("خطأ"),
    "escalation_required_desc": MessageLookupByLibrary.simpleMessage(
      "وضع علامة للمتابعة السريرية الفورية",
    ),
    "escalation_required_label": MessageLookupByLibrary.simpleMessage(
      "يتطلب التصعيد",
    ),
    "est_time_label": MessageLookupByLibrary.simpleMessage("الوقت المقدر"),
    "estimated_arrival": MessageLookupByLibrary.simpleMessage("الوصول المتوقع"),
    "estimated_compensation": MessageLookupByLibrary.simpleMessage(
      "التعويض المتوقع",
    ),
    "estimated_compensation_label": MessageLookupByLibrary.simpleMessage(
      "التعويض المقدر",
    ),
    "estimated_duration": MessageLookupByLibrary.simpleMessage(
      "المدة المتوقعة",
    ),
    "estimated_duration_label": MessageLookupByLibrary.simpleMessage(
      "المدة المقدرة",
    ),
    "evaluations": MessageLookupByLibrary.simpleMessage("التقييمات"),
    "eventSpaces": MessageLookupByLibrary.simpleMessage("مساحات للفعاليات"),
    "excellent": MessageLookupByLibrary.simpleMessage("ممتاز"),
    "excellent_provider": MessageLookupByLibrary.simpleMessage(
      "مقدم رعاية ممتاز",
    ),
    "exceptions_desc": MessageLookupByLibrary.simpleMessage(
      "إذا كنت غير قادر على متابعة هذه الزيارة، يرجى تحديد السبب أدناه.",
    ),
    "exceptions_label": MessageLookupByLibrary.simpleMessage("الاستثناءات"),
    "exp_label": MessageLookupByLibrary.simpleMessage("الخبرة"),
    "exp_stat": MessageLookupByLibrary.simpleMessage("خبرة"),
    "experience_label": MessageLookupByLibrary.simpleMessage("الخبرة"),
    "expires_label": MessageLookupByLibrary.simpleMessage("تاريخ الانتهاء"),
    "expiring_soon": MessageLookupByLibrary.simpleMessage("ينتهي قريباً"),
    "expiring_soon_caps": MessageLookupByLibrary.simpleMessage("تنتهي قريبًا"),
    "expiry_date": MessageLookupByLibrary.simpleMessage("تاريخ انتهاء البطاقة"),
    "facebook": MessageLookupByLibrary.simpleMessage("فيسبوك"),
    "failed_load_allergies": MessageLookupByLibrary.simpleMessage(
      "فشل تحميل الحساسية",
    ),
    "failed_to_load_records": MessageLookupByLibrary.simpleMessage(
      "فشل في تحميل السجلات",
    ),
    "failed_to_select_location": MessageLookupByLibrary.simpleMessage(
      "فشل تحديد الموقع",
    ),
    "fall_risk_caps": MessageLookupByLibrary.simpleMessage("خطر السقوط"),
    "family_members": MessageLookupByLibrary.simpleMessage("أفراد العائلة"),
    "family_members_label": MessageLookupByLibrary.simpleMessage(
      "أفراد العائلة",
    ),
    "featured": MessageLookupByLibrary.simpleMessage("مميز"),
    "featuredAd": MessageLookupByLibrary.simpleMessage("إعلان مميز"),
    "feedback": MessageLookupByLibrary.simpleMessage("كيف كانت تجربتكم معنا"),
    "feedback_label": MessageLookupByLibrary.simpleMessage(
      "التقييم والملاحظات",
    ),
    "feedback_submitted": MessageLookupByLibrary.simpleMessage(
      "تم إرسال التقييم بنجاح",
    ),
    "feedback_title": MessageLookupByLibrary.simpleMessage("التقييمات"),
    "female": MessageLookupByLibrary.simpleMessage("أنثى"),
    "female_label": MessageLookupByLibrary.simpleMessage("أنثى"),
    "fencedYard": MessageLookupByLibrary.simpleMessage("ساحة مسورة"),
    "fetching_clinical_records": MessageLookupByLibrary.simpleMessage(
      "جاري جلب السجلات السريرية...",
    ),
    "field_is_required": MessageLookupByLibrary.simpleMessage(
      "هذا الحقل مطلوب",
    ),
    "field_required": MessageLookupByLibrary.simpleMessage("هذا الحقل مطلوب"),
    "file_required": MessageLookupByLibrary.simpleMessage("الملف مطلوب"),
    "file_size_label": m6,
    "finalize_encounter": MessageLookupByLibrary.simpleMessage("إنهاء اللقاء"),
    "findAHomeApartment": MessageLookupByLibrary.simpleMessage(
      "ابحث عن منزل أو شقة",
    ),
    "finish": MessageLookupByLibrary.simpleMessage("إنهاء"),
    "fireplace": MessageLookupByLibrary.simpleMessage("مدفأة"),
    "firstName": MessageLookupByLibrary.simpleMessage("الاسم الأول"),
    "first_step": MessageLookupByLibrary.simpleMessage("خطوه 1"),
    "flatNumber": MessageLookupByLibrary.simpleMessage("رقم الشقة"),
    "follow_up_desc": MessageLookupByLibrary.simpleMessage(
      "تمت جدولة زيارة متابعة تلقائياً بعد 48 ساعة من الآن بناءً على نتائج تقريرك.",
    ),
    "follow_up_needed": MessageLookupByLibrary.simpleMessage(
      "المتابعة المطلوبة",
    ),
    "follow_up_needed_hint": MessageLookupByLibrary.simpleMessage(
      "المتابعة المطلوبة",
    ),
    "follow_up_scheduled_desc": MessageLookupByLibrary.simpleMessage(
      "تمت جدولة زيارة متابعة تلقائياً بعد 48 ساعة من الآن بناءً على نتائج تقريرك.",
    ),
    "follow_up_triggered": MessageLookupByLibrary.simpleMessage(
      "تم تفعيل المتابعة",
    ),
    "follow_up_triggered_label": MessageLookupByLibrary.simpleMessage(
      "تم تفعيل المتابعة",
    ),
    "follow_up_visit": MessageLookupByLibrary.simpleMessage("زيارة متابعة"),
    "forgot": MessageLookupByLibrary.simpleMessage("نسيت كلمة المرور"),
    "forgotPasswordQuestion": MessageLookupByLibrary.simpleMessage(
      "نسيت كلمة المرور؟",
    ),
    "forgotPasswordWord": MessageLookupByLibrary.simpleMessage(
      "نسيت كلمة المرور",
    ),
    "forgot_password": MessageLookupByLibrary.simpleMessage(
      "نسيت كلمة المرور؟",
    ),
    "forgot_password_desc": MessageLookupByLibrary.simpleMessage(
      "أدخل بريدك الإلكتروني المسجل أو رقم الهاتف. سنرسل لك رابطاً لإعادة تعيين كلمة مرورك.",
    ),
    "forgot_password_q": MessageLookupByLibrary.simpleMessage(
      "هل نسيت كلمة المرور؟",
    ),
    "forgot_password_title": MessageLookupByLibrary.simpleMessage(
      "نسيت كلمة المرور؟",
    ),
    "freq_onetime": MessageLookupByLibrary.simpleMessage("مرة واحدة"),
    "freq_recurring": MessageLookupByLibrary.simpleMessage("متكرر"),
    "frequency": MessageLookupByLibrary.simpleMessage("التكرار"),
    "fri_short": MessageLookupByLibrary.simpleMessage("الجمعة"),
    "friends_phone": MessageLookupByLibrary.simpleMessage("رقم هاتف الصديق"),
    "fullName": MessageLookupByLibrary.simpleMessage("الاسم الكامل"),
    "full_name": MessageLookupByLibrary.simpleMessage("الاسم الكامل"),
    "full_name_hint": MessageLookupByLibrary.simpleMessage("مثال: جوناثان دو"),
    "full_name_label": MessageLookupByLibrary.simpleMessage("الاسم الكامل"),
    "fullname_hint": MessageLookupByLibrary.simpleMessage("مثال: Jonathan Doe"),
    "fullyFurnished": MessageLookupByLibrary.simpleMessage("مفروش بالكامل"),
    "gardenYard": MessageLookupByLibrary.simpleMessage("حديقة / ساحة"),
    "gasSupply": MessageLookupByLibrary.simpleMessage("إمدادات الغاز"),
    "gate_code_label": MessageLookupByLibrary.simpleMessage("كود البوابة"),
    "gatedCommunity": MessageLookupByLibrary.simpleMessage("مجتمع مسور"),
    "gender": MessageLookupByLibrary.simpleMessage("الجنس"),
    "gender_label": MessageLookupByLibrary.simpleMessage("الجنس"),
    "general_error": m7,
    "general_label": MessageLookupByLibrary.simpleMessage("عام"),
    "general_practitioner": MessageLookupByLibrary.simpleMessage("طبيب عام"),
    "glucose_hint": MessageLookupByLibrary.simpleMessage("مثال: 110"),
    "glucose_mgdl_label": MessageLookupByLibrary.simpleMessage(
      "الجلوكوز (mg/dL)",
    ),
    "gold_member": MessageLookupByLibrary.simpleMessage("عضو ذهبي"),
    "good": MessageLookupByLibrary.simpleMessage("جيد"),
    "good_provider": MessageLookupByLibrary.simpleMessage("مقدم رعاية جيد"),
    "grandTotal": MessageLookupByLibrary.simpleMessage("المجموع الكلي"),
    "grand_total": MessageLookupByLibrary.simpleMessage(
      "الإجمالي (شامل الضريبة)",
    ),
    "great_provider": MessageLookupByLibrary.simpleMessage("مقدم رعاية رائع"),
    "greenBuildingCertification": MessageLookupByLibrary.simpleMessage(
      "شهادة البناء الأخضر (LEED، ENERGY STAR)",
    ),
    "gymFitnessCenter": MessageLookupByLibrary.simpleMessage(
      "صالة رياضية / مركز لياقة بدنية",
    ),
    "health_feed_label": MessageLookupByLibrary.simpleMessage("السجل الصحي"),
    "health_insurance": MessageLookupByLibrary.simpleMessage("التأمين الصحي"),
    "health_insurance_desc": MessageLookupByLibrary.simpleMessage(
      "قم بتبسيط رعايتك الصحية مع تتبع متكامل لتغطية التأمين.",
    ),
    "health_profile_description": MessageLookupByLibrary.simpleMessage(
      "ساعدنا في تقديم رعاية أفضل من خلال إكمال ملفك الصحي. يتم الحفاظ على سرية هذه المعلومات تمامًا.",
    ),
    "healthcare_id": MessageLookupByLibrary.simpleMessage(
      "هوية الرعاية الصحية",
    ),
    "healthcare_id_subtitle": MessageLookupByLibrary.simpleMessage(
      "السجلات الطبية والتأمين",
    ),
    "heart_disease": MessageLookupByLibrary.simpleMessage("أمراض القلب"),
    "heart_health": MessageLookupByLibrary.simpleMessage("صحة القلب"),
    "heart_oxygen": MessageLookupByLibrary.simpleMessage("القلب والأكسجين"),
    "heart_rate_bpm_label": MessageLookupByLibrary.simpleMessage(
      "معدل ضربات القلب (BPM)",
    ),
    "heart_rate_hint": MessageLookupByLibrary.simpleMessage("مثال: 75"),
    "heart_rate_label": MessageLookupByLibrary.simpleMessage(
      "معدل ضربات القلب",
    ),
    "heating": MessageLookupByLibrary.simpleMessage("التدفئة"),
    "hello": m8,
    "helloFillInTheDetailsOfYourProperty": MessageLookupByLibrary.simpleMessage(
      "مرحبًا، قم بملء تفاصيل <a>عقارك</a>",
    ),
    "help_support_label": MessageLookupByLibrary.simpleMessage(
      "المساعدة والدعم",
    ),
    "help_us_better_care_desc": MessageLookupByLibrary.simpleMessage(
      "ساعدنا في تقديم رعاية أفضل من خلال استكمال ملفك الصحي. تبقى هذه المعلومات سرية تمامًا.",
    ),
    "highSpeedInternet": MessageLookupByLibrary.simpleMessage(
      "إنترنت عالي السرعة",
    ),
    "high_label": MessageLookupByLibrary.simpleMessage("مرتفع"),
    "hipaa_secure": MessageLookupByLibrary.simpleMessage(
      "متوافق مع HIPAA • دخول آمن",
    ),
    "history_coming_soon": MessageLookupByLibrary.simpleMessage("السجل قريباً"),
    "history_label": MessageLookupByLibrary.simpleMessage("السجل"),
    "history_present_illness": MessageLookupByLibrary.simpleMessage(
      "تاريخ المرض الحالي",
    ),
    "history_present_illness_hint": MessageLookupByLibrary.simpleMessage(
      "تاريخ المرض الحالي",
    ),
    "history_tab": MessageLookupByLibrary.simpleMessage("السجل"),
    "home": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "homeOffice": MessageLookupByLibrary.simpleMessage("مكتب منزلي"),
    "homeTheater": MessageLookupByLibrary.simpleMessage("سينما منزلية"),
    "home_care": MessageLookupByLibrary.simpleMessage("رعاية منزلية"),
    "home_hospitalization": MessageLookupByLibrary.simpleMessage(
      "استشفاء منزلي",
    ),
    "home_visit_address_label": MessageLookupByLibrary.simpleMessage("العنوان"),
    "home_visit_date_hint": MessageLookupByLibrary.simpleMessage("يوم/شهر/سنة"),
    "home_visit_date_label": MessageLookupByLibrary.simpleMessage(
      "تاريخ البدء",
    ),
    "home_visit_date_required": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار تاريخ",
    ),
    "home_visit_label": MessageLookupByLibrary.simpleMessage("زيارة منزلية"),
    "home_visit_not_available_yet": MessageLookupByLibrary.simpleMessage(
      "جدولة الزيارات المنزلية غير متصلة بالخادم بعد - يرجى المحاولة لاحقًا.",
    ),
    "home_visit_notes_hint": MessageLookupByLibrary.simpleMessage(
      "أي متطلبات أو تحضيرات خاصة...",
    ),
    "home_visit_notes_label": MessageLookupByLibrary.simpleMessage(
      "ملاحظات الزيارة",
    ),
    "home_visit_patient_label": MessageLookupByLibrary.simpleMessage(
      "اسم المريض",
    ),
    "home_visit_select_patient": MessageLookupByLibrary.simpleMessage(
      "اختر أو اكتب اسم المريض",
    ),
    "home_visit_select_patient_required": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار مريض",
    ),
    "home_visit_time_hint": MessageLookupByLibrary.simpleMessage("-- : --"),
    "home_visit_time_label": MessageLookupByLibrary.simpleMessage("وقت البدء"),
    "home_visit_time_required": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار وقت",
    ),
    "hospedale_platform": MessageLookupByLibrary.simpleMessage(
      "منصة HOSPEDALE",
    ),
    "hospedale_support": MessageLookupByLibrary.simpleMessage("دعم Hospedale"),
    "hospitalization_label": MessageLookupByLibrary.simpleMessage(
      "دخول المستشفى",
    ),
    "hours_24_48": MessageLookupByLibrary.simpleMessage("24-48 ساعة"),
    "hours_4_6": MessageLookupByLibrary.simpleMessage("4-6 ساعات"),
    "house_code": MessageLookupByLibrary.simpleMessage("رمز المنزل"),
    "house_label": MessageLookupByLibrary.simpleMessage("منزل"),
    "house_number": MessageLookupByLibrary.simpleMessage("رقم المنزل"),
    "house_number_hint": MessageLookupByLibrary.simpleMessage("رقم المنزل"),
    "how_can_we_help": MessageLookupByLibrary.simpleMessage(
      "كيف يمكننا مساعدتك؟",
    ),
    "how_was_your_experience_with_us": MessageLookupByLibrary.simpleMessage(
      "كيف كانت تجربتكم معنا؟",
    ),
    "how_we_use_data_content": MessageLookupByLibrary.simpleMessage(
      "نحن نستخدم بياناتك الشخصية فقط عندما يسمح لنا القانون بذلك. في الغالب، نستخدم بياناتك في الحالات التالية:",
    ),
    "how_we_use_data_title": MessageLookupByLibrary.simpleMessage(
      "كيف نستخدم بياناتك",
    ),
    "hypertension": MessageLookupByLibrary.simpleMessage("ارتفاع ضغط الدم"),
    "i_agree_on": MessageLookupByLibrary.simpleMessage("اوافق على"),
    "i_am_a": MessageLookupByLibrary.simpleMessage("أنا"),
    "id_number": MessageLookupByLibrary.simpleMessage("رقم الهوية"),
    "id_photo_captured": MessageLookupByLibrary.simpleMessage(
      "تم التقاط صورة الهوية وحفظها",
    ),
    "id_prefix": MessageLookupByLibrary.simpleMessage("المعرف"),
    "id_verified_caps": MessageLookupByLibrary.simpleMessage("تم التحقق"),
    "identity_verified": MessageLookupByLibrary.simpleMessage(
      "تم التحقق من الهوية",
    ),
    "ignore": MessageLookupByLibrary.simpleMessage("تجاهل"),
    "imaging": MessageLookupByLibrary.simpleMessage("الأشعة"),
    "imaging_label": MessageLookupByLibrary.simpleMessage("تصوير"),
    "immediate_label": MessageLookupByLibrary.simpleMessage("فوري"),
    "in_clinic_label": MessageLookupByLibrary.simpleMessage("في العيادة"),
    "in_progress_tab": MessageLookupByLibrary.simpleMessage("جارية"),
    "in_route_position": m9,
    "includePropertyImagesOnly": MessageLookupByLibrary.simpleMessage(
      "ضع صور تخص العقار فقط (خانة اختيارية)",
    ),
    "indicate_symptoms_hint": MessageLookupByLibrary.simpleMessage(
      "اذكر الأعراض، رموز التشخيص (ICD-10)، أو تعليمات جمع خاصة...",
    ),
    "indoorPool": MessageLookupByLibrary.simpleMessage("مسبح داخلي"),
    "insertion_site_caps": MessageLookupByLibrary.simpleMessage("موقع الإدخال"),
    "instagram": MessageLookupByLibrary.simpleMessage("إنستغرام"),
    "insured_badge": MessageLookupByLibrary.simpleMessage("مؤمن عليه"),
    "internetWiFi": MessageLookupByLibrary.simpleMessage(
      "الإنترنت / الواي فاي",
    ),
    "invitation_sent": MessageLookupByLibrary.simpleMessage(
      "تم إرسال الدعوة بنجاح!",
    ),
    "invite_friend": MessageLookupByLibrary.simpleMessage("دعوة صديق"),
    "invite_friends_desc": MessageLookupByLibrary.simpleMessage(
      "ادعُ أصدقاءك للانضمام وسيحصل كل منكما على رصيد بقيمة 10 دولارات عند قيامهم بأول عملية شراء.",
    ),
    "invite_friends_title": MessageLookupByLibrary.simpleMessage(
      "دعوة الأصدقاء",
    ),
    "iqd": MessageLookupByLibrary.simpleMessage("د.ع"),
    "issuer_label": MessageLookupByLibrary.simpleMessage("جهة الإصدار"),
    "itching_option": MessageLookupByLibrary.simpleMessage("حكة"),
    "iv_fluid_type_caps": MessageLookupByLibrary.simpleMessage(
      "نوع السائل الوريدي",
    ),
    "iv_report_submitted": MessageLookupByLibrary.simpleMessage(
      "تم إرسال تقرير السوائل الوريدية بنجاح",
    ),
    "iv_treatment_report_link": MessageLookupByLibrary.simpleMessage(
      "تقرير العلاج الوريدي",
    ),
    "iv_treatment_report_title": MessageLookupByLibrary.simpleMessage(
      "تقرير العلاج الوريدي",
    ),
    "join": MessageLookupByLibrary.simpleMessage("انضمام"),
    "joinNetwork": MessageLookupByLibrary.simpleMessage(
      "انضم إلى شبكتنا لخدمات الرعاية الصحية المنزلية.\nابدأ بإخبارنا قليلاً عن نفسك.",
    ),
    "join_consultation_action": MessageLookupByLibrary.simpleMessage(
      "الانضمام إلى الاستشارة",
    ),
    "join_network": MessageLookupByLibrary.simpleMessage(
      "انضم إلى شبكة الرعاية الصحية الخاصة بنا وابدأ في إدارة رحلتك الصحية اليوم.",
    ),
    "join_window_opens_label": m10,
    "journal_department_label": MessageLookupByLibrary.simpleMessage("القسم"),
    "journal_search_results_label": MessageLookupByLibrary.simpleMessage(
      "نتائج البحث",
    ),
    "journal_signed_by_label": MessageLookupByLibrary.simpleMessage(
      "موقّع من قِبل",
    ),
    "journal_site_label": MessageLookupByLibrary.simpleMessage("الموقع"),
    "keep_profile_updated_desc": MessageLookupByLibrary.simpleMessage(
      "حافظ على تحديث ملفك الشخصي للحصول على رعاية أفضل.",
    ),
    "key_skills_label": MessageLookupByLibrary.simpleMessage(
      "المهارات الأساسية",
    ),
    "kitchen": MessageLookupByLibrary.simpleMessage("مطبخ"),
    "lab_reports_findings": MessageLookupByLibrary.simpleMessage(
      "تقارير ونتائج المختبر",
    ),
    "lab_result": MessageLookupByLibrary.simpleMessage("نتيجة تحاليل"),
    "label_hint": MessageLookupByLibrary.simpleMessage(
      "العنوان (مثل المنزل، العمل، الوالدين)",
    ),
    "label_required": MessageLookupByLibrary.simpleMessage("العنوان مطلوب"),
    "lang_label": MessageLookupByLibrary.simpleMessage("اللغة"),
    "lang_stat": MessageLookupByLibrary.simpleMessage("لغة"),
    "language": MessageLookupByLibrary.simpleMessage("اللغة"),
    "languages_spoken": MessageLookupByLibrary.simpleMessage("اللغات المتحدثة"),
    "lastName": MessageLookupByLibrary.simpleMessage("اسم الاخير"),
    "last_month": MessageLookupByLibrary.simpleMessage("الشهر الماضي"),
    "last_updated_legal": MessageLookupByLibrary.simpleMessage(
      "آخر تحديث: 24 أكتوبر 2023",
    ),
    "last_visit": MessageLookupByLibrary.simpleMessage("آخر زيارة"),
    "last_visit_label": MessageLookupByLibrary.simpleMessage("آخر زيارة: "),
    "late_visits_30d": MessageLookupByLibrary.simpleMessage(
      "الزيارات المتأخرة (30 يوم)",
    ),
    "late_warning_label": MessageLookupByLibrary.simpleMessage("تحذير تأخير"),
    "late_warnings": MessageLookupByLibrary.simpleMessage("تحذيرات تأخير"),
    "latest_measurement": MessageLookupByLibrary.simpleMessage("آخر قياس"),
    "latest_vitals_label": MessageLookupByLibrary.simpleMessage(
      "أحدث العلامات الحيوية",
    ),
    "launch_lexicon": MessageLookupByLibrary.simpleMessage("فتح المعجم 🌐"),
    "laundryRoom": MessageLookupByLibrary.simpleMessage("غرفة غسيل"),
    "leave_your_message": MessageLookupByLibrary.simpleMessage("اترك رسالتك"),
    "legalDivisions": MessageLookupByLibrary.simpleMessage("الشعب القانونية"),
    "legal_agreements": MessageLookupByLibrary.simpleMessage(
      "الاتفاقيات القانونية",
    ),
    "legal_rights_content": MessageLookupByLibrary.simpleMessage(
      "في ظل ظروف معينة، لديك حقوق بموجب قوانين حماية البيانات فيما يتعلق ببياناتك الشخصية، بما في ذلك الحق في طلب الوصول أو التصحيح أو المحو أو تقييد المعالجة.",
    ),
    "legal_rights_title": MessageLookupByLibrary.simpleMessage(
      "حقوقك القانونية",
    ),
    "liability_indemnity_content": MessageLookupByLibrary.simpleMessage(
      "المنصة ليست مسؤولة عن النتائج الناتجة عن معلومات غير دقيقة قدمها المستخدم أو أعطال فنية خارجة عن إرادتنا.",
    ),
    "liability_indemnity_title": MessageLookupByLibrary.simpleMessage(
      "المسؤولية والتعويض",
    ),
    "license_label": MessageLookupByLibrary.simpleMessage("الترخيص"),
    "license_number_label": MessageLookupByLibrary.simpleMessage("رقم الترخيص"),
    "livingRoom": MessageLookupByLibrary.simpleMessage("غرفة معيشة"),
    "loading": MessageLookupByLibrary.simpleMessage("جاري التحميل"),
    "loading_address": MessageLookupByLibrary.simpleMessage(
      "جاري تحميل العنوان...",
    ),
    "loc_access_required": MessageLookupByLibrary.simpleMessage(
      "مطلوب الوصول إلى الموقع",
    ),
    "locating_you": MessageLookupByLibrary.simpleMessage("جارٍ تحديد موقعك..."),
    "locationAndUtilities": MessageLookupByLibrary.simpleMessage(
      "الموقع والخدمات",
    ),
    "locationPermissionIsDenied": MessageLookupByLibrary.simpleMessage(
      "تم رفض إذن الوصول إلى الموقع.",
    ),
    "locationServiceIsDisabled": MessageLookupByLibrary.simpleMessage(
      "خدمة الموقع معطلة.",
    ),
    "location_access_required": MessageLookupByLibrary.simpleMessage(
      "مطلوب الوصول إلى الموقع",
    ),
    "location_label": MessageLookupByLibrary.simpleMessage("الموقع"),
    "location_label_caps": MessageLookupByLibrary.simpleMessage("الموقع"),
    "location_saved": MessageLookupByLibrary.simpleMessage("تم حفظ الموقع"),
    "location_status": MessageLookupByLibrary.simpleMessage("حالة الموقع"),
    "location_status_label": MessageLookupByLibrary.simpleMessage(
      "حالة الموقع",
    ),
    "location_unavailable": MessageLookupByLibrary.simpleMessage(
      "الموقع غير متاح",
    ),
    "logIn": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "log_in": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "log_medical_findings_desc": MessageLookupByLibrary.simpleMessage(
      "تسجيل النتائج الطبية والعلاج",
    ),
    "log_medication_desc": MessageLookupByLibrary.simpleMessage(
      "سجّل إعطاء الدواء واستجابة المريض الفورية.",
    ),
    "log_vital_signs_desc": MessageLookupByLibrary.simpleMessage(
      "تسجيل العلامات الحيوية",
    ),
    "logged_by": MessageLookupByLibrary.simpleMessage("سُجّل بواسطة"),
    "login": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "login_button": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "logout": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "logout_confirm": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد أنك تريد تسجيل الخروج؟",
    ),
    "low_label": MessageLookupByLibrary.simpleMessage("منخفض"),
    "low_risk": MessageLookupByLibrary.simpleMessage("مخاطر منخفضة"),
    "loyalty_points": MessageLookupByLibrary.simpleMessage("نقاط الولاء"),
    "maintenance_services": MessageLookupByLibrary.simpleMessage(
      "خدمات الصيانة",
    ),
    "male": MessageLookupByLibrary.simpleMessage("ذكر"),
    "male_label": MessageLookupByLibrary.simpleMessage("ذكر"),
    "manage_health_profiles": MessageLookupByLibrary.simpleMessage(
      "إدارة الملفات الصحية والمواعيد",
    ),
    "manage_label": MessageLookupByLibrary.simpleMessage("إدارة"),
    "map_not_available_yet": MessageLookupByLibrary.simpleMessage(
      "الخريطة المباشرة غير متاحة بعد",
    ),
    "mark_all_read": MessageLookupByLibrary.simpleMessage("تحديد الكل كمقروء"),
    "mark_arrived": MessageLookupByLibrary.simpleMessage("تحديد كوصول"),
    "mark_arrived_button": MessageLookupByLibrary.simpleMessage("تسجيل الوصول"),
    "marked_as_arrived": MessageLookupByLibrary.simpleMessage(
      "تم التحديد كوصول",
    ),
    "marked_as_arrived_msg": MessageLookupByLibrary.simpleMessage(
      "تم تسجيل الوصول",
    ),
    "media_label": MessageLookupByLibrary.simpleMessage("الوسائط"),
    "medical_credentials": MessageLookupByLibrary.simpleMessage(
      "المؤهلات الطبية",
    ),
    "medical_credentials_hint": MessageLookupByLibrary.simpleMessage(
      "مثال: بكالوريوس طب، دكتوراه أمراض القلب",
    ),
    "medical_data": MessageLookupByLibrary.simpleMessage("البيانات الطبية"),
    "medical_data_title": MessageLookupByLibrary.simpleMessage(
      "البيانات الطبية",
    ),
    "medical_disclaimer_content": MessageLookupByLibrary.simpleMessage(
      "المحتوى المقدم هو لأغراض إعلامية فقط. وليس المقصود منه أن يكون بديلاً عن الاستشارة الطبية المهنية أو التشخيص أو العلاج. استشر دائماً مقدم رعاية صحية مؤهل فيما يتعلق بحالاتك الطبية المحددة. لا تتجاهل أبداً النصيحة الطبية المهنية بسبب شيء قرأته على هذه المنصة.",
    ),
    "medical_disclaimer_title": MessageLookupByLibrary.simpleMessage(
      "إخلاء المسؤولية الطبي",
    ),
    "medical_emergency": MessageLookupByLibrary.simpleMessage(
      "حالة طوارئ طبية",
    ),
    "medical_file_category": MessageLookupByLibrary.simpleMessage("الفئة"),
    "medical_file_description": MessageLookupByLibrary.simpleMessage("الوصف"),
    "medical_file_title": MessageLookupByLibrary.simpleMessage("العنوان"),
    "medical_file_uploaded_success": MessageLookupByLibrary.simpleMessage(
      "تم تحميل الملف الطبي بنجاح!",
    ),
    "medical_files": MessageLookupByLibrary.simpleMessage("الملفات الطبية"),
    "medical_practitioner": MessageLookupByLibrary.simpleMessage("ممارس طبي"),
    "medical_record": MessageLookupByLibrary.simpleMessage("سجل طبي"),
    "medical_records": MessageLookupByLibrary.simpleMessage("السجلات الطبية"),
    "medication_administration": MessageLookupByLibrary.simpleMessage(
      "إعطاء الدواء",
    ),
    "medication_confirmed": MessageLookupByLibrary.simpleMessage(
      "تم تأكيد إعطاء الدواء",
    ),
    "medication_name": MessageLookupByLibrary.simpleMessage("اسم الدواء"),
    "medication_name_hint": MessageLookupByLibrary.simpleMessage(
      "مثال: فوروسيميد",
    ),
    "medication_reconciliation": MessageLookupByLibrary.simpleMessage(
      "مطابقة الأدوية",
    ),
    "medication_reconciliation_desc": MessageLookupByLibrary.simpleMessage(
      "مراجعة وتأكيد الأدوية الحالية",
    ),
    "medication_update": MessageLookupByLibrary.simpleMessage("تحديث الدواء"),
    "meeting_delivery": MessageLookupByLibrary.simpleMessage(
      "يتم اللقاء بين الطرفين لتسليم المنتج",
    ),
    "member_added_success": MessageLookupByLibrary.simpleMessage(
      "تم إضافة فرد العائلة بنجاح",
    ),
    "member_details": MessageLookupByLibrary.simpleMessage("تفاصيل الفرد"),
    "member_removed_success": MessageLookupByLibrary.simpleMessage(
      "تمت إزالة فرد العائلة بنجاح",
    ),
    "member_since": m11,
    "member_updated_success": MessageLookupByLibrary.simpleMessage(
      "تم تحديث بيانات فرد العائلة بنجاح",
    ),
    "mentionAreaSize": MessageLookupByLibrary.simpleMessage(
      "اذكر تفاصيل مثل المساحة",
    ),
    "message_action": MessageLookupByLibrary.simpleMessage("رسالة"),
    "message_hint_doctor": MessageLookupByLibrary.simpleMessage(
      "مرحبًا دكتور، أحتاج إلى مساعدة...",
    ),
    "message_hint_support": MessageLookupByLibrary.simpleMessage(
      "مرحبًا بالدعم، أحتاج إلى مساعدة...",
    ),
    "message_label": MessageLookupByLibrary.simpleMessage("الرسالة"),
    "message_write_subtitle": MessageLookupByLibrary.simpleMessage(
      "اكتب رسالتك الأولى",
    ),
    "messages_label": MessageLookupByLibrary.simpleMessage("الرسائل"),
    "mi_away_suffix": MessageLookupByLibrary.simpleMessage("ميل"),
    "microphone_permission_required": MessageLookupByLibrary.simpleMessage(
      "إذن الميكروفون مطلوب لهذه المكالمة.",
    ),
    "miles_away": MessageLookupByLibrary.simpleMessage("ميل بعيدًا"),
    "min_label": MessageLookupByLibrary.simpleMessage("دقيقة"),
    "mins_label": MessageLookupByLibrary.simpleMessage("دقيقة"),
    "minutes_label": MessageLookupByLibrary.simpleMessage("دقيقة"),
    "missing_report_label": MessageLookupByLibrary.simpleMessage("تقرير ناقص"),
    "missing_reports": MessageLookupByLibrary.simpleMessage("تقارير ناقصة"),
    "moderate_pain_label": MessageLookupByLibrary.simpleMessage("متوسط"),
    "modernKitchen": MessageLookupByLibrary.simpleMessage("مطبخ حديث"),
    "mon_short": MessageLookupByLibrary.simpleMessage("الإثنين"),
    "month": MessageLookupByLibrary.simpleMessage("شهر"),
    "monthly_overview": MessageLookupByLibrary.simpleMessage("نظرة عامة شهرية"),
    "more": MessageLookupByLibrary.simpleMessage("المزيد"),
    "multi_select": MessageLookupByLibrary.simpleMessage("اختيار متعدد"),
    "multi_select_label": MessageLookupByLibrary.simpleMessage("اختيار متعدد"),
    "myAds": MessageLookupByLibrary.simpleMessage("إعلاناتي"),
    "my_allergies_title": MessageLookupByLibrary.simpleMessage("حساسيتي"),
    "my_bookings": MessageLookupByLibrary.simpleMessage("حجوزاتي"),
    "my_current_location": MessageLookupByLibrary.simpleMessage("موقعي الحالي"),
    "my_location": MessageLookupByLibrary.simpleMessage("موقعي"),
    "my_route_label": MessageLookupByLibrary.simpleMessage("مساري"),
    "my_saved_locations": MessageLookupByLibrary.simpleMessage(
      "مواقعي المحفوظة",
    ),
    "na_value": MessageLookupByLibrary.simpleMessage("غير متاح"),
    "name": MessageLookupByLibrary.simpleMessage("الاسم"),
    "national_id_number": MessageLookupByLibrary.simpleMessage(
      "رقم الهوية الوطنية",
    ),
    "nausea_option": MessageLookupByLibrary.simpleMessage("غثيان"),
    "navigate_action": MessageLookupByLibrary.simpleMessage("التنقل"),
    "navigate_label": MessageLookupByLibrary.simpleMessage("الملاحة"),
    "need_help_contact": MessageLookupByLibrary.simpleMessage(
      "تحتاج مساعدة؟ اتصل بدعم كوزبيدال",
    ),
    "net_amount": MessageLookupByLibrary.simpleMessage("صافي المبلغ"),
    "newAds": MessageLookupByLibrary.simpleMessage("الإعلانات الحديثة"),
    "newPassword": MessageLookupByLibrary.simpleMessage("كلمة المرور الجديدة"),
    "newPasswordConfirmation": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور الجديدة",
    ),
    "new_assignment_title": MessageLookupByLibrary.simpleMessage("تعيين جديد"),
    "new_note_label": MessageLookupByLibrary.simpleMessage("ملاحظة جديدة"),
    "new_password": MessageLookupByLibrary.simpleMessage(
      "ادخل كلمة المرور الجديدة",
    ),
    "new_password_hint": MessageLookupByLibrary.simpleMessage(
      "كلمة_المرور_الصحية123",
    ),
    "new_password_label": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور الجديدة",
    ),
    "next": MessageLookupByLibrary.simpleMessage("التالي"),
    "next_follow_up": MessageLookupByLibrary.simpleMessage("المتابعة القادمة"),
    "next_visit_label": MessageLookupByLibrary.simpleMessage("الزيارة التالية"),
    "nis_currency": MessageLookupByLibrary.simpleMessage("شيكل"),
    "nis_label": MessageLookupByLibrary.simpleMessage("شيكل"),
    "no": MessageLookupByLibrary.simpleMessage("لا"),
    "noReviews": MessageLookupByLibrary.simpleMessage("لا توجد مراجعات"),
    "noUnitsFound": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على وحدات",
    ),
    "no_account": MessageLookupByLibrary.simpleMessage(
      "ليس لدي حساب, انشاء حساب جديد",
    ),
    "no_active_assignment": MessageLookupByLibrary.simpleMessage(
      "لا يوجد تعيين حالي",
    ),
    "no_active_patient": MessageLookupByLibrary.simpleMessage(
      "لا يوجد مريض نشط حاليًا",
    ),
    "no_active_visit_for_action": MessageLookupByLibrary.simpleMessage(
      "لا توجد زيارة نشطة حاليًا",
    ),
    "no_address_provided": MessageLookupByLibrary.simpleMessage(
      "لم يتم توفير عنوان",
    ),
    "no_address_selected": MessageLookupByLibrary.simpleMessage(
      "لم يتم تحديد عنوان",
    ),
    "no_allergies_listed": MessageLookupByLibrary.simpleMessage(
      "لا توجد حساسية مدرجة",
    ),
    "no_allergies_recorded": MessageLookupByLibrary.simpleMessage(
      "لا توجد حساسية مسجلة",
    ),
    "no_allergies_reported": MessageLookupByLibrary.simpleMessage(
      "لا توجد حساسية مسجلة",
    ),
    "no_appointments": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على مواعيد",
    ),
    "no_available_assignments": MessageLookupByLibrary.simpleMessage(
      "لا توجد تعيينات متاحة",
    ),
    "no_bio_available": MessageLookupByLibrary.simpleMessage(
      "لا توجد سيرة ذاتية متاحة.",
    ),
    "no_bookings_found": MessageLookupByLibrary.simpleMessage("لا توجد حجوزات"),
    "no_chats_found": MessageLookupByLibrary.simpleMessage("لا توجد محادثات"),
    "no_clinical_notes": MessageLookupByLibrary.simpleMessage(
      "لا توجد ملاحظات محددة لهذه الزيارة.",
    ),
    "no_clinical_records_found": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على سجلات سريرية",
    ),
    "no_daily_breakdown_yet": MessageLookupByLibrary.simpleMessage(
      "التفصيل اليومي غير متاح حالياً",
    ),
    "no_data": MessageLookupByLibrary.simpleMessage("غير متوفر"),
    "no_description": MessageLookupByLibrary.simpleMessage("لا يوجد وصف"),
    "no_doctor_accepted": MessageLookupByLibrary.simpleMessage(
      "لم يقبل أي طبيب هذه الزيارة بعد",
    ),
    "no_doctors_description": MessageLookupByLibrary.simpleMessage(
      "احجز موعدًا أولاً لبدء المحادثة",
    ),
    "no_doctors_found": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على أطباء",
    ),
    "no_emergency_contact": MessageLookupByLibrary.simpleMessage(
      "لا توجد جهة اتصال طوارئ مسجلة",
    ),
    "no_feedback_available": MessageLookupByLibrary.simpleMessage(
      "لا تتوفر تقييمات حالياً.",
    ),
    "no_feedback_yet": MessageLookupByLibrary.simpleMessage(
      "لا توجد تقييمات بعد",
    ),
    "no_label": MessageLookupByLibrary.simpleMessage("لا"),
    "no_latest_vital": MessageLookupByLibrary.simpleMessage(
      "لا توجد أحدث علامات حيوية متاحة.",
    ),
    "no_medical_files_found": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على ملفات طبية.",
    ),
    "no_members_added": MessageLookupByLibrary.simpleMessage(
      "لم يتم إضافة أفراد بعد",
    ),
    "no_messages_yet": MessageLookupByLibrary.simpleMessage(
      "لا توجد رسائل بعد",
    ),
    "no_notes_provided": MessageLookupByLibrary.simpleMessage(
      "لا توجد ملاحظات إضافية.",
    ),
    "no_notifications": MessageLookupByLibrary.simpleMessage(
      "لا توجد تنبيهات بعد",
    ),
    "no_options_available": MessageLookupByLibrary.simpleMessage(
      "لا توجد خيارات متاحة",
    ),
    "no_pain_label": MessageLookupByLibrary.simpleMessage("لا ألم"),
    "no_patients_found": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على مرضى",
    ),
    "no_primary_address": MessageLookupByLibrary.simpleMessage(
      "لم يتم اختيار عنوان رئيسي",
    ),
    "no_reaction_option": MessageLookupByLibrary.simpleMessage(
      "لا توجد استجابة",
    ),
    "no_recent_activity": MessageLookupByLibrary.simpleMessage(
      "لا يوجد نشاط حديث بعد",
    ),
    "no_recent_payouts": MessageLookupByLibrary.simpleMessage(
      "لا توجد مدفوعات حديثة",
    ),
    "no_recent_visits": MessageLookupByLibrary.simpleMessage(
      "لا توجد زيارات حديثة",
    ),
    "no_reviews_yet": MessageLookupByLibrary.simpleMessage(
      "لا توجد تقييمات للمرضى بعد",
    ),
    "no_routes_today": MessageLookupByLibrary.simpleMessage(
      "لا توجد زيارات مجدولة لهذا اليوم",
    ),
    "no_saved_locations": MessageLookupByLibrary.simpleMessage(
      "لا توجد مواقع محفوظة بعد.",
    ),
    "no_saved_locations_found": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على مواقع محفوظة",
    ),
    "no_services_available": MessageLookupByLibrary.simpleMessage(
      "لا توجد خدمات متاحة",
    ),
    "no_services_moment": MessageLookupByLibrary.simpleMessage(
      "لا توجد خدمات متاحة في الوقت الحالي",
    ),
    "no_slots_available": MessageLookupByLibrary.simpleMessage(
      "لا توجد فترات متاحة لهذا اليوم",
    ),
    "no_specific_notes": MessageLookupByLibrary.simpleMessage(
      "لا توجد ملاحظات محددة لهذه الزيارة.",
    ),
    "no_stops_for_filter": MessageLookupByLibrary.simpleMessage(
      "لا توجد زيارات مطابقة لهذا الفلتر",
    ),
    "no_visit_details": MessageLookupByLibrary.simpleMessage(
      "لا توجد تفاصيل متاحة للزيارة",
    ),
    "no_vitals_found": MessageLookupByLibrary.simpleMessage(
      "لم يتم تسجيل أي علامات حيوية بعد.",
    ),
    "no_waiting_patients": MessageLookupByLibrary.simpleMessage(
      "لا يوجد مرضى بانتظار حاليًا",
    ),
    "noiseReductionFeatures": MessageLookupByLibrary.simpleMessage(
      "ميزات تقليل الضوضاء",
    ),
    "none_label": MessageLookupByLibrary.simpleMessage("لا يوجد"),
    "normalAd": MessageLookupByLibrary.simpleMessage("إعلان عادي"),
    "normal_label": MessageLookupByLibrary.simpleMessage("طبيعي"),
    "normal_priority": MessageLookupByLibrary.simpleMessage("عادي"),
    "not_available_from_backend": MessageLookupByLibrary.simpleMessage(
      "غير متاح بعد",
    ),
    "not_paid_yet": MessageLookupByLibrary.simpleMessage("لم يتم الدفع بعد"),
    "not_verified": MessageLookupByLibrary.simpleMessage(
      "الهوية غير متحقق منها",
    ),
    "notes_hint": MessageLookupByLibrary.simpleMessage(
      "ملاحظات سريرية اختيارية...",
    ),
    "notes_hint_family": MessageLookupByLibrary.simpleMessage(
      "اذكر أي حالات مزمنة أو أدوية...",
    ),
    "notes_label": MessageLookupByLibrary.simpleMessage("ملاحظات"),
    "notification": MessageLookupByLibrary.simpleMessage("تنبيه"),
    "notification_preferences_label": MessageLookupByLibrary.simpleMessage(
      "تفضيلات الإشعارات",
    ),
    "notifications": MessageLookupByLibrary.simpleMessage("التنبيهات"),
    "nurse": MessageLookupByLibrary.simpleMessage("ممرض"),
    "nurse_account_tab": MessageLookupByLibrary.simpleMessage("الحساب"),
    "nurse_away": m12,
    "nurse_clinical_tab": MessageLookupByLibrary.simpleMessage("السريري"),
    "nurse_credential_suffix": MessageLookupByLibrary.simpleMessage(
      "ممرضة مسجلة",
    ),
    "nurse_dashboard_active_visit": MessageLookupByLibrary.simpleMessage(
      "الزيارة النشطة",
    ),
    "nurse_dashboard_greeting": m13,
    "nurse_dashboard_tab": MessageLookupByLibrary.simpleMessage("لوحة التحكم"),
    "nurse_dashboard_title": MessageLookupByLibrary.simpleMessage(
      "لوحة تحكم الممرض",
    ),
    "nurse_dashboard_todays_routes": MessageLookupByLibrary.simpleMessage(
      "مسارات اليوم",
    ),
    "nurse_dashboard_waiting_patients": MessageLookupByLibrary.simpleMessage(
      "المرضى المنتظرون",
    ),
    "nurse_routes_tab": MessageLookupByLibrary.simpleMessage("المسارات"),
    "nurse_visit": MessageLookupByLibrary.simpleMessage("زيارة ممرض"),
    "nurse_visits_tab": MessageLookupByLibrary.simpleMessage("الزيارات"),
    "objective_caps": MessageLookupByLibrary.simpleMessage("الفحص الموضوعي"),
    "officeAddress": MessageLookupByLibrary.simpleMessage(
      "عنوان الشركة العقارية",
    ),
    "officeName": MessageLookupByLibrary.simpleMessage("اسم الشركة العقارية"),
    "official_doc": MessageLookupByLibrary.simpleMessage("وثيقة رسمية"),
    "offline": MessageLookupByLibrary.simpleMessage("غير متصل"),
    "offline_caps": MessageLookupByLibrary.simpleMessage("غير متصل"),
    "oldPassword": MessageLookupByLibrary.simpleMessage("كلمة المرور القديمة"),
    "on_call_caps": MessageLookupByLibrary.simpleMessage("تحت الطلب"),
    "on_call_label": MessageLookupByLibrary.simpleMessage("تحت الطلب"),
    "on_site_service": MessageLookupByLibrary.simpleMessage("خدمات في موقعك"),
    "on_the_way": MessageLookupByLibrary.simpleMessage("في الطريق"),
    "on_time_rate_label": MessageLookupByLibrary.simpleMessage(
      "معدل الالتزام بالوقت",
    ),
    "online_consultation_label": MessageLookupByLibrary.simpleMessage(
      "استشارة عن بُعد",
    ),
    "online_now": MessageLookupByLibrary.simpleMessage("متصل الآن"),
    "open_maps": MessageLookupByLibrary.simpleMessage("فتح الخرائط"),
    "open_maps_button": MessageLookupByLibrary.simpleMessage("فتح الخرائط"),
    "optimize_label": MessageLookupByLibrary.simpleMessage("تحسين"),
    "orContinueWith": MessageLookupByLibrary.simpleMessage(
      "أو المتابعة باستخدام",
    ),
    "or_continue_with": MessageLookupByLibrary.simpleMessage(
      "أو المتابعة باستخدام",
    ),
    "or_label": MessageLookupByLibrary.simpleMessage("أو"),
    "order_accepted": MessageLookupByLibrary.simpleMessage(
      "تم قبول توصيل الطلب",
    ),
    "order_code": MessageLookupByLibrary.simpleMessage("رقم الطلب"),
    "order_delivered": MessageLookupByLibrary.simpleMessage("تم توصيل الطلب"),
    "order_details": MessageLookupByLibrary.simpleMessage("تفاصيل الطلب"),
    "order_pending": MessageLookupByLibrary.simpleMessage("جاري تجهيز الطلب"),
    "order_priority": MessageLookupByLibrary.simpleMessage("أولوية الطلب"),
    "order_ready": MessageLookupByLibrary.simpleMessage("طلبك جاهز للتوصيل"),
    "orders": MessageLookupByLibrary.simpleMessage("الطلبات"),
    "orthopedist": MessageLookupByLibrary.simpleMessage("طبيب عظام"),
    "other": MessageLookupByLibrary.simpleMessage("أخرى"),
    "other_observations": MessageLookupByLibrary.simpleMessage("ملاحظات أخرى"),
    "others": MessageLookupByLibrary.simpleMessage("أخرى"),
    "otpIsSendTo": m14,
    "otpMustBe6Digits": MessageLookupByLibrary.simpleMessage(
      "عليك ادخال 6 أرقام",
    ),
    "otpResentSuccessfully": MessageLookupByLibrary.simpleMessage(
      "تم ارسال الكود مرة أخري",
    ),
    "otp_enter": MessageLookupByLibrary.simpleMessage("ادخل رمز التحقق"),
    "outcome_complete": MessageLookupByLibrary.simpleMessage("مكتملة"),
    "outcome_incomplete": MessageLookupByLibrary.simpleMessage("غير مكتملة"),
    "outdoorSeating": MessageLookupByLibrary.simpleMessage("منطقة جلوس خارجية"),
    "oxygen_sat_label": MessageLookupByLibrary.simpleMessage("تشبع الأكسجين"),
    "oxygen_sat_short": MessageLookupByLibrary.simpleMessage("تشبع الأكسجين"),
    "oxygen_saturation_label": MessageLookupByLibrary.simpleMessage(
      "تشبع الأكسجين",
    ),
    "packages": MessageLookupByLibrary.simpleMessage("الباقات"),
    "paid": MessageLookupByLibrary.simpleMessage("مدفوع"),
    "paid_status": MessageLookupByLibrary.simpleMessage("تم الدفع"),
    "pain_hint": MessageLookupByLibrary.simpleMessage(
      "0 (لا ألم) – 10 (أشد ألم)",
    ),
    "pain_label": MessageLookupByLibrary.simpleMessage("مستوى الألم"),
    "pain_level_label": MessageLookupByLibrary.simpleMessage("مستوى الألم"),
    "pain_score_label": MessageLookupByLibrary.simpleMessage("درجة الألم"),
    "pain_score_required": MessageLookupByLibrary.simpleMessage(
      "الرجاء اختيار درجة الألم",
    ),
    "parking": MessageLookupByLibrary.simpleMessage(
      "موقف سيارات (مرآب، ممر خاص، مغطى)",
    ),
    "parkingLot": MessageLookupByLibrary.simpleMessage("موقف سيارات"),
    "password": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "passwordConfirmation": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور",
    ),
    "passwordMustBeAtLeast8Characters": MessageLookupByLibrary.simpleMessage(
      "يجب أن تكون كلمة المرور مكونة من 8 أحرف على الأقل",
    ),
    "password_label": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "password_min_length": MessageLookupByLibrary.simpleMessage(
      "يجب أن تتكون كلمة المرور من 8 أحرف على الأقل",
    ),
    "password_must_be_at_least_8_characters":
        MessageLookupByLibrary.simpleMessage(
          "يجب أن تكون كلمة المرور 8 أحرف على الأقل",
        ),
    "password_reset_success_desc": MessageLookupByLibrary.simpleMessage(
      "تم تحديث كلمة مرورك. يمكنك الآن تسجيل الدخول إلى حسابك باستخدام بيانات الاعتماد الجديدة.",
    ),
    "password_reset_success_title": MessageLookupByLibrary.simpleMessage(
      "تم إعادة تعيين كلمة المرور بنجاح!",
    ),
    "password_strength_label": MessageLookupByLibrary.simpleMessage(
      "قوة كلمة المرور",
    ),
    "password_strength_medium": MessageLookupByLibrary.simpleMessage("متوسطة"),
    "password_strength_strong": MessageLookupByLibrary.simpleMessage("قوية"),
    "password_strength_weak": MessageLookupByLibrary.simpleMessage("ضعيفة"),
    "passwordsDoNotMatch": MessageLookupByLibrary.simpleMessage(
      "كلمات المرور غير متطابقة",
    ),
    "passwordsDoesNotMatch": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور غير متطابقة",
    ),
    "passwordsMatch": MessageLookupByLibrary.simpleMessage(
      "كلمات المرور يتطابقان",
    ),
    "passwords_do_not_match": MessageLookupByLibrary.simpleMessage(
      "كلمتا المرور غير متطابقتين",
    ),
    "passwords_dont_match": MessageLookupByLibrary.simpleMessage(
      "كلمات المرور غير متطابقة",
    ),
    "past": MessageLookupByLibrary.simpleMessage("السابقة"),
    "past_appointments": MessageLookupByLibrary.simpleMessage(
      "المواعيد السابقة",
    ),
    "past_bookings": MessageLookupByLibrary.simpleMessage("حجوزات سابقة"),
    "patient": MessageLookupByLibrary.simpleMessage("مريض"),
    "patient_address_caps": MessageLookupByLibrary.simpleMessage(
      "عنوان المريض",
    ),
    "patient_address_label": MessageLookupByLibrary.simpleMessage(
      "عنوان المريض",
    ),
    "patient_assessment": MessageLookupByLibrary.simpleMessage("تقييم المريض"),
    "patient_documentation": MessageLookupByLibrary.simpleMessage(
      "توثيق المريض",
    ),
    "patient_feedback": MessageLookupByLibrary.simpleMessage("آراء المرضى"),
    "patient_file_label": MessageLookupByLibrary.simpleMessage("ملف المريض"),
    "patient_files_label": MessageLookupByLibrary.simpleMessage("ملفات المرضى"),
    "patient_info_label": MessageLookupByLibrary.simpleMessage(
      "معلومات المريض",
    ),
    "patient_information_label": MessageLookupByLibrary.simpleMessage(
      "معلومات المريض",
    ),
    "patient_information_title": MessageLookupByLibrary.simpleMessage(
      "معلومات المريض",
    ),
    "patient_label": MessageLookupByLibrary.simpleMessage("المريض"),
    "patient_not_home": MessageLookupByLibrary.simpleMessage(
      "المريض ليس في المنزل",
    ),
    "patient_profile_title": MessageLookupByLibrary.simpleMessage("ملف المريض"),
    "patient_rating_label": MessageLookupByLibrary.simpleMessage(
      "تقييم المرضى",
    ),
    "patient_reaction_log": MessageLookupByLibrary.simpleMessage(
      "سجل استجابة المريض",
    ),
    "patient_verification": MessageLookupByLibrary.simpleMessage(
      "التحقق من المريض",
    ),
    "patient_verification_title": MessageLookupByLibrary.simpleMessage(
      "التحقق من المريض",
    ),
    "patient_verified_success": MessageLookupByLibrary.simpleMessage(
      "تم التحقق من المريض بنجاح",
    ),
    "patient_vitals": MessageLookupByLibrary.simpleMessage(
      "العلامات الحيوية للمريض",
    ),
    "patients": MessageLookupByLibrary.simpleMessage("المرضى"),
    "patients_label": MessageLookupByLibrary.simpleMessage("المرضى"),
    "patients_title": MessageLookupByLibrary.simpleMessage("المرضى"),
    "patients_waiting_count": MessageLookupByLibrary.simpleMessage(
      "مريضًا بالانتظار",
    ),
    "pay_now": MessageLookupByLibrary.simpleMessage("ادفع الآن"),
    "payment_back_to_home": MessageLookupByLibrary.simpleMessage(
      "العودة للرئيسية",
    ),
    "payment_booked_on": m15,
    "payment_booking_ref": m16,
    "payment_booking_summary": MessageLookupByLibrary.simpleMessage(
      "ملخص الحجز",
    ),
    "payment_contact_support": MessageLookupByLibrary.simpleMessage(
      "تواصل مع الدعم",
    ),
    "payment_details": MessageLookupByLibrary.simpleMessage("تفاصيل الدفع"),
    "payment_dispatch_label": MessageLookupByLibrary.simpleMessage("الإرسال"),
    "payment_history_label": MessageLookupByLibrary.simpleMessage(
      "سجل المدفوعات",
    ),
    "payment_info": MessageLookupByLibrary.simpleMessage("معلومات الدفع"),
    "payment_label": MessageLookupByLibrary.simpleMessage("الدفع"),
    "payment_method": MessageLookupByLibrary.simpleMessage("طريقة الدفع"),
    "payment_method_label": MessageLookupByLibrary.simpleMessage("طريقة الدفع"),
    "payment_method_title": MessageLookupByLibrary.simpleMessage("طريقة الدفع"),
    "payment_questions_booking": MessageLookupByLibrary.simpleMessage(
      "هل لديك أسئلة حول حجزك؟",
    ),
    "payment_status": MessageLookupByLibrary.simpleMessage("حالة الدفع"),
    "payment_status_label": MessageLookupByLibrary.simpleMessage("حالة الدفع"),
    "payment_success": MessageLookupByLibrary.simpleMessage(
      "تمت عملية الدفع بنجاح",
    ),
    "payment_success_subtitle": MessageLookupByLibrary.simpleMessage(
      "تم استلام طلبك",
    ),
    "payment_success_title": MessageLookupByLibrary.simpleMessage(
      "تم الحجز بنجاح",
    ),
    "payment_total_amount_label": MessageLookupByLibrary.simpleMessage(
      "المبلغ الإجمالي",
    ),
    "payment_view_my_bookings": MessageLookupByLibrary.simpleMessage(
      "عرض حجوزاتي",
    ),
    "payout_processing_note": MessageLookupByLibrary.simpleMessage(
      "عادةً ما تتم معالجة عمليات السحب خلال 2-3 أيام عمل حسب سياسة البنك.",
    ),
    "payout_requested": MessageLookupByLibrary.simpleMessage("تم طلب السحب"),
    "payout_requested_desc": MessageLookupByLibrary.simpleMessage(
      "جاري معالجة أموالك وستكون متاحة قريباً.",
    ),
    "payout_to_bank": MessageLookupByLibrary.simpleMessage("تحويل إلى البنك"),
    "pending": MessageLookupByLibrary.simpleMessage("قيد المراجعة"),
    "pending_badge": MessageLookupByLibrary.simpleMessage("قيد الانتظار"),
    "pending_label": MessageLookupByLibrary.simpleMessage("قيد الانتظار"),
    "pending_payout_label": MessageLookupByLibrary.simpleMessage(
      "قيد الانتظار",
    ),
    "pending_reports_label": MessageLookupByLibrary.simpleMessage(
      "تقارير معلقة",
    ),
    "pending_verification": MessageLookupByLibrary.simpleMessage(
      "التحقق قيد الانتظار",
    ),
    "pending_verification_desc": MessageLookupByLibrary.simpleMessage(
      "يتم حالياً مراجعة هويتك من قبل فريقنا",
    ),
    "perMonth": MessageLookupByLibrary.simpleMessage("شهريًا"),
    "personalAccount": MessageLookupByLibrary.simpleMessage("الحساب شخصي"),
    "personal_details": MessageLookupByLibrary.simpleMessage(
      "التفاصيل الشخصية",
    ),
    "personal_details_description": MessageLookupByLibrary.simpleMessage(
      "ساعدنا في تقديم رعاية أفضل من خلال استكمال ملفك الصحي. تبقى هذه المعلومات سرية تماماً.",
    ),
    "personal_details_title": MessageLookupByLibrary.simpleMessage(
      "التفاصيل الشخصية",
    ),
    "personal_info": MessageLookupByLibrary.simpleMessage("المعلومات الشخصية"),
    "personal_info_subtitle": MessageLookupByLibrary.simpleMessage(
      "الاسم، البريد الإلكتروني، الهاتف",
    ),
    "personalization_desc": MessageLookupByLibrary.simpleMessage(
      "لتخصيص المحتوى والتوصيات بناءً على تفضيلاتك.",
    ),
    "personalization_title": MessageLookupByLibrary.simpleMessage("التخصيص"),
    "petFriendlyFeatures": MessageLookupByLibrary.simpleMessage(
      "ميزات مناسبة للحيوانات الأليفة",
    ),
    "phone": MessageLookupByLibrary.simpleMessage("الرقم"),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("رقم الهاتف"),
    "phoneNumberAlreadyRegistered": MessageLookupByLibrary.simpleMessage(
      "رقم الجوال مسجل بالفعل",
    ),
    "phone_hint": MessageLookupByLibrary.simpleMessage("+201000000000"),
    "phone_label": MessageLookupByLibrary.simpleMessage("الهاتف"),
    "phone_number_hint": MessageLookupByLibrary.simpleMessage("+201000000000"),
    "phone_number_label": MessageLookupByLibrary.simpleMessage("رقم الهاتف"),
    "photo_id_check": MessageLookupByLibrary.simpleMessage("التحقق من الهوية"),
    "photo_id_check_desc": MessageLookupByLibrary.simpleMessage(
      "يرجى التحقق من هوية المريض باستخدام هوية صادرة عن جهة حكومية.",
    ),
    "photo_id_check_title": MessageLookupByLibrary.simpleMessage(
      "التحقق من الهوية",
    ),
    "physical_examination": MessageLookupByLibrary.simpleMessage(
      "الفحص البدني",
    ),
    "physical_examination_hint": MessageLookupByLibrary.simpleMessage(
      "الفحص البدني",
    ),
    "physical_therapy": MessageLookupByLibrary.simpleMessage("علاج طبيعي"),
    "pinIsIncorrect": MessageLookupByLibrary.simpleMessage("الرمز غير صحيح"),
    "pinterest": MessageLookupByLibrary.simpleMessage("بينترست"),
    "plan_caps": MessageLookupByLibrary.simpleMessage("الخطة"),
    "plan_of_care_update": MessageLookupByLibrary.simpleMessage(
      "تحديث خطة الرعاية",
    ),
    "plan_of_care_update_desc": MessageLookupByLibrary.simpleMessage(
      "يتطلب توقيعًا",
    ),
    "platinum": MessageLookupByLibrary.simpleMessage("بلاتينيوم"),
    "playground": MessageLookupByLibrary.simpleMessage("ملعب"),
    "pleaseAcceptTheTermsAndConditions": MessageLookupByLibrary.simpleMessage(
      "الرجاء قبول الشروط والأحكام",
    ),
    "pleaseConfirmYourNewPassword": MessageLookupByLibrary.simpleMessage(
      "يرجى تأكيد كلمة المرور الجديدة",
    ),
    "pleaseConfirmYourPassword": MessageLookupByLibrary.simpleMessage(
      "يرجى تأكيد كلمة المرور",
    ),
    "pleaseEnterAValidEmail": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال بريد إلكتروني صالح",
    ),
    "pleaseEnterAValidPassword": MessageLookupByLibrary.simpleMessage(
      "الرجاء ادخال كلمة مرور صحيحة",
    ),
    "pleaseEnterAValidPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال رقم هاتف صالح",
    ),
    "pleaseEnterOtp": MessageLookupByLibrary.simpleMessage(
      "من فضلك ادخل الكود",
    ),
    "pleaseEnterTheActivationCode": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال رمز التفعيل",
    ),
    "pleaseEnterYourConfirmPassword": MessageLookupByLibrary.simpleMessage(
      "الرجاء ادخال تاكيد كلمة المرور",
    ),
    "pleaseEnterYourEmail": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال بريدك الإلكتروني",
    ),
    "pleaseEnterYourFirstName": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال اسمك الأول",
    ),
    "pleaseEnterYourLastName": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال اسم الاخير",
    ),
    "pleaseEnterYourName": MessageLookupByLibrary.simpleMessage(
      "الرجاء ادخال الاسم",
    ),
    "pleaseEnterYourNewPassword": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال كلمة المرور الجديدة",
    ),
    "pleaseEnterYourOldPassword": MessageLookupByLibrary.simpleMessage(
      "الرجاء ادخال كلمة المرور القديمة",
    ),
    "pleaseEnterYourPassword": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال كلمة المرور الخاصة بك",
    ),
    "pleaseEnterYourPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال رقم هاتفك",
    ),
    "pleaseSelectYourLocationFirst": MessageLookupByLibrary.simpleMessage(
      "الرجاء تحديد موقعك اولا",
    ),
    "please_confirm_password": MessageLookupByLibrary.simpleMessage(
      "يرجى تأكيد كلمة المرور",
    ),
    "please_enter_email": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال بريدك الإلكتروني",
    ),
    "please_enter_id_number": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال رقم الهوية",
    ),
    "please_enter_message": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال رسالة",
    ),
    "please_enter_name": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال اسمك",
    ),
    "please_enter_password": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال كلمة المرور",
    ),
    "please_enter_phone": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال رقم هاتفك",
    ),
    "please_enter_valid_email": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال بريد إلكتروني صالح",
    ),
    "please_fill_required_fields": MessageLookupByLibrary.simpleMessage(
      "يرجى تعبئة جميع الحقول المطلوبة قبل المتابعة",
    ),
    "please_select_doctor": MessageLookupByLibrary.simpleMessage(
      "الرجاء اختيار طبيب",
    ),
    "please_select_document": MessageLookupByLibrary.simpleMessage(
      "يرجى تحديد ملف وثيقة أولاً",
    ),
    "please_select_saved_location": MessageLookupByLibrary.simpleMessage(
      "يرجى تحديد موقع محفوظ للمتابعة",
    ),
    "please_specify_hint": MessageLookupByLibrary.simpleMessage("يرجى التحديد"),
    "policy_number_label": MessageLookupByLibrary.simpleMessage("رقم البوليصة"),
    "policy_questions": MessageLookupByLibrary.simpleMessage(
      "هل لديك أسئلة حول هذه السياسة؟",
    ),
    "postCode": MessageLookupByLibrary.simpleMessage("الرمز بريدي"),
    "preferences": MessageLookupByLibrary.simpleMessage("التفضيلات"),
    "preparing_your_call": MessageLookupByLibrary.simpleMessage(
      "جارٍ تجهيز المكالمة...",
    ),
    "prescribed": MessageLookupByLibrary.simpleMessage("موصوف"),
    "prescribed_medications_label": MessageLookupByLibrary.simpleMessage(
      "الأدوية الموصوفة",
    ),
    "prescription": MessageLookupByLibrary.simpleMessage("وصفة طبية"),
    "previous_orders": MessageLookupByLibrary.simpleMessage("الطلبات السابقه"),
    "price": MessageLookupByLibrary.simpleMessage("السعر"),
    "priceMustBeAdded": MessageLookupByLibrary.simpleMessage("يجب إضافة السعر"),
    "pricePerMonth": m17,
    "price_breakdown_header": MessageLookupByLibrary.simpleMessage(
      "تفاصيل السعر",
    ),
    "price_label": MessageLookupByLibrary.simpleMessage("السعر"),
    "primary": MessageLookupByLibrary.simpleMessage("رئيسي"),
    "primary_address": MessageLookupByLibrary.simpleMessage("العنوان الرئيسي"),
    "primary_reason_for_outcome": MessageLookupByLibrary.simpleMessage(
      "السبب الرئيسي للنتيجة",
    ),
    "print_plan": MessageLookupByLibrary.simpleMessage("طباعة الخطة"),
    "priority_actions": MessageLookupByLibrary.simpleMessage(
      "إجراءات ذات أولوية",
    ),
    "priority_alerts_center": MessageLookupByLibrary.simpleMessage(
      "مركز التنبيهات ذات الأولوية",
    ),
    "priority_alerts_desc": MessageLookupByLibrary.simpleMessage(
      "إشراف تشغيلي مركزي وتصعيدات حرجة للمرضى للاستجابة الفورية.",
    ),
    "priority_assignment_caps": MessageLookupByLibrary.simpleMessage(
      "تعيين ذو أولوية",
    ),
    "priority_assignment_suffix": MessageLookupByLibrary.simpleMessage(
      " تكليف عالي الأولوية",
    ),
    "priority_level": MessageLookupByLibrary.simpleMessage("مستوى الأولوية"),
    "priority_level_caps": MessageLookupByLibrary.simpleMessage(
      "مستوى الأولوية",
    ),
    "privacyAndCondition": MessageLookupByLibrary.simpleMessage(
      "سياساتنا وشروطنا",
    ),
    "privacy_data": MessageLookupByLibrary.simpleMessage("الخصوصية والبيانات"),
    "privacy_desc": MessageLookupByLibrary.simpleMessage(
      "نحن نقدر الثقة التي تضعها فينا عندما تشارك بياناتك الشخصية. توضح هذه السياسة كيف نجمع ونستخدم ونحمي معلوماتك عبر خدماتنا.",
    ),
    "privacy_matters": MessageLookupByLibrary.simpleMessage("خصوصيتك تهمنا"),
    "privacy_policy": MessageLookupByLibrary.simpleMessage("سياسة الخصوصية"),
    "privacy_policy_description": MessageLookupByLibrary.simpleMessage(
      "في \"تاسكورا بروفايدر\"، نحترم خصوصيتك ونسعى لحماية جميع بياناتك الشخصية. يتم جمع البيانات الضرورية فقط لتقديم وتحسين تجربة الاستخدام، مثل الاسم، رقم الهاتف، والموقع. لا تتم مشاركة معلوماتك مع أي طرف ثالث خارج نطاق تقديم الخدمة، ويتم تخزينها باستخدام أنظمة أمان متقدمة. باستخدامك للتطبيق، فإنك توافق على سياسة الخصوصية هذه، ونلتزم بإشعارك بأي تغييرات مستقبلية على السياسات.",
    ),
    "privacy_policy_title": MessageLookupByLibrary.simpleMessage(
      "سياسة الخصوصية",
    ),
    "privacy_security_content": MessageLookupByLibrary.simpleMessage(
      "خصوصيتك مهمة بالنسبة لنا. نحن نستخدم تشفيراً قياسياً لحماية بياناتك. باستخدام هذه الخدمة، فإنك توافق على ممارسات جمع البيانات الخاصة بنا كما هو موضح في سياسة الخصوصية الخاصة بنا.",
    ),
    "privacy_security_title": MessageLookupByLibrary.simpleMessage(
      "الخصوصية وأمن البيانات",
    ),
    "privateBeachAccess": MessageLookupByLibrary.simpleMessage(
      "وصول خاص إلى الشاطئ",
    ),
    "processed_caps": MessageLookupByLibrary.simpleMessage("تمت المعالجة"),
    "processed_label": MessageLookupByLibrary.simpleMessage("تمت المعالجة"),
    "processed_label_caps": MessageLookupByLibrary.simpleMessage(
      "تمت المعالجة",
    ),
    "processing_fee": MessageLookupByLibrary.simpleMessage(
      "رسوم المعالجة (1.5%)",
    ),
    "processing_request_caps": MessageLookupByLibrary.simpleMessage(
      "جارٍ معالجة الطلب",
    ),
    "products": MessageLookupByLibrary.simpleMessage("المنتجات"),
    "professional_credentials": MessageLookupByLibrary.simpleMessage(
      "المؤهلات المهنية",
    ),
    "professional_info_label": MessageLookupByLibrary.simpleMessage(
      "المعلومات المهنية",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("الحساب"),
    "profile_setup": MessageLookupByLibrary.simpleMessage("إعداد الملف الشخصي"),
    "profile_setup_title": MessageLookupByLibrary.simpleMessage(
      "إعداد الملف الشخصي",
    ),
    "profile_updated_success": MessageLookupByLibrary.simpleMessage(
      "تم تحديث الملف الشخصي بنجاح!",
    ),
    "profile_updated_successfully": MessageLookupByLibrary.simpleMessage(
      "تم تحديث الملف الشخصي بنجاح!",
    ),
    "progress_label": MessageLookupByLibrary.simpleMessage("التقدم"),
    "propertyDescription": MessageLookupByLibrary.simpleMessage("وصف العقار"),
    "propertyDescriptionMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "يجب إضافة وصف العقار",
    ),
    "propertyDetails": MessageLookupByLibrary.simpleMessage("تفاصيل العقار"),
    "propertyImages": MessageLookupByLibrary.simpleMessage("صور العقار"),
    "propertyImagesMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "يجب إضافة صور العقار",
    ),
    "propertyType": MessageLookupByLibrary.simpleMessage("نوع العقار"),
    "provide_reason": MessageLookupByLibrary.simpleMessage(
      "يرجى تقديم سبب للزيارة",
    ),
    "provider": MessageLookupByLibrary.simpleMessage("مقدم رعاية"),
    "provider_digital_signature": MessageLookupByLibrary.simpleMessage(
      "التوقيع الرقمي لمقدم الرعاية",
    ),
    "provider_quality_score": MessageLookupByLibrary.simpleMessage(
      "جودة أداء مقدم الرعاية",
    ),
    "provider_status_caps": MessageLookupByLibrary.simpleMessage(
      "حالة مقدم الرعاية",
    ),
    "proximityToHospitals": MessageLookupByLibrary.simpleMessage(
      "القرب من المستشفيات",
    ),
    "proximityToParks": MessageLookupByLibrary.simpleMessage(
      "القرب من الحدائق",
    ),
    "proximityToPublicTransport": MessageLookupByLibrary.simpleMessage(
      "القرب من وسائل النقل العام",
    ),
    "proximityToSchools": MessageLookupByLibrary.simpleMessage(
      "القرب من المدارس",
    ),
    "proximityToShoppingCenters": MessageLookupByLibrary.simpleMessage(
      "القرب من مراكز التسوق",
    ),
    "publicAuctions": MessageLookupByLibrary.simpleMessage("المزادات العلنية"),
    "quantity": MessageLookupByLibrary.simpleMessage("الكمية"),
    "quarterly_caps": MessageLookupByLibrary.simpleMessage("ربع سنوي"),
    "quick_book": MessageLookupByLibrary.simpleMessage("حجز سريع"),
    "radiology_consent_note": MessageLookupByLibrary.simpleMessage(
      "بإرسال هذا الطلب، فإنك تؤكد الضرورة السريرية وأنه تم الحصول على موافقة المريض المناسبة لهذا الإجراء الإشعاعي.",
    ),
    "rate_experience": MessageLookupByLibrary.simpleMessage("قيم تجربتك"),
    "rating": m18,
    "ratings": MessageLookupByLibrary.simpleMessage("تقييمات"),
    "ratings_count": m19,
    "reaction_desc_label": MessageLookupByLibrary.simpleMessage("وصف رد الفعل"),
    "reaction_label": MessageLookupByLibrary.simpleMessage("رد الفعل: "),
    "reaction_not_specified": MessageLookupByLibrary.simpleMessage(
      "رد الفعل غير محدد",
    ),
    "read_latest_article": MessageLookupByLibrary.simpleMessage(
      "اقرأ أحدث مقال",
    ),
    "readyToExplore": MessageLookupByLibrary.simpleMessage(
      "هل أنت مستعد للاستكشاف؟",
    ),
    "ready_for_check_in": MessageLookupByLibrary.simpleMessage(
      "جاهز لتسجيل الوصول",
    ),
    "realEstateOffices": MessageLookupByLibrary.simpleMessage("مكاتب عقارية"),
    "realEstates": MessageLookupByLibrary.simpleMessage("العقارات"),
    "realStateOffices": MessageLookupByLibrary.simpleMessage(
      "المكاتب العقارية",
    ),
    "reason_for_scan": MessageLookupByLibrary.simpleMessage(
      "سبب الفحص / ملاحظات",
    ),
    "reason_for_visit": MessageLookupByLibrary.simpleMessage(
      "سبب الزيارة (ملاحظات)",
    ),
    "reason_medical_emergency": MessageLookupByLibrary.simpleMessage(
      "حالة طبية طارئة",
    ),
    "reason_patient_not_home": MessageLookupByLibrary.simpleMessage(
      "المريض ليس في المنزل",
    ),
    "reason_safety_concern": MessageLookupByLibrary.simpleMessage(
      "مخاوف أمنية",
    ),
    "reasoning_label": MessageLookupByLibrary.simpleMessage("التبرير"),
    "recent_activity_caps": MessageLookupByLibrary.simpleMessage(
      "النشاط الأخير",
    ),
    "recent_activity_label": MessageLookupByLibrary.simpleMessage(
      "النشاط الأخير",
    ),
    "recent_activity_title": MessageLookupByLibrary.simpleMessage(
      "النشاط الأخير",
    ),
    "recent_documents": MessageLookupByLibrary.simpleMessage(
      "المستندات الأخيرة",
    ),
    "recent_history": MessageLookupByLibrary.simpleMessage("السجل الأخير"),
    "recent_lab_results": MessageLookupByLibrary.simpleMessage(
      "نتائج التحاليل الأخيرة",
    ),
    "recent_payouts": MessageLookupByLibrary.simpleMessage(
      "عمليات السحب الأخيرة",
    ),
    "recent_reviews": MessageLookupByLibrary.simpleMessage("المراجعات الأخيرة"),
    "recent_reviews_label": MessageLookupByLibrary.simpleMessage(
      "التقييمات الأخيرة",
    ),
    "recent_visits": MessageLookupByLibrary.simpleMessage("الزيارات الأخيرة"),
    "recent_visits_label": MessageLookupByLibrary.simpleMessage(
      "الزيارات الأخيرة",
    ),
    "receptionArea": MessageLookupByLibrary.simpleMessage("منطقة استقبال"),
    "record_vitals": MessageLookupByLibrary.simpleMessage(
      "تسجيل العلامات الحيوية",
    ),
    "record_vitals_label": MessageLookupByLibrary.simpleMessage(
      "تسجيل العلامات الحيوية",
    ),
    "recorded_at": MessageLookupByLibrary.simpleMessage("وقت التسجيل"),
    "recorded_label": MessageLookupByLibrary.simpleMessage("تم التسجيل"),
    "recyclingServices": MessageLookupByLibrary.simpleMessage(
      "خدمات إعادة التدوير",
    ),
    "redeem_label": MessageLookupByLibrary.simpleMessage("استبدال"),
    "referral_code_copied": MessageLookupByLibrary.simpleMessage(
      "تم نسخ كود الإحالة!",
    ),
    "referral_code_label": MessageLookupByLibrary.simpleMessage(
      "كود الإحالة الخاص بك",
    ),
    "region": MessageLookupByLibrary.simpleMessage("المنطقة"),
    "register": MessageLookupByLibrary.simpleMessage("تسجيل"),
    "registerAccount": MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
    "registerAsOffice": MessageLookupByLibrary.simpleMessage("شركة عقارية"),
    "registerAsUser": MessageLookupByLibrary.simpleMessage("مستخدم"),
    "register_account": MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
    "register_complete_later_hint": MessageLookupByLibrary.simpleMessage(
      "يمكنك إكمال هذا لاحقاً من الإعدادات ← المعلومات الشخصية.",
    ),
    "register_location_payment_subtitle": MessageLookupByLibrary.simpleMessage(
      "ساعدنا في الوصول إليك للزيارات المنزلية واحفظ طريقة الدفع المفضلة لديك.",
    ),
    "register_location_payment_title": MessageLookupByLibrary.simpleMessage(
      "العنوان وطريقة الدفع",
    ),
    "registrationByPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "التسجيل باستخدام رقم الجوال",
    ),
    "rejected": MessageLookupByLibrary.simpleMessage("مرفوض"),
    "relationship_aunt": MessageLookupByLibrary.simpleMessage("عمة/خالة"),
    "relationship_brother": MessageLookupByLibrary.simpleMessage("أخ"),
    "relationship_child": MessageLookupByLibrary.simpleMessage("طفل"),
    "relationship_cousin": MessageLookupByLibrary.simpleMessage(
      "ابن/ابنة العم/الخال",
    ),
    "relationship_daughter": MessageLookupByLibrary.simpleMessage("ابنة"),
    "relationship_father": MessageLookupByLibrary.simpleMessage("أب"),
    "relationship_grandchild": MessageLookupByLibrary.simpleMessage(
      "حفيد/حفيدة",
    ),
    "relationship_granddaughter": MessageLookupByLibrary.simpleMessage("حفيدة"),
    "relationship_grandfather": MessageLookupByLibrary.simpleMessage("جد"),
    "relationship_grandmother": MessageLookupByLibrary.simpleMessage("جدة"),
    "relationship_grandparent": MessageLookupByLibrary.simpleMessage("جد/جدة"),
    "relationship_grandson": MessageLookupByLibrary.simpleMessage("حفيد"),
    "relationship_husband": MessageLookupByLibrary.simpleMessage("زوج"),
    "relationship_label": MessageLookupByLibrary.simpleMessage("صلة القرابة"),
    "relationship_mother": MessageLookupByLibrary.simpleMessage("أم"),
    "relationship_nephew": MessageLookupByLibrary.simpleMessage(
      "ابن الأخ/الأخت",
    ),
    "relationship_niece": MessageLookupByLibrary.simpleMessage(
      "ابنة الأخ/الأخت",
    ),
    "relationship_parent": MessageLookupByLibrary.simpleMessage("ولي أمر"),
    "relationship_sibling": MessageLookupByLibrary.simpleMessage("شقيق"),
    "relationship_sister": MessageLookupByLibrary.simpleMessage("أخت"),
    "relationship_son": MessageLookupByLibrary.simpleMessage("ابن"),
    "relationship_spouse": MessageLookupByLibrary.simpleMessage("شريك"),
    "relationship_uncle": MessageLookupByLibrary.simpleMessage("عم/خال"),
    "relationship_wife": MessageLookupByLibrary.simpleMessage("زوجة"),
    "remaining_label": MessageLookupByLibrary.simpleMessage("المتبقي"),
    "remaining_visits_label": MessageLookupByLibrary.simpleMessage(
      "الزيارات المتبقية",
    ),
    "rememberMe": MessageLookupByLibrary.simpleMessage("تذكرني"),
    "remember_me": MessageLookupByLibrary.simpleMessage("تذكرني"),
    "remember_password_q": MessageLookupByLibrary.simpleMessage(
      "هل تتذكر كلمة مرورك؟ ",
    ),
    "remove": MessageLookupByLibrary.simpleMessage("إزالة"),
    "remove_member": MessageLookupByLibrary.simpleMessage("إزالة الفرد"),
    "remove_member_confirm": m20,
    "rent": MessageLookupByLibrary.simpleMessage("إيجار"),
    "rentalPrice": MessageLookupByLibrary.simpleMessage("سعر الإيجار"),
    "report_description": MessageLookupByLibrary.simpleMessage(
      "قم بتوثيق النتائج وخطة العلاج الخاصة بك",
    ),
    "report_processed_success": MessageLookupByLibrary.simpleMessage(
      "تم إرسال تقرير زيارة المريض ومعالجته بنجاح.",
    ),
    "report_submitted_success": MessageLookupByLibrary.simpleMessage(
      "تم إرسال التقرير بنجاح",
    ),
    "request": MessageLookupByLibrary.simpleMessage("طلب"),
    "requestSchedule": MessageLookupByLibrary.simpleMessage("جدوله الطلب"),
    "request_details": MessageLookupByLibrary.simpleMessage("تفاصيل الطلب"),
    "request_export": MessageLookupByLibrary.simpleMessage(
      "طلب تصدير البيانات",
    ),
    "request_id_label": MessageLookupByLibrary.simpleMessage("رقم الطلب"),
    "request_lab_test": MessageLookupByLibrary.simpleMessage("طلب فحص مخبري"),
    "request_payout": MessageLookupByLibrary.simpleMessage("طلب سحب"),
    "request_radiology": MessageLookupByLibrary.simpleMessage("طلب أشعة"),
    "request_submitted_desc": MessageLookupByLibrary.simpleMessage(
      "تم إرسال طلبك الطبي وجارٍ معالجته من قبل فريقنا.",
    ),
    "request_submitted_successfully": MessageLookupByLibrary.simpleMessage(
      "تم إرسال الطلب بنجاح",
    ),
    "request_visit": MessageLookupByLibrary.simpleMessage("طلب زيارة"),
    "requested_amount": MessageLookupByLibrary.simpleMessage("المبلغ المطلوب"),
    "requested_status": MessageLookupByLibrary.simpleMessage("قيد الطلب"),
    "requests": MessageLookupByLibrary.simpleMessage("الطلبات"),
    "required_field": MessageLookupByLibrary.simpleMessage("مطلوب"),
    "resend": MessageLookupByLibrary.simpleMessage("اعادة الارسال؟"),
    "resendOtp": MessageLookupByLibrary.simpleMessage("اعادة الارسال؟"),
    "resend_code_prefix": MessageLookupByLibrary.simpleMessage(
      "إعادة إرسال الرمز خلال ",
    ),
    "reset_password": MessageLookupByLibrary.simpleMessage(
      "تعيين كلمة مرور جديدة",
    ),
    "respiratory_rate": MessageLookupByLibrary.simpleMessage("معدل التنفس"),
    "rest_recommendation_label": MessageLookupByLibrary.simpleMessage(
      "نصيحة الراحة",
    ),
    "restrooms": MessageLookupByLibrary.simpleMessage("دورات مياه"),
    "retake_label": MessageLookupByLibrary.simpleMessage("إعادة الالتقاط"),
    "retry": MessageLookupByLibrary.simpleMessage("إعادة المحاولة"),
    "return_to_execution": MessageLookupByLibrary.simpleMessage(
      "العودة إلى التنفيذ",
    ),
    "return_to_execution_button": MessageLookupByLibrary.simpleMessage(
      "العودة إلى التنفيذ",
    ),
    "review_booking": MessageLookupByLibrary.simpleMessage("تقييم الحجز"),
    "review_submitted": MessageLookupByLibrary.simpleMessage(
      "تم إرسال التقييم بنجاح",
    ),
    "reviews_count": m21,
    "role": MessageLookupByLibrary.simpleMessage("الدور"),
    "rooftopDeck": MessageLookupByLibrary.simpleMessage("سطح علوي"),
    "route_label": MessageLookupByLibrary.simpleMessage("الطريق"),
    "route_optimize_not_available": MessageLookupByLibrary.simpleMessage(
      "تحسين المسار غير متاح بعد",
    ),
    "route_progress_label": MessageLookupByLibrary.simpleMessage("تقدم المسار"),
    "routes_title": MessageLookupByLibrary.simpleMessage("مسار اليوم"),
    "routine_label": MessageLookupByLibrary.simpleMessage("روتيني"),
    "safety_concern": MessageLookupByLibrary.simpleMessage(
      "مخاوف تتعلق بالسلامة",
    ),
    "saled": MessageLookupByLibrary.simpleMessage("تم البيع"),
    "sat_short": MessageLookupByLibrary.simpleMessage("السبت"),
    "saunaSteamRoom": MessageLookupByLibrary.simpleMessage("ساونا / غرفة بخار"),
    "save_allergy_button": MessageLookupByLibrary.simpleMessage("حفظ الحساسية"),
    "save_as_draft": MessageLookupByLibrary.simpleMessage("حفظ كمسودة"),
    "save_changes": MessageLookupByLibrary.simpleMessage("حفظ التغييرات"),
    "save_changes_button": MessageLookupByLibrary.simpleMessage(
      "حفظ التغييرات",
    ),
    "save_draft": MessageLookupByLibrary.simpleMessage("حفظ كمسودة"),
    "save_label": MessageLookupByLibrary.simpleMessage("حفظ"),
    "save_location_btn": MessageLookupByLibrary.simpleMessage("حفظ الموقع"),
    "save_member": MessageLookupByLibrary.simpleMessage("حفظ الفرد"),
    "save_slot": MessageLookupByLibrary.simpleMessage("حفظ الفترة"),
    "save_vitals": MessageLookupByLibrary.simpleMessage("حفظ العلامات الحيوية"),
    "saved_locations": MessageLookupByLibrary.simpleMessage("المواقع المحفوظة"),
    "scan_id_required": MessageLookupByLibrary.simpleMessage(
      "يرجى مسح هوية المريض قبل المتابعة",
    ),
    "scan_id_with_camera": MessageLookupByLibrary.simpleMessage(
      "المسح بالكاميرا",
    ),
    "scan_meds_label": MessageLookupByLibrary.simpleMessage("مسح الأدوية"),
    "scan_patient_id": MessageLookupByLibrary.simpleMessage("مسح هوية المريض"),
    "schedule": MessageLookupByLibrary.simpleMessage("الجدول"),
    "schedule_home_visit_button": MessageLookupByLibrary.simpleMessage(
      "حفظ تفاصيل الزيارة",
    ),
    "schedule_home_visit_subtitle": MessageLookupByLibrary.simpleMessage(
      "أدخل التفاصيل أدناه لجدولة زيارة جديدة للمريض.",
    ),
    "schedule_home_visit_title": MessageLookupByLibrary.simpleMessage(
      "جدولة زيارة منزلية",
    ),
    "schedule_label": MessageLookupByLibrary.simpleMessage("الجدول"),
    "schedule_new_absence": MessageLookupByLibrary.simpleMessage(
      "جدولة غياب جديد",
    ),
    "schedule_order": MessageLookupByLibrary.simpleMessage("جدولة الطلب"),
    "schedule_visit": MessageLookupByLibrary.simpleMessage("جدولة الزيارة"),
    "scheduled_break_label": MessageLookupByLibrary.simpleMessage(
      "استراحة مجدولة",
    ),
    "scheduled_breaks": MessageLookupByLibrary.simpleMessage(
      "فترات الراحة المجدولة",
    ),
    "scheduled_caps": MessageLookupByLibrary.simpleMessage("مجدول"),
    "scheduled_for": MessageLookupByLibrary.simpleMessage("مقرر لـ"),
    "scheduled_for_label": MessageLookupByLibrary.simpleMessage("مجدول لـ"),
    "scheduled_label": MessageLookupByLibrary.simpleMessage("مجدول"),
    "scheduled_prefix": MessageLookupByLibrary.simpleMessage("موعد الزيارة"),
    "scheduled_status_label": MessageLookupByLibrary.simpleMessage("مجدولة"),
    "scribing_live": MessageLookupByLibrary.simpleMessage("تدوين مباشر..."),
    "scrollForMore": MessageLookupByLibrary.simpleMessage("اسحب للمزيد"),
    "search": MessageLookupByLibrary.simpleMessage("بحث"),
    "searchFor": MessageLookupByLibrary.simpleMessage("بحث عن..."),
    "searchNow": MessageLookupByLibrary.simpleMessage("ابحث الآن"),
    "search_location": MessageLookupByLibrary.simpleMessage("بحث"),
    "search_patient_case_hint": MessageLookupByLibrary.simpleMessage(
      "ابحث باسم المريض أو المعرف أو رقم الحالة...",
    ),
    "search_patients_hint": MessageLookupByLibrary.simpleMessage(
      "ابحث عن مرضى...",
    ),
    "search_records_label": MessageLookupByLibrary.simpleMessage(
      "البحث والسجلات",
    ),
    "second_step": MessageLookupByLibrary.simpleMessage("خطوه 2"),
    "seconds": MessageLookupByLibrary.simpleMessage("ثواني"),
    "secure_encrypted": MessageLookupByLibrary.simpleMessage("آمن ومشفّر"),
    "secure_encrypted_badge": MessageLookupByLibrary.simpleMessage("آمن ومشفر"),
    "secure_pay_badge": MessageLookupByLibrary.simpleMessage("دفع آمن"),
    "secure_payment": MessageLookupByLibrary.simpleMessage("الدفع الامن"),
    "security": MessageLookupByLibrary.simpleMessage("الأمان"),
    "security24_7": MessageLookupByLibrary.simpleMessage("أمن 24/7"),
    "securityServices": MessageLookupByLibrary.simpleMessage("خدمات أمنية"),
    "securitySystem": MessageLookupByLibrary.simpleMessage("نظام أمني"),
    "security_biometrics_label": MessageLookupByLibrary.simpleMessage(
      "الأمان والقياسات الحيوية",
    ),
    "security_checklist_title": MessageLookupByLibrary.simpleMessage(
      "قائمة التحقق من الأمان",
    ),
    "see_all": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "see_all_label": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "see_details": MessageLookupByLibrary.simpleMessage("عرض التفاصيل"),
    "selectAdType": MessageLookupByLibrary.simpleMessage("اختار نوع الاعلان"),
    "selectArea": MessageLookupByLibrary.simpleMessage("تحديد المنطقة"),
    "selectDate": MessageLookupByLibrary.simpleMessage("اختر التاريخ"),
    "selectDetailsAccurately": MessageLookupByLibrary.simpleMessage(
      "حدد المنطقة والغرض والنوع والنوع بشكل دقيق",
    ),
    "selectGender": MessageLookupByLibrary.simpleMessage("اختر الجنس"),
    "selectRole": MessageLookupByLibrary.simpleMessage("اختر الدور"),
    "selectTheTypeOfAdYouWantToAdd": MessageLookupByLibrary.simpleMessage(
      "حدد نوع الإعلان الذي تريد إضافته",
    ),
    "selectType": MessageLookupByLibrary.simpleMessage("اختار النوع"),
    "select_allergy_type": MessageLookupByLibrary.simpleMessage(
      "اختر نوع الحساسية",
    ),
    "select_anatomical_region": MessageLookupByLibrary.simpleMessage(
      "اختر المنطقة التشريحية",
    ),
    "select_blood_type": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار فصيلة الدم",
    ),
    "select_cancel_reason": MessageLookupByLibrary.simpleMessage(
      "حدد سبباً للإلغاء",
    ),
    "select_cancellation_reason": MessageLookupByLibrary.simpleMessage(
      "اختر سبباً للإلغاء",
    ),
    "select_category": MessageLookupByLibrary.simpleMessage("اختر الفئة"),
    "select_date": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار تاريخ ميلادك",
    ),
    "select_department_hint": MessageLookupByLibrary.simpleMessage(
      "اختر القسم",
    ),
    "select_dob": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار تاريخ الميلاد",
    ),
    "select_doctor_subtitle": MessageLookupByLibrary.simpleMessage(
      "اختر من الأطباء المحجوزين",
    ),
    "select_doctor_title": MessageLookupByLibrary.simpleMessage("اختر طبيبًا"),
    "select_document_file": MessageLookupByLibrary.simpleMessage(
      "حدد ملف الوثيقة",
    ),
    "select_fluid_type": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار نوع السائل",
    ),
    "select_hint": MessageLookupByLibrary.simpleMessage("اختر"),
    "select_journal_subtitle": MessageLookupByLibrary.simpleMessage(
      "ابحث عن سجلات المرضى والسياسات والوثائق القسمية وأدرها عبر المواقع السريرية.",
    ),
    "select_journal_title": MessageLookupByLibrary.simpleMessage(
      "اختيار السجل",
    ),
    "select_lab_tests": MessageLookupByLibrary.simpleMessage(
      "اختر الفحوصات المخبرية",
    ),
    "select_location": MessageLookupByLibrary.simpleMessage("تحديد الموقع"),
    "select_payment_method": MessageLookupByLibrary.simpleMessage(
      "اختر طريقة الدفع",
    ),
    "select_payout_method_caps": MessageLookupByLibrary.simpleMessage(
      "اختر طريقة السحب",
    ),
    "select_reason": MessageLookupByLibrary.simpleMessage("اختر سببًا"),
    "select_relationship": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار صلة القرابة",
    ),
    "select_scan_type": MessageLookupByLibrary.simpleMessage("اختر نوع الفحص"),
    "select_service_first": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار الخدمة أولاً",
    ),
    "select_site_hint": MessageLookupByLibrary.simpleMessage("اختر الموقع"),
    "select_specific_area": MessageLookupByLibrary.simpleMessage(
      "اختر المنطقة المحددة",
    ),
    "selectedLocation": MessageLookupByLibrary.simpleMessage("الموقع المحدد"),
    "selected_address_label": MessageLookupByLibrary.simpleMessage(
      "العنوان المحدد",
    ),
    "selected_tests": MessageLookupByLibrary.simpleMessage(
      "الفحوصات المختارة:",
    ),
    "sell": MessageLookupByLibrary.simpleMessage("بيع"),
    "seller_phone": MessageLookupByLibrary.simpleMessage("جوال البائع"),
    "send": MessageLookupByLibrary.simpleMessage("ارسال"),
    "send_reset_link": MessageLookupByLibrary.simpleMessage(
      "إرسال رابط إعادة التعيين",
    ),
    "sent_to_wallet": MessageLookupByLibrary.simpleMessage(
      "تم الإرسال إلى المحفظة",
    ),
    "sent_to_wallet_label": MessageLookupByLibrary.simpleMessage(
      "أرسلت إلى المحفظة",
    ),
    "serviceFee": MessageLookupByLibrary.simpleMessage("رسوم الخدمة"),
    "service_advantages": MessageLookupByLibrary.simpleMessage("مزايا الخدمة"),
    "service_default": MessageLookupByLibrary.simpleMessage("خدمة"),
    "service_delivery_desc": MessageLookupByLibrary.simpleMessage(
      "لإدارة تسجيلك وتوفير الميزات الأساسية لمنصتنا.",
    ),
    "service_delivery_title": MessageLookupByLibrary.simpleMessage(
      "تقديم الخدمة",
    ),
    "service_description": MessageLookupByLibrary.simpleMessage(
      "مع Hospedale، ما عاد تحتاج تشيل هم الإطارات! نوفر لك خدمة تغيير الإطارات وضبط الميزان وترصيص العجلات بجودة عالية وسرعة تنفيذ، سواء في المركز أو في موقعك. تقدر تختار من أفضل الماركات، وفرقنا الفنية تضمن لك تركيب آمن وأداء مثالي لسيارتك، عشان تمشي وانت مطمّن.",
    ),
    "service_details": MessageLookupByLibrary.simpleMessage("تفاصيل الخدمة"),
    "service_details_assessment": MessageLookupByLibrary.simpleMessage(
      "تفاصيل الخدمة والتقييم",
    ),
    "service_features": MessageLookupByLibrary.simpleMessage("مزايا الخدمة"),
    "service_fee": MessageLookupByLibrary.simpleMessage("رسوم الخدمة"),
    "service_info": MessageLookupByLibrary.simpleMessage("معلومات الخدمة"),
    "service_label": MessageLookupByLibrary.simpleMessage("الخدمة"),
    "service_performance_trend": MessageLookupByLibrary.simpleMessage(
      "اتجاه أداء الخدمة",
    ),
    "service_price": MessageLookupByLibrary.simpleMessage("سعر الخدمة"),
    "service_requested_label": MessageLookupByLibrary.simpleMessage(
      "الخدمة المطلوبة",
    ),
    "service_review": MessageLookupByLibrary.simpleMessage("تقييم الخدمة"),
    "service_type_label": MessageLookupByLibrary.simpleMessage("نوع الخدمة"),
    "services": MessageLookupByLibrary.simpleMessage("الخدمات"),
    "set_as_primary": MessageLookupByLibrary.simpleMessage("تعيين كرئيسي"),
    "set_as_primary_loc": MessageLookupByLibrary.simpleMessage(
      "تعيين كموقع رئيسي",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("الإعدادات"),
    "severity_label": MessageLookupByLibrary.simpleMessage("الشدة: "),
    "severity_title": MessageLookupByLibrary.simpleMessage("الشدة"),
    "sewageSystem": MessageLookupByLibrary.simpleMessage("نظام الصرف الصحي"),
    "share": MessageLookupByLibrary.simpleMessage("مشاركة"),
    "shareLink": m22,
    "share_love": MessageLookupByLibrary.simpleMessage(
      "شارك التطبيق، واحصل على مكافآت",
    ),
    "share_medical_info_label": MessageLookupByLibrary.simpleMessage(
      "مشاركة المعلومات الطبية",
    ),
    "sharedGym": MessageLookupByLibrary.simpleMessage("صالة رياضية مشتركة"),
    "sharedPool": MessageLookupByLibrary.simpleMessage("مسبح مشترك"),
    "shift_hours_label": MessageLookupByLibrary.simpleMessage("ساعات الوردية"),
    "shift_label": MessageLookupByLibrary.simpleMessage("الوردية"),
    "show_profile_in_discovery": MessageLookupByLibrary.simpleMessage(
      "إظهار ملفك الشخصي في نتائج البحث",
    ),
    "signUpWithApple": MessageLookupByLibrary.simpleMessage(
      "تسجيل باستخدام Apple",
    ),
    "signUpWithGoogle": MessageLookupByLibrary.simpleMessage(
      "تسجيل باستخدام Google",
    ),
    "sign_and_submit": MessageLookupByLibrary.simpleMessage("التوقيع والإرسال"),
    "sign_confirm_desc": MessageLookupByLibrary.simpleMessage(
      "بالتوقيع، فإنك تؤكد أن الرعاية الموثقة تعكس الزيارة المقدمة.",
    ),
    "sign_here_hint": MessageLookupByLibrary.simpleMessage("وقّع هنا بإصبعك"),
    "sign_in_desc": MessageLookupByLibrary.simpleMessage(
      "يرجى تسجيل الدخول للوصول إلى لوحة التحكم الصحية الخاصة بك.",
    ),
    "sign_out": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "sign_up": MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
    "sign_up_apple": MessageLookupByLibrary.simpleMessage(
      "إنشاء حساب باستخدام Apple",
    ),
    "sign_up_google": MessageLookupByLibrary.simpleMessage(
      "إنشاء حساب باستخدام Google",
    ),
    "signature_is_required": MessageLookupByLibrary.simpleMessage(
      "التوقيع مطلوب",
    ),
    "signed_on": m23,
    "skip": MessageLookupByLibrary.simpleMessage("تخطى"),
    "slots_added_success": MessageLookupByLibrary.simpleMessage(
      "تم إضافة الفترات بنجاح",
    ),
    "slots_count_caps": m24,
    "slots_label_caps": MessageLookupByLibrary.simpleMessage("فترات"),
    "smartHomeFeatures": MessageLookupByLibrary.simpleMessage(
      "ميزات المنزل الذكي",
    ),
    "snapchat": MessageLookupByLibrary.simpleMessage("سناب شات"),
    "soap_note_draft": MessageLookupByLibrary.simpleMessage(
      "مسودة ملاحظة SOAP",
    ),
    "socialMediaLinks": MessageLookupByLibrary.simpleMessage(
      "روابط وسائل التواصل الاجتماعي",
    ),
    "solarPower": MessageLookupByLibrary.simpleMessage("الطاقة الشمسية"),
    "sold": MessageLookupByLibrary.simpleMessage("مباع"),
    "something_went_wrong_label": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما",
    ),
    "spare_parts": MessageLookupByLibrary.simpleMessage("قطع الغيار"),
    "special_notes_hint": MessageLookupByLibrary.simpleMessage(
      "أي ملاحظات أو تعليمات خاصة؟",
    ),
    "specialization_label": MessageLookupByLibrary.simpleMessage("التخصص"),
    "specializations_label": MessageLookupByLibrary.simpleMessage("التخصصات"),
    "specialties_label": MessageLookupByLibrary.simpleMessage("التخصصات"),
    "specific_tasks_caps": MessageLookupByLibrary.simpleMessage("مهام محددة"),
    "spo2_hint": MessageLookupByLibrary.simpleMessage("مثال: 98"),
    "spo2_label": MessageLookupByLibrary.simpleMessage("تشبع الأكسجين"),
    "staff_label": MessageLookupByLibrary.simpleMessage("الفريق الطبي"),
    "standard_hours_label": MessageLookupByLibrary.simpleMessage(
      "الساعات القياسية",
    ),
    "standard_working_hours": MessageLookupByLibrary.simpleMessage(
      "ساعات العمل الاعتيادية",
    ),
    "start_assessment": MessageLookupByLibrary.simpleMessage("تتبع الزيارة"),
    "start_assessment_button": MessageLookupByLibrary.simpleMessage(
      "بدء التقييم",
    ),
    "start_chat_doctor": MessageLookupByLibrary.simpleMessage(
      "بدء المحادثة مع الطبيب",
    ),
    "start_date": MessageLookupByLibrary.simpleMessage("بدايه التاريخ"),
    "start_label_caps": MessageLookupByLibrary.simpleMessage("البدء"),
    "start_report": MessageLookupByLibrary.simpleMessage("بدء التقرير"),
    "start_time": MessageLookupByLibrary.simpleMessage("بدايه الوقت"),
    "start_treatment": MessageLookupByLibrary.simpleMessage("بدء العلاج"),
    "start_treatment_button": MessageLookupByLibrary.simpleMessage(
      "بدء العلاج",
    ),
    "start_visit": MessageLookupByLibrary.simpleMessage("بدء الزيارة"),
    "start_visit_button": MessageLookupByLibrary.simpleMessage("بدء الزيارة"),
    "start_visit_label": MessageLookupByLibrary.simpleMessage("بدء الزيارة"),
    "stat_label": MessageLookupByLibrary.simpleMessage("فوري (STAT)"),
    "stat_not_available": MessageLookupByLibrary.simpleMessage("غير متاح بعد"),
    "status": MessageLookupByLibrary.simpleMessage("الحالة"),
    "status_label": MessageLookupByLibrary.simpleMessage("الحالة"),
    "status_label_caps": MessageLookupByLibrary.simpleMessage("الحالة"),
    "status_updates_automatically": MessageLookupByLibrary.simpleMessage(
      "يتم تحديث هذه الخطوة تلقائيًا ولا يمكن تغييرها يدويًا.",
    ),
    "stc_pay": MessageLookupByLibrary.simpleMessage("دفع stc"),
    "step1": MessageLookupByLibrary.simpleMessage(
      "الخطوة 1 - اتمام عملية الحجز",
    ),
    "step2": MessageLookupByLibrary.simpleMessage("الخطوة 2 - تحديد الموقع"),
    "step3": MessageLookupByLibrary.simpleMessage("الخطوة 3 - مراجعة البيانات"),
    "storageSpace": MessageLookupByLibrary.simpleMessage("مساحة تخزين"),
    "store": MessageLookupByLibrary.simpleMessage("المتجر"),
    "street": MessageLookupByLibrary.simpleMessage("الشارع"),
    "street_name": MessageLookupByLibrary.simpleMessage("اسم الشارع"),
    "sub_total": MessageLookupByLibrary.simpleMessage("المجموع الفرعي"),
    "subjective_caps": MessageLookupByLibrary.simpleMessage("الشكوى الذاتية"),
    "submit": MessageLookupByLibrary.simpleMessage("ارسال"),
    "submitReview": MessageLookupByLibrary.simpleMessage("إرسال التقييم"),
    "submit_documentation": MessageLookupByLibrary.simpleMessage(
      "إرسال التوثيق",
    ),
    "submit_feedback": MessageLookupByLibrary.simpleMessage("إرسال التقييم"),
    "submit_iv_report": MessageLookupByLibrary.simpleMessage(
      "إرسال تقرير السوائل الوريدية",
    ),
    "submit_order": MessageLookupByLibrary.simpleMessage("إرسال الطلب"),
    "submit_report": MessageLookupByLibrary.simpleMessage("إرسال التقرير"),
    "submit_request": MessageLookupByLibrary.simpleMessage("إرسال الطلب"),
    "submit_review": MessageLookupByLibrary.simpleMessage("إرسال التقييم"),
    "submitting_verification": MessageLookupByLibrary.simpleMessage(
      "جاري الإرسال...",
    ),
    "substitute_coverage_note": MessageLookupByLibrary.simpleMessage(
      "سيستلم البديل جميع طلبات الإرسال غير الحرجة خلال فترات غيابك المجدولة.",
    ),
    "subtotal": MessageLookupByLibrary.simpleMessage("المجموع الفرعي"),
    "success": MessageLookupByLibrary.simpleMessage("نجاح"),
    "suggestions_label": MessageLookupByLibrary.simpleMessage("اقتراحات"),
    "sun_short": MessageLookupByLibrary.simpleMessage("الأحد"),
    "support": MessageLookupByLibrary.simpleMessage("الدعم الفني"),
    "support_description": MessageLookupByLibrary.simpleMessage(
      "متاح 24/7 لمساعدتك في أي استفسار",
    ),
    "support_legal": MessageLookupByLibrary.simpleMessage("الدعم والقانون"),
    "support_team_subtitle": MessageLookupByLibrary.simpleMessage(
      "فريقنا جاهز لمساعدتك",
    ),
    "support_team_title": MessageLookupByLibrary.simpleMessage("فريق الدعم"),
    "swimmingPool": MessageLookupByLibrary.simpleMessage("مسبح"),
    "systolic": MessageLookupByLibrary.simpleMessage("الانقباضي"),
    "systolic_label": MessageLookupByLibrary.simpleMessage("الانقباضي"),
    "take_photo": MessageLookupByLibrary.simpleMessage("التقاط صورة"),
    "tap_for_directions": MessageLookupByLibrary.simpleMessage(
      "اضغط للحصول على الاتجاهات",
    ),
    "tap_to_scan_id": MessageLookupByLibrary.simpleMessage("اضغط لمسح الهوية"),
    "task_adherence": MessageLookupByLibrary.simpleMessage("الالتزام بالمهام"),
    "tasks_label": MessageLookupByLibrary.simpleMessage("المهام"),
    "tax_included_label": MessageLookupByLibrary.simpleMessage("شامل الضريبة"),
    "technical_support": MessageLookupByLibrary.simpleMessage("الدعم الفني"),
    "technician_services": MessageLookupByLibrary.simpleMessage("خدمات الفني"),
    "telehealth_consent_content": MessageLookupByLibrary.simpleMessage(
      "باستخدام خدمات الرعاية الصحية عن بعد الخاصة بنا، فإنك تقر بمحدودية الاستشارة عن بعد وتوافق على تلقي الرعاية عبر قنوات الاتصال الإلكترونية.",
    ),
    "telehealth_consent_title": MessageLookupByLibrary.simpleMessage(
      "الموافقة على الرعاية الصحية عن بعد",
    ),
    "tell_us_more": MessageLookupByLibrary.simpleMessage("أخبرنا المزيد..."),
    "temp_bp": MessageLookupByLibrary.simpleMessage("درجة الحرارة وضغط الدم"),
    "temp_celsius_label": MessageLookupByLibrary.simpleMessage("الحرارة (°C)"),
    "temp_hint": MessageLookupByLibrary.simpleMessage("مثال: 37.5"),
    "temp_short": MessageLookupByLibrary.simpleMessage("الحرارة"),
    "temperature": MessageLookupByLibrary.simpleMessage("درجة الحرارة"),
    "temperature_label": MessageLookupByLibrary.simpleMessage("درجة الحرارة"),
    "tennisBasketballCourt": MessageLookupByLibrary.simpleMessage(
      "ملعب تنس / كرة سلة",
    ),
    "termsOfAddition": MessageLookupByLibrary.simpleMessage("شروط الإضافة"),
    "terms_and_conditions": MessageLookupByLibrary.simpleMessage(
      "الشروط والاحكام",
    ),
    "terms_apply": MessageLookupByLibrary.simpleMessage(
      "تطبق الشروط والأحكام. يتم إضافة المكافآت بعد أول عملية شراء ناجحة لصديقك بقيمة 50 دولاراً أو أكثر.",
    ),
    "terms_conditions": MessageLookupByLibrary.simpleMessage("الشروط والأحكام"),
    "terms_of_service": MessageLookupByLibrary.simpleMessage("شروط الخدمة"),
    "terms_of_use": MessageLookupByLibrary.simpleMessage("شروط الاستخدام"),
    "thank_you": MessageLookupByLibrary.simpleMessage("شكرا لوقتكم"),
    "thanks_for_time": MessageLookupByLibrary.simpleMessage("شكرا لوقتكم"),
    "third_step": MessageLookupByLibrary.simpleMessage("خطوه 3"),
    "thu_short": MessageLookupByLibrary.simpleMessage("الخميس"),
    "tiktok": MessageLookupByLibrary.simpleMessage("تيك توك"),
    "timeAgo": m25,
    "timeAgoDay": m26,
    "timeAgoHour": m27,
    "timeAgoMinute": m28,
    "time_future": MessageLookupByLibrary.simpleMessage(
      "يجب أن يكون الوقت المحدد في المستقبل",
    ),
    "time_label": MessageLookupByLibrary.simpleMessage("الوقت"),
    "time_off": MessageLookupByLibrary.simpleMessage("إجازة"),
    "tires_and_wheels": MessageLookupByLibrary.simpleMessage(
      "الإطارات والعجلات",
    ),
    "tires_wheels": MessageLookupByLibrary.simpleMessage("الإطارات والعجلات"),
    "title_required": MessageLookupByLibrary.simpleMessage("العنوان مطلوب"),
    "today_goal_caps": MessageLookupByLibrary.simpleMessage("هدف اليوم"),
    "today_label": MessageLookupByLibrary.simpleMessage("اليوم"),
    "today_tab": MessageLookupByLibrary.simpleMessage("اليوم"),
    "todays_schedule_label": MessageLookupByLibrary.simpleMessage("جدول اليوم"),
    "todays_tasks_label": MessageLookupByLibrary.simpleMessage("مهام اليوم"),
    "total": MessageLookupByLibrary.simpleMessage("اجمالى"),
    "totalCost": MessageLookupByLibrary.simpleMessage("التكلفة الإجمالية"),
    "totalVat": MessageLookupByLibrary.simpleMessage("الإجمالي (ض.ق.م)"),
    "total_amount_label": MessageLookupByLibrary.simpleMessage(
      "المبلغ الإجمالي",
    ),
    "total_caps": MessageLookupByLibrary.simpleMessage("الإجمالي"),
    "total_cost": MessageLookupByLibrary.simpleMessage("اجمالي التكلفة"),
    "total_distance_label": MessageLookupByLibrary.simpleMessage(
      "إجمالي المسافة",
    ),
    "total_earnings_label": MessageLookupByLibrary.simpleMessage(
      "إجمالي الأرباح",
    ),
    "total_earnings_mtd": MessageLookupByLibrary.simpleMessage(
      "إجمالي الأرباح (الشهر الحالي)",
    ),
    "total_service_cost": MessageLookupByLibrary.simpleMessage(
      "اجمال تكلفة الخدمة",
    ),
    "total_service_cost_with_vat": MessageLookupByLibrary.simpleMessage(
      "الإجمالي (شامل ضريبة القيمة المضافة)",
    ),
    "total_suffix": MessageLookupByLibrary.simpleMessage("الإجمالي"),
    "total_visits_label": MessageLookupByLibrary.simpleMessage(
      "إجمالي الزيارات",
    ),
    "track_order": MessageLookupByLibrary.simpleMessage("تتبع الطلب"),
    "tracking_active_label": MessageLookupByLibrary.simpleMessage("التتبع نشط"),
    "tracking_inactive_label": MessageLookupByLibrary.simpleMessage(
      "التتبع متوقف",
    ),
    "trade": MessageLookupByLibrary.simpleMessage("تبادل"),
    "trashCollection": MessageLookupByLibrary.simpleMessage("جمع النفايات"),
    "treating_label": MessageLookupByLibrary.simpleMessage("قيد العلاج"),
    "treating_step": MessageLookupByLibrary.simpleMessage("جاري العلاج"),
    "treatment_completed": MessageLookupByLibrary.simpleMessage(
      "تم الانتهاء من العلاج بنجاح",
    ),
    "treatment_given": MessageLookupByLibrary.simpleMessage("العلاج المقدم"),
    "treatment_given_hint": MessageLookupByLibrary.simpleMessage(
      "العلاج المقدم",
    ),
    "treatment_in_progress": MessageLookupByLibrary.simpleMessage(
      "العلاج قيد التنفيذ",
    ),
    "treatment_started": MessageLookupByLibrary.simpleMessage("بدأ العلاج"),
    "treatment_started_msg": MessageLookupByLibrary.simpleMessage("بدأ العلاج"),
    "tue_short": MessageLookupByLibrary.simpleMessage("الثلاثاء"),
    "twitter": MessageLookupByLibrary.simpleMessage("تويتر"),
    "type_clinical_findings": MessageLookupByLibrary.simpleMessage(
      "اكتب النتائج السريرية هنا...",
    ),
    "type_message": MessageLookupByLibrary.simpleMessage("اكتب رسالة..."),
    "un_known": MessageLookupByLibrary.simpleMessage("غير معروف"),
    "unable_proceed_desc": MessageLookupByLibrary.simpleMessage(
      "إذا كنت غير قادر على المتابعة في هذه الزيارة، يرجى اختيار السبب أدناه.",
    ),
    "unavailable_label": MessageLookupByLibrary.simpleMessage("غير متاح"),
    "unified_health_feed": MessageLookupByLibrary.simpleMessage(
      "السجل الصحي الموحد",
    ),
    "unit_label": MessageLookupByLibrary.simpleMessage("الوحدة"),
    "unknown_allergy": MessageLookupByLibrary.simpleMessage(
      "حساسية غير معروفة",
    ),
    "unknown_doctor": MessageLookupByLibrary.simpleMessage("طبيب غير معروف"),
    "unpaid": MessageLookupByLibrary.simpleMessage("غير مدفوع"),
    "unpaid_status": MessageLookupByLibrary.simpleMessage("لم يتم الدفع"),
    "unread_only": MessageLookupByLibrary.simpleMessage("غير المقروء فقط"),
    "unverified_label": MessageLookupByLibrary.simpleMessage("غير موثّق"),
    "upcoming": MessageLookupByLibrary.simpleMessage("القادمة"),
    "upcoming_label": MessageLookupByLibrary.simpleMessage("القادمة"),
    "upcoming_tab": MessageLookupByLibrary.simpleMessage("القادمة"),
    "upcoming_visits": MessageLookupByLibrary.simpleMessage("الزيارات القادمة"),
    "update": MessageLookupByLibrary.simpleMessage("تحديث"),
    "updateAd": MessageLookupByLibrary.simpleMessage("تحديث الإعلان"),
    "update_availability": MessageLookupByLibrary.simpleMessage("تحديث التوفر"),
    "update_clinical_record_for": MessageLookupByLibrary.simpleMessage(
      "تحديث السجل السريري لـ:",
    ),
    "update_details": MessageLookupByLibrary.simpleMessage("تحديث التفاصيل"),
    "update_password_button": MessageLookupByLibrary.simpleMessage(
      "تحديث كلمة المرور",
    ),
    "updates": MessageLookupByLibrary.simpleMessage("التحديثات"),
    "upload": MessageLookupByLibrary.simpleMessage("رفع"),
    "upload_failed_caps": MessageLookupByLibrary.simpleMessage(
      "فشل الرفع - اضغط للمحاولة مجددًا",
    ),
    "upload_id_document": MessageLookupByLibrary.simpleMessage(
      "تحميل وثيقة الهوية",
    ),
    "upload_medical_file": MessageLookupByLibrary.simpleMessage(
      "تحميل ملف طبي",
    ),
    "upload_new_document": MessageLookupByLibrary.simpleMessage(
      "رفع مستند جديد",
    ),
    "upload_new_report": MessageLookupByLibrary.simpleMessage("رفع تقرير جديد"),
    "upload_symptom_photo": MessageLookupByLibrary.simpleMessage(
      "رفع صورة العرض",
    ),
    "uploaded_at_label": m29,
    "uploading_label": MessageLookupByLibrary.simpleMessage("جارٍ الرفع..."),
    "urgent_alerts_caps": MessageLookupByLibrary.simpleMessage("تنبيهات عاجلة"),
    "urgent_alerts_label": MessageLookupByLibrary.simpleMessage(
      "تنبيهات عاجلة",
    ),
    "urgent_label": MessageLookupByLibrary.simpleMessage("عاجل"),
    "urgent_tab": MessageLookupByLibrary.simpleMessage("عاجلة"),
    "urgent_visit_label": MessageLookupByLibrary.simpleMessage("زيارة عاجلة"),
    "urgent_visits": MessageLookupByLibrary.simpleMessage("زيارات عاجلة"),
    "use_sms_instead": MessageLookupByLibrary.simpleMessage(
      "استخدام الرسائل النصية بدلاً من ذلك",
    ),
    "used": MessageLookupByLibrary.simpleMessage("مستعمل"),
    "user_resp_content": MessageLookupByLibrary.simpleMessage(
      "أنت مسؤول عن تقديم تاريخ طبي دقيق واتباع الإرشادات المقدمة من متخصصي الرعاية الصحية على المنصة.",
    ),
    "user_resp_title": MessageLookupByLibrary.simpleMessage(
      "مسؤوليات المستخدم",
    ),
    "verification_code_desc": MessageLookupByLibrary.simpleMessage(
      "لقد أرسلنا رمزاً مكوناً من 6 أرقام إلى حساب الواتساب الخاص بك على\n+1 234 ••• ••01",
    ),
    "verification_code_title": MessageLookupByLibrary.simpleMessage(
      "رمز التحقق",
    ),
    "verification_history": MessageLookupByLibrary.simpleMessage("سجل التحقق"),
    "verification_rejected": MessageLookupByLibrary.simpleMessage(
      "تم رفض التحقق",
    ),
    "verification_rejected_desc": MessageLookupByLibrary.simpleMessage(
      "لم تستوف وثيقتك متطلباتنا. يرجى تقديمها مرة أخرى.",
    ),
    "verified_desc": MessageLookupByLibrary.simpleMessage(
      "شكراً لك! تم التحقق من هويتك بنجاح.",
    ),
    "verified_label": MessageLookupByLibrary.simpleMessage("موثّق"),
    "verified_patient": MessageLookupByLibrary.simpleMessage("مريض موثّق"),
    "verify_continue_button": MessageLookupByLibrary.simpleMessage(
      "التحقق والمتابعة",
    ),
    "verify_identity_desc": MessageLookupByLibrary.simpleMessage(
      "للوصول إلى جميع الخدمات الطبية المهنية، يرجى تقديم رقم وصورة الهوية للتحقق.",
    ),
    "verify_patient_id_desc": MessageLookupByLibrary.simpleMessage(
      "يرجى التحقق من هوية المريض باستخدام هوية صادرة عن جهة حكومية.",
    ),
    "very_good": MessageLookupByLibrary.simpleMessage("جيد جدا"),
    "vetted_pro_badge": MessageLookupByLibrary.simpleMessage("مقدم معتمد"),
    "viewAll": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "view_all": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "view_all_label": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "view_all_reviews": MessageLookupByLibrary.simpleMessage(
      "عرض كل التقييمات",
    ),
    "view_details": MessageLookupByLibrary.simpleMessage("عرض التفاصيل"),
    "view_details_label": MessageLookupByLibrary.simpleMessage("عرض التفاصيل"),
    "view_label": MessageLookupByLibrary.simpleMessage("عرض"),
    "view_on_map": MessageLookupByLibrary.simpleMessage("عرض على الخريطة"),
    "view_request_details": MessageLookupByLibrary.simpleMessage(
      "عرض تفاصيل الطلب",
    ),
    "view_visit_details_desc": MessageLookupByLibrary.simpleMessage(
      "عرض تفاصيل الزيارة كاملة",
    ),
    "visa_label": MessageLookupByLibrary.simpleMessage("فيزا"),
    "visit_code_label": MessageLookupByLibrary.simpleMessage("رمز الزيارة"),
    "visit_completed": MessageLookupByLibrary.simpleMessage(
      "تم اكتمال الزيارة",
    ),
    "visit_completion_notes_hint": MessageLookupByLibrary.simpleMessage(
      "أضف أي ملاحظات إضافية حول هذه الزيارة",
    ),
    "visit_completion_submitted": MessageLookupByLibrary.simpleMessage(
      "تم إرسال تقرير إنهاء الزيارة",
    ),
    "visit_completion_title": MessageLookupByLibrary.simpleMessage(
      "إنهاء الزيارة",
    ),
    "visit_details": MessageLookupByLibrary.simpleMessage("تفاصيل الزيارة"),
    "visit_details_label": MessageLookupByLibrary.simpleMessage(
      "تفاصيل الزيارة",
    ),
    "visit_details_title": MessageLookupByLibrary.simpleMessage(
      "تفاصيل الزيارة",
    ),
    "visit_execution_title": MessageLookupByLibrary.simpleMessage(
      "تنفيذ الزيارة",
    ),
    "visit_history": MessageLookupByLibrary.simpleMessage("سجل الزيارات"),
    "visit_id_label": MessageLookupByLibrary.simpleMessage("معرف الزيارة"),
    "visit_in_progress": MessageLookupByLibrary.simpleMessage(
      "الزيارة قيد التنفيذ",
    ),
    "visit_not_found_desc": MessageLookupByLibrary.simpleMessage(
      "تعذر العثور على هذه الزيارة. ربما تم حذفها أو إلغاؤها أو أنها غير مخصصة لك.",
    ),
    "visit_not_found_subtitle": MessageLookupByLibrary.simpleMessage(
      "ربما تمت إزالة هذه الزيارة أو إعادة تعيينها أو لم تعد متاحة.",
    ),
    "visit_not_found_title": MessageLookupByLibrary.simpleMessage(
      "الزيارة غير موجودة",
    ),
    "visit_outcome": MessageLookupByLibrary.simpleMessage("نتيجة الزيارة"),
    "visit_progress": MessageLookupByLibrary.simpleMessage("تقدم الزيارة"),
    "visit_progress_label": MessageLookupByLibrary.simpleMessage(
      "تقدم الزيارة",
    ),
    "visit_report_btn": MessageLookupByLibrary.simpleMessage("تقرير الزيارة"),
    "visit_report_desc": MessageLookupByLibrary.simpleMessage(
      "تسجيل النتائج الطبية والعلاج",
    ),
    "visit_report_label": MessageLookupByLibrary.simpleMessage("تقرير الزيارة"),
    "visit_report_submitted_success_desc": MessageLookupByLibrary.simpleMessage(
      "تم تقديم تقرير زيارة المريض ومعالجته بنجاح.",
    ),
    "visit_successful": MessageLookupByLibrary.simpleMessage("زيارة ناجحة"),
    "visit_successful_title": MessageLookupByLibrary.simpleMessage(
      "تمت الزيارة بنجاح",
    ),
    "visit_summary_desc": MessageLookupByLibrary.simpleMessage(
      "تم إرسال تقرير زيارة المريض ومعالجته بنجاح.",
    ),
    "visit_summary_title": MessageLookupByLibrary.simpleMessage("ملخص الزيارة"),
    "visit_tracking_title": MessageLookupByLibrary.simpleMessage(
      "تتبع الزيارة",
    ),
    "visits_done_caps": MessageLookupByLibrary.simpleMessage(
      "الزيارات المكتملة",
    ),
    "visits_label": MessageLookupByLibrary.simpleMessage("الزيارات"),
    "visits_stat": MessageLookupByLibrary.simpleMessage("زيارة"),
    "visits_title": MessageLookupByLibrary.simpleMessage("الزيارات"),
    "vital_deleted_success": MessageLookupByLibrary.simpleMessage(
      "تم حذف سجل العلامات الحيوية.",
    ),
    "vital_details": MessageLookupByLibrary.simpleMessage(
      "تفاصيل العلامات الحيوية",
    ),
    "vital_recorded_success": MessageLookupByLibrary.simpleMessage(
      "تم تسجيل العلامات الحيوية بنجاح!",
    ),
    "vital_signs": MessageLookupByLibrary.simpleMessage("العلامات الحيوية"),
    "vital_signs_btn": MessageLookupByLibrary.simpleMessage("العلامات الحيوية"),
    "vital_signs_desc": MessageLookupByLibrary.simpleMessage(
      "تسجيل العلامات الحيوية",
    ),
    "vital_signs_history": MessageLookupByLibrary.simpleMessage(
      "سجل العلامات الحيوية",
    ),
    "vital_signs_label": MessageLookupByLibrary.simpleMessage(
      "العلامات الحيوية",
    ),
    "vitals_description": MessageLookupByLibrary.simpleMessage(
      "أدخل القياسات الفسيولوجية الحالية",
    ),
    "vitals_recorded_success": MessageLookupByLibrary.simpleMessage(
      "تم تسجيل العلامات الحيوية بنجاح",
    ),
    "vitals_trend_caps": MessageLookupByLibrary.simpleMessage(
      "اتجاه العلامات الحيوية",
    ),
    "waiting_for_patient": MessageLookupByLibrary.simpleMessage(
      "في انتظار انضمام المريض...",
    ),
    "waiting_for_visit_label": MessageLookupByLibrary.simpleMessage(
      "بانتظار زيارة",
    ),
    "waiting_patients_subtitle": MessageLookupByLibrary.simpleMessage(
      "قائمة اليوم",
    ),
    "waiting_patients_title": MessageLookupByLibrary.simpleMessage(
      "المرضى المنتظرون",
    ),
    "waiting_status_label": MessageLookupByLibrary.simpleMessage("بالانتظار"),
    "walkInCloset": MessageLookupByLibrary.simpleMessage("خزانة ملابس واسعة"),
    "walkingJoggingTrails": MessageLookupByLibrary.simpleMessage(
      "مسارات مشي / جري",
    ),
    "warning": MessageLookupByLibrary.simpleMessage("تحذير"),
    "waterEfficientFixtures": MessageLookupByLibrary.simpleMessage(
      "تركيبات موفرة للمياه",
    ),
    "waterSupply": MessageLookupByLibrary.simpleMessage("إمدادات المياه"),
    "weHaveCollectedTheMaintenanceCentersForYou":
        MessageLookupByLibrary.simpleMessage(
          "جمعنا لك مراكز الصيانه وانت في مكانك",
        ),
    "wed_short": MessageLookupByLibrary.simpleMessage("الأربعاء"),
    "weekly_engagement": MessageLookupByLibrary.simpleMessage(
      "التفاعل الأسبوعي",
    ),
    "weekly_goals": MessageLookupByLibrary.simpleMessage("الأهداف الأسبوعية"),
    "weekly_performance": MessageLookupByLibrary.simpleMessage(
      "الأداء الأسبوعي",
    ),
    "weight_glucose": MessageLookupByLibrary.simpleMessage("الوزن والجلوكوز"),
    "weight_hint": MessageLookupByLibrary.simpleMessage("مثال: 70.5"),
    "weight_kg_label": MessageLookupByLibrary.simpleMessage("الوزن (كجم)"),
    "weight_label": MessageLookupByLibrary.simpleMessage("الوزن"),
    "welcome": MessageLookupByLibrary.simpleMessage("مرحبًا بك في hospedale"),
    "welcome_back": MessageLookupByLibrary.simpleMessage("مرحباً بعودتك"),
    "welcome_legal": MessageLookupByLibrary.simpleMessage(
      "مرحباً بك في منصة الخدمات الطبية الخاصة بنا. يرجى قراءة هذه الشروط والأحكام بعناية. من خلال الوصول إلى خدماتنا، فإنك تقر بأنك قد قرأت وفهمت ووافقت على الالتزام قانوناً بالشروط الموضحة في هذه الاتفاقية.",
    ),
    "wellness_score": MessageLookupByLibrary.simpleMessage("درجة العافية"),
    "whatsapp": MessageLookupByLibrary.simpleMessage("واتساب"),
    "whatsappChat": MessageLookupByLibrary.simpleMessage("محادثة واتساب"),
    "whatsappMessage": m30,
    "whatsapp_label": MessageLookupByLibrary.simpleMessage("واتساب"),
    "wheelchairAccessibility": MessageLookupByLibrary.simpleMessage(
      "إمكانية الوصول للكراسي المتحركة",
    ),
    "whereIsTheLocation": MessageLookupByLibrary.simpleMessage(
      "أين يقع <a>الموقع</a>؟",
    ),
    "whyDoYouWantToDeleteThisAd": MessageLookupByLibrary.simpleMessage(
      "لماذا تريد حذف هذا الإعلان؟",
    ),
    "whyNeedThis": MessageLookupByLibrary.simpleMessage(
      "لماذا نحتاج إلى هذا: اسمك القانوني ومعلومات الاتصال بك مطلوبة للتحقق من الوصفات الطبية ومطابقتك مع متخصصين مرخصين في منطقتك.",
    ),
    "why_need_this": MessageLookupByLibrary.simpleMessage(
      "نحن نجمع هذه المعلومات لضمان حصولك على أدق رعاية طبية مخصصة ممكنة.",
    ),
    "willBeShipped": MessageLookupByLibrary.simpleMessage("هل سيتم شحنها؟"),
    "withdrawal_amount_caps": MessageLookupByLibrary.simpleMessage(
      "مبلغ السحب",
    ),
    "working_days_label": MessageLookupByLibrary.simpleMessage("أيام العمل"),
    "working_hours_label": MessageLookupByLibrary.simpleMessage("ساعات العمل"),
    "worst_pain_label": MessageLookupByLibrary.simpleMessage("أسوأ ألم"),
    "would_recommend": MessageLookupByLibrary.simpleMessage(
      "هل توصي بهذا الطبيب؟",
    ),
    "writeInSimpleArabic": MessageLookupByLibrary.simpleMessage(
      "يرجى الكتابة بلغة عربية مبسطة وواضحة",
    ),
    "write_something": MessageLookupByLibrary.simpleMessage(
      "شاركنا مزيدًا من التفاصيل حول تجربتك...",
    ),
    "write_your_allergy_hint": MessageLookupByLibrary.simpleMessage(
      "اكتب الحساسية التي تعاني منها...",
    ),
    "years_in_practice": m31,
    "years_of_experience_label": MessageLookupByLibrary.simpleMessage(
      "سنوات الخبرة",
    ),
    "years_old": MessageLookupByLibrary.simpleMessage("سنة"),
    "years_old_suffix": MessageLookupByLibrary.simpleMessage("سنة"),
    "yes": MessageLookupByLibrary.simpleMessage("نعم"),
    "yes_label": MessageLookupByLibrary.simpleMessage("نعم"),
    "youHaveNoNotificationsYet": MessageLookupByLibrary.simpleMessage(
      "ليس لديك أي إشعارات حتى الآن",
    ),
    "yourCarBrokeDown": MessageLookupByLibrary.simpleMessage(
      "سيارتك تعطلت ؟ لاتشيل همها كارك يوصلك",
    ),
    "yourPropertyHasBeenSuccessfullyAdded":
        MessageLookupByLibrary.simpleMessage("تمت إضافة عقارك بنجاح"),
    "your_comment": MessageLookupByLibrary.simpleMessage("تعليقك"),
    "your_family": MessageLookupByLibrary.simpleMessage("عائلتك"),
    "your_live_location": MessageLookupByLibrary.simpleMessage("موقعك الحالي"),
    "youtube": MessageLookupByLibrary.simpleMessage("يوتيوب"),
    "yrs_capital": MessageLookupByLibrary.simpleMessage("سنة"),
    "yrs_label": MessageLookupByLibrary.simpleMessage("سنة"),
    "yrs_old": MessageLookupByLibrary.simpleMessage("سنة"),
  };
}
