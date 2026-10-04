// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a he locale. All the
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
  String get localeName => 'he';

  static String m0(errCode, err) => "שגיאה: ${errCode}, ${err}";

  static String m1(errCode) => "שגיאה ${errCode}";

  static String m2(location) => "${location} רחוק מהמיקום שלך";

  static String m3(error) => "שגיאה בזיהוי המיקום: ${error}";

  static String m4(value) => "קידוד: ${value}";

  static String m5(phoneNumber) =>
      "הזינו את 4 הספרות שנשלחו למספר הטלפון <a>${phoneNumber}</a>";

  static String m6(size) => "גודל: ${size}";

  static String m7(errCode) => "שגיאה: ${errCode}";

  static String m8(userName) => "שלום\n<a>${userName}</a>";

  static String m9(position) => "מס\' ${position} במסלול";

  static String m10(time) => "תוכל/י להצטרף בשעה ${time}";

  static String m11(date) => "חבר מאז ${date}";

  static String m12(name, mins) =>
      "האחות ${name} נמצאת במרחק של ${mins} דקות משם";

  static String m13(name) => "מחובר בתור ${name}";

  static String m14(phoneNumber) => "קוד אימות נשלח אל <a>${phoneNumber}</a>";

  static String m15(dateTime) => "הוזמן בתאריך ${dateTime}";

  static String m16(id) => "#BK-${id}";

  static String m17(price) => "${price} <a>/חודש</a>";

  static String m18(ratingCount) => "${ratingCount} הערכה";

  static String m19(count) => "${count} דירוגים";

  static String m20(name) =>
      "האם אתה בטוח שברצונך להסיר את ${name} מהרשימה המשפחתית שלך?";

  static String m21(count) => "(${count} ביקורות)";

  static String m22(productId) =>
      "בדקו מודעה זו https://akark.coddiv.com/product/${productId}";

  static String m23(date) => "נחתם בתאריך ${date}";

  static String m24(count) => "${count} משבצות";

  static String m25(count) =>
      "__T0__ =1 {לפני שנייה} other {לפני ${count} שניות}}";

  static String m26(count) => "__T0__ other {לפני ${count} ימים}}";

  static String m27(count) => "__T0__ other {לפני ${count} שעות}}";

  static String m28(count) => "__T0__ other {לפני ${count} דקות}}";

  static String m29(date) => "הועלה בתאריך ${date}";

  static String m30(description, price, id) =>
      "שלום, אני מתעניין/ת בנכס *${description}* שמפורסם במחיר *${price} IQD*. האם תוכל/י לספק פרטים נוספים? \nhttps://akark.coddiv.com/product/${id}";

  static String m31(years) => "${years} שנות ניסיון קליני";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "A_fee_of_SAR_will_be_deducted_from_your_card":
        MessageLookupByLibrary.simpleMessage(
          "סכום של SAR 3.67 יחויב כדי לאמת את הכרטיס שלך. הסכום יוחזר באופן מיידי",
        ),
    "ErrorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
      "נתונים לא חוקיים, אנא נסה שוב.",
    ),
    "ErrorHandler_badRequestError": MessageLookupByLibrary.simpleMessage(
      "הזמנה שגויה. נסה שוב מאוחר יותר.",
    ),
    "ErrorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
      "שגיאת שמירה במטמון, נסה שוב מאוחר יותר.",
    ),
    "ErrorHandler_conflictError": MessageLookupByLibrary.simpleMessage(
      "נמצאה התנגשות, נסה שוב מאוחר יותר.",
    ),
    "ErrorHandler_connectionError": MessageLookupByLibrary.simpleMessage(
      "נכשל החיבור לשרת.",
    ),
    "ErrorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
      "תם הזמן הקצוב לחיבור לשרת.",
    ),
    "ErrorHandler_connectionToServerFailed":
        MessageLookupByLibrary.simpleMessage("נכשל החיבור לשרת עקב בעיות רשת."),
    "ErrorHandler_defaultError": MessageLookupByLibrary.simpleMessage(
      "משהו השתבש, נסה שוב מאוחר יותר.",
    ),
    "ErrorHandler_forbiddenError": MessageLookupByLibrary.simpleMessage(
      "בקשה אסורה. נסה שוב מאוחר יותר.",
    ),
    "ErrorHandler_internalServerError": MessageLookupByLibrary.simpleMessage(
      "משהו השתבש, נסה שוב מאוחר יותר.",
    ),
    "ErrorHandler_methodNotAllowedError": MessageLookupByLibrary.simpleMessage(
      "לא נתמך, אנא נסה שוב מאוחר יותר.",
    ),
    "ErrorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
      "קישור זה אינו זמין יותר.",
    ),
    "ErrorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
      "בחר אפשרות להמשיך.",
    ),
    "ErrorHandler_noContent": MessageLookupByLibrary.simpleMessage(
      "הצלחה אך ללא תוכן.",
    ),
    "ErrorHandler_noInternetError": MessageLookupByLibrary.simpleMessage(
      "אנא בדוק את חיבור האינטרנט שלך.",
    ),
    "ErrorHandler_notFoundError": MessageLookupByLibrary.simpleMessage(
      "הקישור לא קיים, נסה שוב מאוחר יותר.",
    ),
    "ErrorHandler_paymentRequired": MessageLookupByLibrary.simpleMessage(
      "נדרש תשלום.",
    ),
    "ErrorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
      "הפנייה קבועה, סגנון וגוף לא ישתנו.",
    ),
    "ErrorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "תם קצוב הקבלה בחיבור לשרת.",
    ),
    "ErrorHandler_requestError": MessageLookupByLibrary.simpleMessage(
      "הבקשה לשרת בוטלה.",
    ),
    "ErrorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
      "תם הזמן הקצוב לחיבור לשרת.",
    ),
    "ErrorHandler_serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "השרת נמצא בתחזוקה.",
    ),
    "ErrorHandler_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "משהו השתבש",
    ),
    "ErrorHandler_success": MessageLookupByLibrary.simpleMessage("הצלחה"),
    "ErrorHandler_timeoutError": MessageLookupByLibrary.simpleMessage(
      "תם הזמן הקצוב, נסה שוב מאוחר יותר.",
    ),
    "ErrorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "יותר מדי בקשות. אנא נסה שוב מאוחר יותר.",
    ),
    "ErrorHandler_unauthorizedError": MessageLookupByLibrary.simpleMessage(
      "המשתמש אינו מורשה, נסה שוב מאוחר יותר.",
    ),
    "ErrorHandler_unavailableForLegalReasons":
        MessageLookupByLibrary.simpleMessage(
          "הגישה למשאב זה נחסמה מסיבות משפטיות.",
        ),
    "ErrorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
      "משהו השתבש, נסה שוב מאוחר יותר.",
    ),
    "ErrorHandler_unknownErrorOccurred": MessageLookupByLibrary.simpleMessage(
      "אירעה שגיאה לא ידועה.",
    ),
    "ErrorHandler_unprocessableContentError":
        MessageLookupByLibrary.simpleMessage(
          "נתונים בלתי ניתנים לעיבוד, בדוק אותם ונסה שוב.",
        ),
    "ErrorWidgets_errorCode": MessageLookupByLibrary.simpleMessage("קוד שגיאה"),
    "ErrorWidgets_errorContext": MessageLookupByLibrary.simpleMessage(
      "הקשר שגיאה",
    ),
    "ErrorWidgets_errorOccurred": MessageLookupByLibrary.simpleMessage(
      "אירעה שגיאה!",
    ),
    "ErrorWidgets_errorSummary": MessageLookupByLibrary.simpleMessage(
      "סיכום שגיאה",
    ),
    "ErrorWidgets_exception": MessageLookupByLibrary.simpleMessage("חריגה"),
    "GeneralMessages_error": m0,
    "GeneralMessages_noImageAvailable": MessageLookupByLibrary.simpleMessage(
      "אין תמונה זמינה",
    ),
    "GeneralMessages_stateError": m1,
    "New": MessageLookupByLibrary.simpleMessage("חדש"),
    "NoInternetWidget_checkInternetConnection":
        MessageLookupByLibrary.simpleMessage(
          "אירעה שגיאת חיבור, אנא נסה שוב בקרוב",
        ),
    "NoInternetWidget_noInternetConnection":
        MessageLookupByLibrary.simpleMessage("אין חיבור לאינטרנט"),
    "aboutUs": MessageLookupByLibrary.simpleMessage("אודותינו"),
    "about_app": MessageLookupByLibrary.simpleMessage("לגבי האפליקציה"),
    "about_app_description": MessageLookupByLibrary.simpleMessage(
      "אפליקציית Hospedale מחברת אתכם לרשת שירותי בריאות ביתיים מקצועיים בצורה נוחה ומאובטחת. ניתן להזמין ביקורי רופא, אחות ומגוון שירותים רפואיים, לעקוב אחר הזמנות ולנהל את המידע הרפואי שלכם במקום אחד.",
    ),
    "about_label": MessageLookupByLibrary.simpleMessage("אודות"),
    "accept_assignment": MessageLookupByLibrary.simpleMessage("קבל משימה"),
    "accept_assignment_button": MessageLookupByLibrary.simpleMessage(
      "קבלת המשימה",
    ),
    "accept_continue": MessageLookupByLibrary.simpleMessage("קבל והמשך"),
    "accept_label": MessageLookupByLibrary.simpleMessage("קבלה"),
    "accept_visit": MessageLookupByLibrary.simpleMessage("קבל ביקור"),
    "acceptance_rate": MessageLookupByLibrary.simpleMessage("שיעור קבלה"),
    "accepted_caps": MessageLookupByLibrary.simpleMessage("קביל"),
    "accepting_new_patients": MessageLookupByLibrary.simpleMessage(
      "מקבל מטופלים חדשים",
    ),
    "account": MessageLookupByLibrary.simpleMessage("החשבון"),
    "account_records": MessageLookupByLibrary.simpleMessage("חשבון ורישומים"),
    "account_settings": MessageLookupByLibrary.simpleMessage("הגדרות חשבון"),
    "active_assignment_caps": MessageLookupByLibrary.simpleMessage(
      "משימה פעילה",
    ),
    "active_badge": MessageLookupByLibrary.simpleMessage("פעיל"),
    "active_bookings": MessageLookupByLibrary.simpleMessage("הזמנות אקטיביות"),
    "active_care_plan": MessageLookupByLibrary.simpleMessage(
      "תוכנית טיפול פעילה",
    ),
    "active_case_caps": MessageLookupByLibrary.simpleMessage("מקרה פעיל"),
    "active_documents": MessageLookupByLibrary.simpleMessage("מסמכים פעילים"),
    "active_label": MessageLookupByLibrary.simpleMessage("פעיל"),
    "active_patient_workspace_label": MessageLookupByLibrary.simpleMessage(
      "סביבת עבודה למטופל פעיל",
    ),
    "active_patients_label": MessageLookupByLibrary.simpleMessage(
      "מטופלים פעילים",
    ),
    "active_status_label": MessageLookupByLibrary.simpleMessage("סטטוס פעיל"),
    "active_visit_none": MessageLookupByLibrary.simpleMessage("אין"),
    "active_visit_yes": MessageLookupByLibrary.simpleMessage("בתהליך"),
    "ad": MessageLookupByLibrary.simpleMessage("פרסומת"),
    "adDescription": MessageLookupByLibrary.simpleMessage("תיאור המודעה"),
    "adTitle": MessageLookupByLibrary.simpleMessage("כותרת הפרסומת"),
    "addAnAd": MessageLookupByLibrary.simpleMessage("הוסף מודעה"),
    "addImages": MessageLookupByLibrary.simpleMessage("הוסף תמונות"),
    "addMore": MessageLookupByLibrary.simpleMessage("הוסף עוד"),
    "addPhotosOfYourProperty": MessageLookupByLibrary.simpleMessage(
      "הוסיפו <a>תמונות</a> של הנכס",
    ),
    "addYourReview": MessageLookupByLibrary.simpleMessage("הוסף את הדירוג שלך"),
    "add_allergy_button": MessageLookupByLibrary.simpleMessage("הוסף רגישות"),
    "add_another_member": MessageLookupByLibrary.simpleMessage("הוסף אדם נוסף"),
    "add_break": MessageLookupByLibrary.simpleMessage("הוסף הפסקה"),
    "add_chat_subtitle": MessageLookupByLibrary.simpleMessage(
      "התחלת שיחה עם הרופא המטפל או עם צוות התמיכה",
    ),
    "add_chat_title": MessageLookupByLibrary.simpleMessage("צ\'אט חדש"),
    "add_coupon_code": MessageLookupByLibrary.simpleMessage("הוסף קוד קופון"),
    "add_family_desc": MessageLookupByLibrary.simpleMessage(
      "הוסף בני משפחה כדי לנהל את בריאותם",
    ),
    "add_first_member": MessageLookupByLibrary.simpleMessage(
      "הוסף את הפרט הראשון",
    ),
    "add_label": MessageLookupByLibrary.simpleMessage("תוספת"),
    "add_locations_desc": MessageLookupByLibrary.simpleMessage(
      "הוסף כתובות שמורות (למשל בית, עבודה) כדי להזמין ביקורי רופא במהירות.",
    ),
    "add_member": MessageLookupByLibrary.simpleMessage("הוסף אדם"),
    "add_new_address": MessageLookupByLibrary.simpleMessage("הוספת כתובת חדשה"),
    "add_new_allergy_title": MessageLookupByLibrary.simpleMessage(
      "הוסף רגישות חדשה",
    ),
    "add_new_card": MessageLookupByLibrary.simpleMessage("הוספת כרטיס חדש"),
    "add_new_goal": MessageLookupByLibrary.simpleMessage("+ הוסף יעד חדש"),
    "add_new_label": MessageLookupByLibrary.simpleMessage("+ הוסף חדש"),
    "add_new_slot": MessageLookupByLibrary.simpleMessage("הוסף תקופה חדשה"),
    "add_note": MessageLookupByLibrary.simpleMessage("הוסף הערה"),
    "add_other": MessageLookupByLibrary.simpleMessage("תוספת נוספת"),
    "add_other_condition": MessageLookupByLibrary.simpleMessage(
      "הוסף מקרה נוסף",
    ),
    "add_other_condition_title": MessageLookupByLibrary.simpleMessage(
      "הוסף מקרה נוסף",
    ),
    "add_other_label": MessageLookupByLibrary.simpleMessage("תוספת נוספת"),
    "add_saved_location_title": MessageLookupByLibrary.simpleMessage(
      "הוספת כתובת שמורה",
    ),
    "add_specialization_hint": MessageLookupByLibrary.simpleMessage(
      "לדוגמה: רפואת ילדים",
    ),
    "additional_clinical_notes": MessageLookupByLibrary.simpleMessage(
      "הערות קליניות נוספות לגבי תגובה או ייחודיות במתן...",
    ),
    "additional_notes_hint": MessageLookupByLibrary.simpleMessage(
      "הזן הערות נוספות...",
    ),
    "address": MessageLookupByLibrary.simpleMessage("הכתובת"),
    "addressDetails": MessageLookupByLibrary.simpleMessage("פרטי כתובת"),
    "address_details": MessageLookupByLibrary.simpleMessage("פרטי כתובת"),
    "address_hint": MessageLookupByLibrary.simpleMessage(
      "כתובת מלאה (רחוב ומספר בית, עיר)",
    ),
    "address_label": MessageLookupByLibrary.simpleMessage("הכתובת"),
    "address_required": MessageLookupByLibrary.simpleMessage(
      "חובה להזין כתובת",
    ),
    "address_verification_desc": MessageLookupByLibrary.simpleMessage(
      "אימות הכתובת מסייע לנו להתאים עבורך רופאים זמינים באזורך.",
    ),
    "adjust_goals": MessageLookupByLibrary.simpleMessage("התאם יעדים ›"),
    "administration_details": MessageLookupByLibrary.simpleMessage("פרטי המתן"),
    "age_label": MessageLookupByLibrary.simpleMessage("הגיל"),
    "agree_terms": MessageLookupByLibrary.simpleMessage(
      "אני מסכים לתנאים וההגבלות",
    ),
    "ai_assistant_active": MessageLookupByLibrary.simpleMessage("עוזר AI פעיל"),
    "ai_critical_flags": MessageLookupByLibrary.simpleMessage(
      "דגלים קריטיים של AI",
    ),
    "ai_health_insight": MessageLookupByLibrary.simpleMessage(
      "תובנת בריאות בינה מלאכותית",
    ),
    "ai_score_label": MessageLookupByLibrary.simpleMessage(
      "ציון בינה מלאכותית",
    ),
    "airConditioning": MessageLookupByLibrary.simpleMessage("מיזוג אוויר"),
    "alerts": MessageLookupByLibrary.simpleMessage("התראות"),
    "all": MessageLookupByLibrary.simpleMessage("כל אחד"),
    "allergies_label": MessageLookupByLibrary.simpleMessage("אלרגיות"),
    "allergy_warning_label": MessageLookupByLibrary.simpleMessage(
      "אזהרת אלרגיה",
    ),
    "allow_data_exchange": MessageLookupByLibrary.simpleMessage(
      "אפשר חילופי נתונים עם שותפים",
    ),
    "almostDoneContinueFillingOutTheInformation":
        MessageLookupByLibrary.simpleMessage("כמעט סיימנו. המשך למלא את המידע"),
    "alreadyHaveAccount": MessageLookupByLibrary.simpleMessage(
      "יש לך כבר חשבון?",
    ),
    "alreadyHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "יש לי כבר חשבון,",
    ),
    "already_have_account": MessageLookupByLibrary.simpleMessage(
      "יש לך כבר חשבון?",
    ),
    "amount_label": MessageLookupByLibrary.simpleMessage("סכום"),
    "amount_reserved": MessageLookupByLibrary.simpleMessage(
      "שריינו את הסכום באמצעות Xescrow",
    ),
    "and": MessageLookupByLibrary.simpleMessage("ו"),
    "apartment_label": MessageLookupByLibrary.simpleMessage("דירה"),
    "apartment_number": MessageLookupByLibrary.simpleMessage("מספר דירה"),
    "apartment_number_hint": MessageLookupByLibrary.simpleMessage("מספר דירה"),
    "app_brand_name": MessageLookupByLibrary.simpleMessage("הוספדייל אחות"),
    "app_version": MessageLookupByLibrary.simpleMessage("גרסת האפליקציה"),
    "appointments_history": MessageLookupByLibrary.simpleMessage("רשום פגישות"),
    "approved": MessageLookupByLibrary.simpleMessage("קביל"),
    "areYouSureYouWantToCloseTheApp": MessageLookupByLibrary.simpleMessage(
      "האם אתה בטוח שברצונך לסגור את היישום?",
    ),
    "areYouSureYouWantToDeleteYourAccount":
        MessageLookupByLibrary.simpleMessage(
          "האם אתה בטוח שברצונך למחוק את חשבונך?",
        ),
    "areYouWastingYourTimeLookingForSpareParts":
        MessageLookupByLibrary.simpleMessage(
          "מבזבזים זמן בחיפוש אחר חלקי חילוף?\nב-Hospedale אספנו עבורכם את הטובים והמשתלמים ביותר",
        ),
    "are_you_sure_exit": MessageLookupByLibrary.simpleMessage(
      "האם אתה בטוח שאתה רוצה לצאת?",
    ),
    "arrived_at_location": MessageLookupByLibrary.simpleMessage("הגעתם לאתר."),
    "arrived_label": MessageLookupByLibrary.simpleMessage("הגיע"),
    "arrived_step": MessageLookupByLibrary.simpleMessage("הגיע"),
    "arthritis": MessageLookupByLibrary.simpleMessage("דלקת פרקים"),
    "assessment_caps": MessageLookupByLibrary.simpleMessage("הערכה"),
    "assessment_diagnosis": MessageLookupByLibrary.simpleMessage("הערכה/אבחון"),
    "assessment_diagnosis_hint": MessageLookupByLibrary.simpleMessage(
      "הערכה/אבחון",
    ),
    "assign_substitute": MessageLookupByLibrary.simpleMessage("הקצה מחליף"),
    "assigned_label": MessageLookupByLibrary.simpleMessage("שויך"),
    "assigned_patients_label": MessageLookupByLibrary.simpleMessage(
      "מטופלים משויכים",
    ),
    "assigned_provider": MessageLookupByLibrary.simpleMessage("רופא מטפל"),
    "assigned_step": MessageLookupByLibrary.simpleMessage("שויך"),
    "assist_desc": MessageLookupByLibrary.simpleMessage(
      "אנחנו כאן כדי לעזור לך בכל שאלה או דאגה שיש לך.",
    ),
    "asthma": MessageLookupByLibrary.simpleMessage("אסתמה"),
    "auction": MessageLookupByLibrary.simpleMessage("מכירה פומבית"),
    "auctions": MessageLookupByLibrary.simpleMessage("מכירות פומביות"),
    "authorization_medical_procedures": MessageLookupByLibrary.simpleMessage(
      "הרשאה לפרוצדורות רפואיות",
    ),
    "availability_available": MessageLookupByLibrary.simpleMessage("זמין"),
    "availability_busy": MessageLookupByLibrary.simpleMessage("עסוק"),
    "availability_offline": MessageLookupByLibrary.simpleMessage("לא מחובר"),
    "availability_status_label": MessageLookupByLibrary.simpleMessage("זמינות"),
    "availability_title": MessageLookupByLibrary.simpleMessage("זמינות"),
    "available": MessageLookupByLibrary.simpleMessage("זמין"),
    "available_assignments_caps": MessageLookupByLibrary.simpleMessage(
      "משימות זמינות",
    ),
    "available_balance_caps": MessageLookupByLibrary.simpleMessage(
      "יתרה זמינה",
    ),
    "available_caps": MessageLookupByLibrary.simpleMessage("זמין"),
    "available_for_payout_caps": MessageLookupByLibrary.simpleMessage(
      "זמין למשיכה",
    ),
    "available_label": MessageLookupByLibrary.simpleMessage("זמין"),
    "available_label_caps": MessageLookupByLibrary.simpleMessage("זמין"),
    "available_services": MessageLookupByLibrary.simpleMessage(
      "שירותים זמינים",
    ),
    "average_rating": MessageLookupByLibrary.simpleMessage("דירוג ממוצע"),
    "awaiting_check_in": MessageLookupByLibrary.simpleMessage("מחכה לצ\'ק אין"),
    "awaiting_signature": MessageLookupByLibrary.simpleMessage("ממתין לחתימה"),
    "awaiting_start": MessageLookupByLibrary.simpleMessage("מחכה להתחיל"),
    "awaiting_verification": MessageLookupByLibrary.simpleMessage(
      "ממתין לאימות",
    ),
    "awayFromYourLocation": m2,
    "back": MessageLookupByLibrary.simpleMessage("חזור"),
    "back_label": MessageLookupByLibrary.simpleMessage("חזרה"),
    "back_to_dashboard": MessageLookupByLibrary.simpleMessage(
      "חזור ללוח הבקרה",
    ),
    "back_to_dashboard_button": MessageLookupByLibrary.simpleMessage(
      "חזור ללוח הבקרה",
    ),
    "back_to_login_button": MessageLookupByLibrary.simpleMessage("חזרה לכניסה"),
    "back_to_sign_in": MessageLookupByLibrary.simpleMessage("חזרה לכניסה"),
    "bad": MessageLookupByLibrary.simpleMessage("רע"),
    "balcony": MessageLookupByLibrary.simpleMessage("מרפסת"),
    "balconyTerrace": MessageLookupByLibrary.simpleMessage("מרפסת/מרפסת"),
    "bank_card_number": MessageLookupByLibrary.simpleMessage("מספר כרטיס בנק"),
    "bank_details": MessageLookupByLibrary.simpleMessage("דפי בנק"),
    "batch_number_caps": MessageLookupByLibrary.simpleMessage("מספר אצווה"),
    "bathroom": MessageLookupByLibrary.simpleMessage("חדר אמבטיה"),
    "bbqArea": MessageLookupByLibrary.simpleMessage("פינת מנגל"),
    "beTheFirstToReviewThisProperty": MessageLookupByLibrary.simpleMessage(
      "היה הראשון לכתוב חוות דעת על נכס זה",
    ),
    "bedroom": MessageLookupByLibrary.simpleMessage("חדר שינה"),
    "bestConstructionCompanies": MessageLookupByLibrary.simpleMessage(
      "חברות הבנייה הטובות ביותר",
    ),
    "bikeStorage": MessageLookupByLibrary.simpleMessage("חניית אופניים"),
    "bio_about": MessageLookupByLibrary.simpleMessage("ביוגרפיה / אודות"),
    "bio_hint": MessageLookupByLibrary.simpleMessage("תכתוב משהו על עצמך..."),
    "bio_label": MessageLookupByLibrary.simpleMessage("פרופיל אישי"),
    "biometric_vitals": MessageLookupByLibrary.simpleMessage(
      "סימנים ביומטריים",
    ),
    "blog": MessageLookupByLibrary.simpleMessage("בלוג"),
    "blood_glucose": MessageLookupByLibrary.simpleMessage("רמת סוכר בדם"),
    "blood_group": MessageLookupByLibrary.simpleMessage("סוג דם"),
    "blood_group_label": MessageLookupByLibrary.simpleMessage("סוג דם"),
    "blood_pressure": MessageLookupByLibrary.simpleMessage("לחץ דם"),
    "blood_pressure_label": MessageLookupByLibrary.simpleMessage("לחץ דם"),
    "blood_type_label": MessageLookupByLibrary.simpleMessage("סוג דם"),
    "book_now": MessageLookupByLibrary.simpleMessage("הזמינו עכשיו"),
    "book_visit": MessageLookupByLibrary.simpleMessage("הזמנת ביקור"),
    "booked_on": MessageLookupByLibrary.simpleMessage("הוזמן ב"),
    "booking_fee_label": MessageLookupByLibrary.simpleMessage("עלות השירות"),
    "booking_successful": MessageLookupByLibrary.simpleMessage(
      "ההזמנה בוצעה בהצלחה!",
    ),
    "booking_total": MessageLookupByLibrary.simpleMessage("הזמנה מלאה"),
    "booking_total_label": MessageLookupByLibrary.simpleMessage("סה\"כ לתשלום"),
    "bookings": MessageLookupByLibrary.simpleMessage("הזמנות"),
    "bookmarks": MessageLookupByLibrary.simpleMessage("מועדפים"),
    "bp_diastolic_hint": MessageLookupByLibrary.simpleMessage("לדוגמה: 80"),
    "bp_systolic_hint": MessageLookupByLibrary.simpleMessage("לדוגמה: 120"),
    "bpm_unit": MessageLookupByLibrary.simpleMessage("פעימות/דקה"),
    "brief": MessageLookupByLibrary.simpleMessage("תקציר"),
    "buildingNumber": MessageLookupByLibrary.simpleMessage("מספר בניין"),
    "busy": MessageLookupByLibrary.simpleMessage("עסוק"),
    "buy": MessageLookupByLibrary.simpleMessage("מכירה"),
    "buyerInformation": MessageLookupByLibrary.simpleMessage("מידע על הקונה"),
    "buyer_information": MessageLookupByLibrary.simpleMessage("מידע על הקונה"),
    "by_label": MessageLookupByLibrary.simpleMessage("על ידי"),
    "cableTV": MessageLookupByLibrary.simpleMessage("טלוויזיה בכבלים"),
    "cafeteria": MessageLookupByLibrary.simpleMessage("קפטריה"),
    "call": MessageLookupByLibrary.simpleMessage("שיחה"),
    "callNow": MessageLookupByLibrary.simpleMessage("התקשר עכשיו"),
    "callNowOnWhatsapp": MessageLookupByLibrary.simpleMessage(
      "התקשרו עכשיו ב-WhatsApp",
    ),
    "call_action": MessageLookupByLibrary.simpleMessage("תקשורת"),
    "call_ended": MessageLookupByLibrary.simpleMessage("השיחה הסתיימה"),
    "call_label": MessageLookupByLibrary.simpleMessage("התקשרות"),
    "call_patient": MessageLookupByLibrary.simpleMessage("קשר למטופל"),
    "call_patient_button": MessageLookupByLibrary.simpleMessage(
      "התקשרות למטופל",
    ),
    "call_setup_failed": MessageLookupByLibrary.simpleMessage(
      "לא ניתן היה להתחיל את השיחה. נסו שוב.",
    ),
    "camera_permission_required": MessageLookupByLibrary.simpleMessage(
      "נדרשת הרשאת מצלמה לשיחת וידאו זו.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("ביטול"),
    "cancel_booking": MessageLookupByLibrary.simpleMessage("ביטול הזמנה"),
    "cancel_button": MessageLookupByLibrary.simpleMessage("ביטול"),
    "cannot_proceed": MessageLookupByLibrary.simpleMessage("לא יכול להמשיך"),
    "cannot_proceed_button": MessageLookupByLibrary.simpleMessage(
      "לא יכול להמשיך",
    ),
    "cannot_proceed_label": MessageLookupByLibrary.simpleMessage(
      "לא ניתן להמשיך",
    ),
    "carChargingStations": MessageLookupByLibrary.simpleMessage(
      "עמדות טעינה לרכב חשמלי",
    ),
    "carak": MessageLookupByLibrary.simpleMessage("Hospedale"),
    "card_method": MessageLookupByLibrary.simpleMessage("כרטיס"),
    "card_method_desc": MessageLookupByLibrary.simpleMessage(
      "שלם בצורה מאובטחת באמצעות כרטיס האשראי שלך",
    ),
    "card_number": MessageLookupByLibrary.simpleMessage("מספר כרטיס בנק"),
    "care_package_label": MessageLookupByLibrary.simpleMessage("חבילת טיפול"),
    "care_plan_label": MessageLookupByLibrary.simpleMessage("תוכנית טיפול"),
    "case_id_label": MessageLookupByLibrary.simpleMessage("מספר תיק"),
    "case_prefix": MessageLookupByLibrary.simpleMessage("תיק"),
    "cash_label": MessageLookupByLibrary.simpleMessage("מזומן"),
    "cash_method": MessageLookupByLibrary.simpleMessage("מזומנים"),
    "cash_method_desc": MessageLookupByLibrary.simpleMessage(
      "שלם מזומן לרופא עם ההגעה",
    ),
    "cash_subtitle": MessageLookupByLibrary.simpleMessage(
      "תשלום במזומן לרופא בעת הביקור",
    ),
    "categories": MessageLookupByLibrary.simpleMessage("קטגוריות"),
    "category": MessageLookupByLibrary.simpleMessage("קטגוריה"),
    "category_required": MessageLookupByLibrary.simpleMessage(
      "חובה לבחור קטגוריה",
    ),
    "certify_documentation_accurate": MessageLookupByLibrary.simpleMessage(
      "אני מאשר בזאת שהמידע הקליני שסופק לעיל מדויק ככל הידוע לי ופועל לפי פרוטוקול הטיפול הקבוע.",
    ),
    "changePassRequestSuccess": MessageLookupByLibrary.simpleMessage(
      "הבקשה לשינוי הסיסמה שלך נשלחה למנהלי המערכת, והם יצרו איתך קשר בהקדם",
    ),
    "changePassword": MessageLookupByLibrary.simpleMessage("הגדר סיסמה חדשה"),
    "changeStatus": MessageLookupByLibrary.simpleMessage("שנה סטטוס"),
    "change_language": MessageLookupByLibrary.simpleMessage("שנה שפה"),
    "change_photo": MessageLookupByLibrary.simpleMessage("שנה תמונה"),
    "changedMyMind": MessageLookupByLibrary.simpleMessage("שיניתי את דעתי"),
    "chart_label": MessageLookupByLibrary.simpleMessage("תיק רפואי"),
    "chat": MessageLookupByLibrary.simpleMessage("שיחה"),
    "chat_with_doctor": MessageLookupByLibrary.simpleMessage(
      "צ\'אט עם הרופא המטפל",
    ),
    "chat_with_support": MessageLookupByLibrary.simpleMessage(
      "צ\'אט עם צוות התמיכה",
    ),
    "chats": MessageLookupByLibrary.simpleMessage("שיחות"),
    "checkOutThisAd": MessageLookupByLibrary.simpleMessage(
      "בדוק את המודעה הזו",
    ),
    "checkPrivacy": MessageLookupByLibrary.simpleMessage(
      "על ידי יצירת חשבון, אתה מסכים לכל התנאים וההגבלות שלנו",
    ),
    "checklist_at_least_8": MessageLookupByLibrary.simpleMessage(
      "לפחות 8 תווים",
    ),
    "checklist_one_number": MessageLookupByLibrary.simpleMessage(
      "כלול לפחות מספר אחד",
    ),
    "checklist_special_char": MessageLookupByLibrary.simpleMessage(
      "כלול לפחות תו מיוחד אחד (@#!)",
    ),
    "checkout_title": MessageLookupByLibrary.simpleMessage("קופה ותשלום"),
    "chief_complaint": MessageLookupByLibrary.simpleMessage("תלונה עיקרית"),
    "chief_complaint_hint": MessageLookupByLibrary.simpleMessage(
      "תלונה עיקרית",
    ),
    "choose_doctor_hint": MessageLookupByLibrary.simpleMessage(
      "בחר רופא מהרשימה...",
    ),
    "choose_from_gallery": MessageLookupByLibrary.simpleMessage(
      "בחירה מהגלריה",
    ),
    "choose_from_list": MessageLookupByLibrary.simpleMessage("בחר מהרשימה"),
    "choose_payment_header": MessageLookupByLibrary.simpleMessage(
      "בחירת אמצעי תשלום",
    ),
    "choose_payment_subtitle": MessageLookupByLibrary.simpleMessage(
      "בחר את אמצעי התשלום המועדף עליך עבור ביקור הבית של הרופא.",
    ),
    "chronic_conditions": MessageLookupByLibrary.simpleMessage("מחלות כרוניות"),
    "chronic_conditions_label": MessageLookupByLibrary.simpleMessage(
      "מחלות כרוניות",
    ),
    "chronological_journey": MessageLookupByLibrary.simpleMessage(
      "מסע כרונולוגי של המטופל והיסטוריה רפואית.",
    ),
    "city": MessageLookupByLibrary.simpleMessage("עיר"),
    "city_hint": MessageLookupByLibrary.simpleMessage("עיר"),
    "class_private": MessageLookupByLibrary.simpleMessage("פרטי"),
    "class_public": MessageLookupByLibrary.simpleMessage("ציבורי"),
    "classification": MessageLookupByLibrary.simpleMessage("סיווג"),
    "clear": MessageLookupByLibrary.simpleMessage("נקה"),
    "clear_pad": MessageLookupByLibrary.simpleMessage("נקה לוח"),
    "clinical_assessment_caps": MessageLookupByLibrary.simpleMessage(
      "הערכה קלינית",
    ),
    "clinical_findings": MessageLookupByLibrary.simpleMessage("תוצאות"),
    "clinical_findings_hint": MessageLookupByLibrary.simpleMessage(
      "תוצאות קליניות",
    ),
    "clinical_forms": MessageLookupByLibrary.simpleMessage("טפסים קליניים"),
    "clinical_insights_history": MessageLookupByLibrary.simpleMessage(
      "תובנות קליניות והיסטוריה",
    ),
    "clinical_not_available_yet": MessageLookupByLibrary.simpleMessage(
      "אין עדיין יומנים זמינים - התכונה תגיע בקרוב.",
    ),
    "clinical_notes": MessageLookupByLibrary.simpleMessage("הערות קליניות"),
    "clinical_notes_label": MessageLookupByLibrary.simpleMessage("הערות"),
    "clinical_portal_active": MessageLookupByLibrary.simpleMessage(
      "התיק הרפואי הדיגיטלי שלך",
    ),
    "clinical_portal_desc": MessageLookupByLibrary.simpleMessage(
      "כאן תוכל לצפות בתיק הרפואי הרשמי שלך, במעקבי המדדים ובמרשמים פעילים שנחתמו על ידי הרופא המטפל.",
    ),
    "clinical_report": MessageLookupByLibrary.simpleMessage("דווח"),
    "clinical_search_hint": MessageLookupByLibrary.simpleMessage(
      "חיפוש לפי שם יומן, מטופל או מדיניות...",
    ),
    "clinical_timeline_label": MessageLookupByLibrary.simpleMessage(
      "ציר זמן קליני",
    ),
    "clinically_signed": MessageLookupByLibrary.simpleMessage(
      "חתום על ידי רופא",
    ),
    "clock_in_label": MessageLookupByLibrary.simpleMessage("התחלת משמרת"),
    "clock_out_label": MessageLookupByLibrary.simpleMessage("סיום משמרת"),
    "clocked_in_label": MessageLookupByLibrary.simpleMessage("במשמרת"),
    "clocked_out_label": MessageLookupByLibrary.simpleMessage("לא במשמרת"),
    "clubhouse": MessageLookupByLibrary.simpleMessage("מועדון חברתי"),
    "codeResend": MessageLookupByLibrary.simpleMessage("הקוד נשלח שוב"),
    "codeResendError": MessageLookupByLibrary.simpleMessage(
      "אירעה שגיאה בעת שליחת הקוד מחדש",
    ),
    "code_hint": MessageLookupByLibrary.simpleMessage("קוד"),
    "come_back": MessageLookupByLibrary.simpleMessage("חזור"),
    "comment": MessageLookupByLibrary.simpleMessage("הערה"),
    "comments_optional": MessageLookupByLibrary.simpleMessage(
      "הערות (אופציונלי)",
    ),
    "common_cancel": MessageLookupByLibrary.simpleMessage("ביטול"),
    "common_confirm": MessageLookupByLibrary.simpleMessage("אישור"),
    "common_error": MessageLookupByLibrary.simpleMessage("שגיאה"),
    "common_next": MessageLookupByLibrary.simpleMessage("הבא"),
    "common_no": MessageLookupByLibrary.simpleMessage("לא"),
    "common_ok": MessageLookupByLibrary.simpleMessage("טוב"),
    "common_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "משהו השתבש. אנא הפעל מחדש את היישום.",
    ),
    "common_success": MessageLookupByLibrary.simpleMessage("הצלחה"),
    "common_yes": MessageLookupByLibrary.simpleMessage("כן"),
    "communityGarden": MessageLookupByLibrary.simpleMessage("גינה קהילתית"),
    "compareBetweenItems": MessageLookupByLibrary.simpleMessage("השוו מוצרים"),
    "complete_assessment": MessageLookupByLibrary.simpleMessage("סיים הערכה"),
    "complete_booking": MessageLookupByLibrary.simpleMessage("השלמת הזמנה"),
    "complete_payment": MessageLookupByLibrary.simpleMessage("השלמת תשלום"),
    "complete_previous_step_first": MessageLookupByLibrary.simpleMessage(
      "יש להשלים את השלב הקודם תחילה.",
    ),
    "complete_request": MessageLookupByLibrary.simpleMessage(
      "השלם את ההזמנה שלך",
    ),
    "complete_visit": MessageLookupByLibrary.simpleMessage("ביקור שלם"),
    "complete_visit_btn": MessageLookupByLibrary.simpleMessage("סיום הביקור"),
    "complete_visit_confirm_desc": MessageLookupByLibrary.simpleMessage(
      "האם אתה בטוח שברצונך לסמן את הביקור הזה כהושלם? לא ניתן לבטל פעולה זו.",
    ),
    "complete_visit_label": MessageLookupByLibrary.simpleMessage("השלמת ביקור"),
    "completed_label": MessageLookupByLibrary.simpleMessage("להשלים"),
    "completed_tab": MessageLookupByLibrary.simpleMessage("הושלמו"),
    "completed_visits_label": MessageLookupByLibrary.simpleMessage(
      "ביקורים שהושלמו",
    ),
    "completion_rate": MessageLookupByLibrary.simpleMessage("שיעור השלמה"),
    "compliance_version": MessageLookupByLibrary.simpleMessage(
      "גרסת תאימות 4.2.0 • עודכן לאחרונה: 24 באוקטובר 2023",
    ),
    "conciergeService": MessageLookupByLibrary.simpleMessage(
      "שירות קונסיירז\'",
    ),
    "conferenceRooms": MessageLookupByLibrary.simpleMessage("חדרי ישיבות"),
    "confirm": MessageLookupByLibrary.simpleMessage("אישור"),
    "confirmPassword": MessageLookupByLibrary.simpleMessage("אשר את הסיסמה"),
    "confirm_address_header": MessageLookupByLibrary.simpleMessage(
      "אישור כתובת לביקור",
    ),
    "confirm_administration": MessageLookupByLibrary.simpleMessage("אשר מתן"),
    "confirm_complete_treatment_desc": MessageLookupByLibrary.simpleMessage(
      "פעולה זו תסמן את הטיפול כהושלם עבור ביקור זה.",
    ),
    "confirm_continue": MessageLookupByLibrary.simpleMessage("אשרו ועקבו"),
    "confirm_mark_arrived_desc": MessageLookupByLibrary.simpleMessage(
      "פעולה זו תסמן אותך כמי שהגיע למיקום המטופל.",
    ),
    "confirm_new_password_hint": MessageLookupByLibrary.simpleMessage(
      "חזור על הסיסמה החדשה",
    ),
    "confirm_new_password_label": MessageLookupByLibrary.simpleMessage(
      "אשר את הסיסמה החדשה",
    ),
    "confirm_order": MessageLookupByLibrary.simpleMessage("אשר את ההזמנה"),
    "confirm_password": MessageLookupByLibrary.simpleMessage("אשר את הסיסמה"),
    "confirm_pay": MessageLookupByLibrary.simpleMessage("אישור ותשלום מאובטח"),
    "confirm_quick_booking": MessageLookupByLibrary.simpleMessage(
      "אישור הזמנה מהירה",
    ),
    "confirm_read": MessageLookupByLibrary.simpleMessage(
      "אני מאשר שקראתי ומסכים",
    ),
    "confirm_request": MessageLookupByLibrary.simpleMessage("אישור בקשה"),
    "confirm_start_treatment_desc": MessageLookupByLibrary.simpleMessage(
      "פעולה זו תתחיל את טיימר הטיפול עבור ביקור זה.",
    ),
    "connecting_call": MessageLookupByLibrary.simpleMessage("מתחבר..."),
    "consent_confirmed": MessageLookupByLibrary.simpleMessage(
      "הסכמה לטיפול אושרה ונחתמה",
    ),
    "consent_confirmed_signed": MessageLookupByLibrary.simpleMessage(
      "הסכמה לטיפול אושרה ונחתמה",
    ),
    "consent_required": MessageLookupByLibrary.simpleMessage(
      "יש לאשר את הסכמת המטופל לפני ההמשך",
    ),
    "consent_treatment_label": MessageLookupByLibrary.simpleMessage(
      "הסכמה לטיפול",
    ),
    "consents_and_legal": MessageLookupByLibrary.simpleMessage("אישורים וחוקי"),
    "consents_legal_label": MessageLookupByLibrary.simpleMessage(
      "אישורים וחוקי",
    ),
    "constructionCompanies": MessageLookupByLibrary.simpleMessage(
      "חברות בנייה",
    ),
    "contactUs": MessageLookupByLibrary.simpleMessage("צור איתנו קשר"),
    "contact_medical": MessageLookupByLibrary.simpleMessage("קשר ורפואה"),
    "contact_provider": MessageLookupByLibrary.simpleMessage("צור קשר עם הספק"),
    "contact_support": MessageLookupByLibrary.simpleMessage(
      "פנייה לצוות התמיכה",
    ),
    "contact_us": MessageLookupByLibrary.simpleMessage("צור איתנו קשר"),
    "continueAsAGuest": MessageLookupByLibrary.simpleMessage("המשך כאורח"),
    "continueBtn": MessageLookupByLibrary.simpleMessage("מעקב"),
    "continue_apple": MessageLookupByLibrary.simpleMessage("המשך עם Apple"),
    "continue_google": MessageLookupByLibrary.simpleMessage("המשך עם Google"),
    "continue_to_assessment": MessageLookupByLibrary.simpleMessage(
      "המשך להערכה",
    ),
    "continue_to_booking": MessageLookupByLibrary.simpleMessage(
      "המשך להזמנת ביקור רופא",
    ),
    "copy_monday_to_all": MessageLookupByLibrary.simpleMessage(
      "העתק שני לכולם",
    ),
    "could_not_launch_maps": MessageLookupByLibrary.simpleMessage(
      "לא ניתן לפתוח מפות",
    ),
    "coupon_code": MessageLookupByLibrary.simpleMessage("הוסף קוד קופון"),
    "coverage_label": MessageLookupByLibrary.simpleMessage("כיסוי"),
    "coverage_zones_label": MessageLookupByLibrary.simpleMessage("אזורי כיסוי"),
    "createAccount": MessageLookupByLibrary.simpleMessage("צור חשבון"),
    "createAd": MessageLookupByLibrary.simpleMessage("הוסף פרסומת"),
    "createAdFormIndividuals": MessageLookupByLibrary.simpleMessage(
      "טופס להוספת פרסומת (יחידים)",
    ),
    "createNewAccount": MessageLookupByLibrary.simpleMessage("צור חשבון חדש"),
    "create_account": MessageLookupByLibrary.simpleMessage("יצירת חשבון"),
    "create_new_password_desc": MessageLookupByLibrary.simpleMessage(
      "הסיסמה החדשה שלך חייבת להיות ייחודית ושונה מהסיסמאות הקודמות שלך.",
    ),
    "create_new_password_title": MessageLookupByLibrary.simpleMessage(
      "צור סיסמה חדשה",
    ),
    "created_at_label": MessageLookupByLibrary.simpleMessage("הוזמן"),
    "credentials_label": MessageLookupByLibrary.simpleMessage("הסמכות"),
    "credentials_subtitle": MessageLookupByLibrary.simpleMessage(
      "נהל את הרישיונות הרפואיים, ההסמכות ומסמכי הציות שלך.",
    ),
    "credentials_title": MessageLookupByLibrary.simpleMessage(
      "תעודות מקצועיות",
    ),
    "critical_allergies_label": MessageLookupByLibrary.simpleMessage(
      "אלרגיות קריטיות",
    ),
    "critical_lab_result": MessageLookupByLibrary.simpleMessage(
      "תוצאת מעבדה קריטית",
    ),
    "critical_label": MessageLookupByLibrary.simpleMessage("קריטי"),
    "current_balance_label": MessageLookupByLibrary.simpleMessage(
      "יתרה נוכחית",
    ),
    "current_medications": MessageLookupByLibrary.simpleMessage(
      "תרופות עדכניות",
    ),
    "current_medications_label": MessageLookupByLibrary.simpleMessage(
      "תרופות עדכניות",
    ),
    "current_orders": MessageLookupByLibrary.simpleMessage("הזמנות נוכחיות"),
    "current_status_label": MessageLookupByLibrary.simpleMessage("מצב נוכחי"),
    "custom_allergy_name": MessageLookupByLibrary.simpleMessage(
      "רגישות מותאמת אישית",
    ),
    "cvv": MessageLookupByLibrary.simpleMessage("CVV"),
    "cvv_code": MessageLookupByLibrary.simpleMessage("קוד CVV"),
    "dark_mode": MessageLookupByLibrary.simpleMessage("מצב כהה"),
    "data_collection_content": MessageLookupByLibrary.simpleMessage(
      "אנו אוספים מידע שאתם מספקים ישירות בעת יצירת חשבון, עדכון פרופיל או יצירת קשר. זה עשוי לכלול:\n\n• נתוני זהות (שם, שם משתמש או מזהה דומה)\n• פרטי קשר (דוא\"ל, כתובת לחיוב, מספר טלפון)\n• נתונים טכניים (כתובת IP, נתוני התחברות, סוג וגרסת דפדפן)",
    ),
    "data_collection_title": MessageLookupByLibrary.simpleMessage(
      "איסוף נתונים",
    ),
    "data_completeness": MessageLookupByLibrary.simpleMessage("שלמות נתונים"),
    "data_review": MessageLookupByLibrary.simpleMessage("סקירת נתונים"),
    "data_security_content": MessageLookupByLibrary.simpleMessage(
      "קבענו אמצעי אבטחה מתאימים כדי למנוע מהנתונים האישיים שלך לאבד בטעות, להשתמש בהם או לגשת אליהם באופן לא מורשה. אנו מגבילים את הגישה לנתונים האישיים שלך לאותם עובדים, סוכנים וקבלנים שיש להם צורך עסקי לדעת.",
    ),
    "data_security_title": MessageLookupByLibrary.simpleMessage("אבטחת מידע"),
    "dateOfBirth": MessageLookupByLibrary.simpleMessage("תאריך לידה"),
    "date_label": MessageLookupByLibrary.simpleMessage("התאריך"),
    "date_of_birth": MessageLookupByLibrary.simpleMessage("תאריך לידה"),
    "day_of_week": MessageLookupByLibrary.simpleMessage("יום בשבוע"),
    "ddx_suggestions": MessageLookupByLibrary.simpleMessage(
      "הצעות אבחנה מבדלת",
    ),
    "decline_button": MessageLookupByLibrary.simpleMessage("דחה"),
    "decline_label": MessageLookupByLibrary.simpleMessage("דחה"),
    "delete": MessageLookupByLibrary.simpleMessage("מחק"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("מחק חשבון"),
    "deleteAd": MessageLookupByLibrary.simpleMessage("מחק מודעה"),
    "delete_account": MessageLookupByLibrary.simpleMessage("מחיקת חשבון"),
    "delete_account_confirm": MessageLookupByLibrary.simpleMessage(
      "אני מאשר את מחיקת החשבון שלי",
    ),
    "delete_account_desc": MessageLookupByLibrary.simpleMessage(
      "מחיקת חשבונך תסיר את כל פרטיך האישיים והרשומות הרפואיות שלך ממערכתנו. האם אתה בטוח שברצונך למחוק את חשבונך?",
    ),
    "delete_allergy_confirm": MessageLookupByLibrary.simpleMessage(
      "האם אתה בטוח שברצונך להסיר את הרגישות הזו מהפרופיל שלך?",
    ),
    "delete_allergy_title": MessageLookupByLibrary.simpleMessage("מחק רגישות"),
    "delete_vital_confirm": MessageLookupByLibrary.simpleMessage(
      "האם אתה בטוח שברצונך למחוק את רשומת המדדים הזו?",
    ),
    "delivery_clinic": MessageLookupByLibrary.simpleMessage("טיפול במרפאה"),
    "delivery_home": MessageLookupByLibrary.simpleMessage("ביקור בית"),
    "delivery_type": MessageLookupByLibrary.simpleMessage("סוג השירות"),
    "describe_reaction_hint": MessageLookupByLibrary.simpleMessage(
      "תאר את תגובתך...",
    ),
    "description": MessageLookupByLibrary.simpleMessage("תיאור"),
    "destination_label": MessageLookupByLibrary.simpleMessage("יעד"),
    "detect_location_error": m3,
    "diabetes": MessageLookupByLibrary.simpleMessage("סוכרת"),
    "diastolic": MessageLookupByLibrary.simpleMessage("דיאסטולי"),
    "diastolic_label": MessageLookupByLibrary.simpleMessage("דיאסטולי"),
    "didntReceiveTheVerificationCoderesendTheVerificationCode":
        MessageLookupByLibrary.simpleMessage(
          "לא קיבלתם את קוד האימות? <a>שלחו שוב את קוד האימות</a>",
        ),
    "didnt_receive_code": MessageLookupByLibrary.simpleMessage(
      "לא קיבלת את ההודעה?",
    ),
    "directions_action": MessageLookupByLibrary.simpleMessage("כיוונים"),
    "directions_label": MessageLookupByLibrary.simpleMessage("כיוונים"),
    "dispatch_help": MessageLookupByLibrary.simpleMessage("שלח עזרה"),
    "displayAd": MessageLookupByLibrary.simpleMessage("צפו במודעה"),
    "distance_label": MessageLookupByLibrary.simpleMessage("מרחק"),
    "distance_tracking_active": MessageLookupByLibrary.simpleMessage(
      "מעקב מרחק פעיל.",
    ),
    "dizziness_option": MessageLookupByLibrary.simpleMessage("סחרחורת"),
    "doNotLetTheCostStopYou": MessageLookupByLibrary.simpleMessage(
      "אל תתנו לעלות לעצור אתכם... עם Hospedale",
    ),
    "doNotShowAgain": MessageLookupByLibrary.simpleMessage("אל תראה את זה שוב"),
    "dob_hint": MessageLookupByLibrary.simpleMessage("שנה-חודש-יום"),
    "dob_label": MessageLookupByLibrary.simpleMessage("תאריך לידה"),
    "dob_short": MessageLookupByLibrary.simpleMessage("תאריך לידה"),
    "doctor": MessageLookupByLibrary.simpleMessage("רופא"),
    "doctor_info": MessageLookupByLibrary.simpleMessage("פרטי רופא"),
    "doctor_label": MessageLookupByLibrary.simpleMessage("רופא"),
    "doctor_signature": MessageLookupByLibrary.simpleMessage(
      "חתימת הרופא (שם)",
    ),
    "doctor_signature_hint": MessageLookupByLibrary.simpleMessage(
      "חתימת הרופא",
    ),
    "doctor_visit": MessageLookupByLibrary.simpleMessage("ביקור רופא"),
    "documentation_forms": MessageLookupByLibrary.simpleMessage("תיעוד וטפסים"),
    "documentation_label": MessageLookupByLibrary.simpleMessage("תיעוד"),
    "documentation_submitted": MessageLookupByLibrary.simpleMessage(
      "התיעוד נשלח בהצלחה",
    ),
    "dogPark": MessageLookupByLibrary.simpleMessage("פארק כלבים"),
    "done_btn": MessageLookupByLibrary.simpleMessage("אישור"),
    "done_label": MessageLookupByLibrary.simpleMessage("בוצע"),
    "dontHaveAnAccount": MessageLookupByLibrary.simpleMessage("אין לי חשבון,"),
    "dont_have_account": MessageLookupByLibrary.simpleMessage(
      "אין לכם חשבון? ",
    ),
    "dose_administered": MessageLookupByLibrary.simpleMessage("מינון שניתן"),
    "dose_hint": MessageLookupByLibrary.simpleMessage("לדוגמה: 40 מ\"ג"),
    "dose_label": MessageLookupByLibrary.simpleMessage("מינון"),
    "down_from": MessageLookupByLibrary.simpleMessage("ירידה מ"),
    "download_pdf": MessageLookupByLibrary.simpleMessage("הורדת PDF"),
    "drip_rate_caps": MessageLookupByLibrary.simpleMessage(
      "קצב הטפטוף (טיפות/דקה)",
    ),
    "duration_label": MessageLookupByLibrary.simpleMessage("משך"),
    "earnings_label": MessageLookupByLibrary.simpleMessage("רווחים ↗"),
    "earnings_label_caps": MessageLookupByLibrary.simpleMessage(
      "רווחים עבור ביקור זה",
    ),
    "earnings_overview_label": MessageLookupByLibrary.simpleMessage("רווחים"),
    "earnings_section_label": MessageLookupByLibrary.simpleMessage("רווחים"),
    "earnings_stat": MessageLookupByLibrary.simpleMessage("רווחים ↗"),
    "earnings_this_visit_caps": MessageLookupByLibrary.simpleMessage(
      "רווחים עבור ביקור זה",
    ),
    "earnings_this_visit_label": MessageLookupByLibrary.simpleMessage(
      "מרוויחים מהביקור הזה",
    ),
    "earnings_title": MessageLookupByLibrary.simpleMessage("רווחים"),
    "edit": MessageLookupByLibrary.simpleMessage("ערוך"),
    "edit_member": MessageLookupByLibrary.simpleMessage("שינוי אישי"),
    "edit_member_details": MessageLookupByLibrary.simpleMessage(
      "ערוך פרטים בודדים",
    ),
    "edit_profile": MessageLookupByLibrary.simpleMessage("ערוך פרופיל"),
    "edit_profile_button": MessageLookupByLibrary.simpleMessage("ערוך פרופיל"),
    "electricity": MessageLookupByLibrary.simpleMessage("חשמל"),
    "elevator": MessageLookupByLibrary.simpleMessage("מעלית"),
    "email": MessageLookupByLibrary.simpleMessage("אימייל"),
    "emailAddress": MessageLookupByLibrary.simpleMessage("כתובת אימייל"),
    "email_address": MessageLookupByLibrary.simpleMessage("כתובת אימייל"),
    "email_label": MessageLookupByLibrary.simpleMessage("אימייל"),
    "email_or_phone": MessageLookupByLibrary.simpleMessage("מייל או מספר נייד"),
    "email_or_phone_hint": MessageLookupByLibrary.simpleMessage(
      "דוגמה: name@email.com או 1+...",
    ),
    "email_or_phone_label": MessageLookupByLibrary.simpleMessage(
      "מייל או מספר טלפון",
    ),
    "emergency_contact": MessageLookupByLibrary.simpleMessage("קשר חירום"),
    "emergency_contact_label": MessageLookupByLibrary.simpleMessage(
      "איש קשר לחירום",
    ),
    "emergency_dispatch": MessageLookupByLibrary.simpleMessage("שליחת חירום"),
    "emergency_dispatch_desc": MessageLookupByLibrary.simpleMessage(
      "הפעל סטטוס בעדיפות גבוהה כדי לסמן זמינות מיידית למקרים דחופים. תקבל עדיפות בתור השליחה.",
    ),
    "emergency_services": MessageLookupByLibrary.simpleMessage("שירותי חירום"),
    "emergency_sos": MessageLookupByLibrary.simpleMessage("SOS חירום"),
    "emergency_standby_label": MessageLookupByLibrary.simpleMessage(
      "כוננות חירום",
    ),
    "emr_coding_label": m4,
    "emr_instruction_status": MessageLookupByLibrary.simpleMessage(
      "הנחיות וסטטוס",
    ),
    "emr_recorded_value": MessageLookupByLibrary.simpleMessage("תוצאה שנמדדה"),
    "emr_tab_all": MessageLookupByLibrary.simpleMessage("הכל"),
    "emr_tab_condition": MessageLookupByLibrary.simpleMessage("אבחנות ומצבים"),
    "emr_tab_medication_request": MessageLookupByLibrary.simpleMessage(
      "מרשמים",
    ),
    "emr_tab_observation": MessageLookupByLibrary.simpleMessage(
      "מדדים רפואיים",
    ),
    "emr_tab_procedure": MessageLookupByLibrary.simpleMessage(
      "טיפולים רפואיים",
    ),
    "en_route_label": MessageLookupByLibrary.simpleMessage("בדרך"),
    "en_route_step": MessageLookupByLibrary.simpleMessage("בדרך"),
    "enabled": MessageLookupByLibrary.simpleMessage("מופעל"),
    "encryption_desc": MessageLookupByLibrary.simpleMessage(
      "כל הנתונים מוצפנים במעבר ובמנוחה באמצעות פרוטוקולי AES-256 בתקן התעשייה.",
    ),
    "end_date": MessageLookupByLibrary.simpleMessage("סוף ההיסטוריה"),
    "end_time": MessageLookupByLibrary.simpleMessage("סוף הזמן"),
    "energyEfficientAppliances": MessageLookupByLibrary.simpleMessage(
      "מכשירי חיסכון באנרגיה",
    ),
    "engineeringOffices": MessageLookupByLibrary.simpleMessage("משרדי הנדסה"),
    "enterBasicDetails": MessageLookupByLibrary.simpleMessage(
      "כתוב את השטח, המטרה, הסוג והפרטים",
    ),
    "enterConfirmationCode": MessageLookupByLibrary.simpleMessage(
      "הזן את קוד האישור",
    ),
    "enterNewPassword": MessageLookupByLibrary.simpleMessage(
      "הזן את הסיסמה החדשה",
    ),
    "enterOtpCode": MessageLookupByLibrary.simpleMessage("הזן את קוד ה-OTP"),
    "enterPriceCorrectly": MessageLookupByLibrary.simpleMessage(
      "הזן נכון את המחיר (תיבה אופציונלית)",
    ),
    "enterThe4NumbersThatWereSentToYourPhone": m5,
    "enterTheCode": MessageLookupByLibrary.simpleMessage("הזן את הקוד"),
    "enter_address_details": MessageLookupByLibrary.simpleMessage(
      "נא להזין פרטי כתובת",
    ),
    "enter_city": MessageLookupByLibrary.simpleMessage("נא להיכנס לעיר"),
    "enter_clinical_indications": MessageLookupByLibrary.simpleMessage(
      "הזן אינדיקציות קליניות, קודי ICD-10, או הוראות ספציפיות...",
    ),
    "enter_condition_name": MessageLookupByLibrary.simpleMessage(
      "הזן את שם התיק",
    ),
    "enter_condition_name_hint": MessageLookupByLibrary.simpleMessage(
      "הזן את שם התיק",
    ),
    "enter_house_number": MessageLookupByLibrary.simpleMessage(
      "נא להזין את מספר הבית",
    ),
    "enter_password_hint": MessageLookupByLibrary.simpleMessage(
      "הזן את הסיסמה",
    ),
    "enter_phone_error": MessageLookupByLibrary.simpleMessage(
      "נא להזין מספר טלפון",
    ),
    "enter_phone_hint": MessageLookupByLibrary.simpleMessage(
      "הזן מספר טלפון (לדוגמה: +201...)",
    ),
    "enter_street_name": MessageLookupByLibrary.simpleMessage(
      "נא להזין את שם הרחוב",
    ),
    "environmentFacilities": MessageLookupByLibrary.simpleMessage(
      "סביבה/מתקנים",
    ),
    "error": MessageLookupByLibrary.simpleMessage("שגיאה"),
    "errorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
      "נתונים לא חוקיים. אנא נסה שוב.",
    ),
    "errorHandler_badRequest": MessageLookupByLibrary.simpleMessage(
      "בקשה לא חוקית. נסה שוב מאוחר יותר.",
    ),
    "errorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
      "שגיאת מטמון. נסה שוב מאוחר יותר.",
    ),
    "errorHandler_conflict": MessageLookupByLibrary.simpleMessage(
      "נמצא סכסוך. נסה שוב מאוחר יותר.",
    ),
    "errorHandler_connectionError": MessageLookupByLibrary.simpleMessage(
      "נכשל החיבור לשרת.",
    ),
    "errorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
      "תם הזמן הקצוב לחיבור לשרת.",
    ),
    "errorHandler_forbidden": MessageLookupByLibrary.simpleMessage(
      "הבקשה נחסמה. נסה שוב מאוחר יותר.",
    ),
    "errorHandler_genericError": MessageLookupByLibrary.simpleMessage(
      "משהו השתבש. אנא נסה שוב מאוחר יותר.",
    ),
    "errorHandler_internalServerError": MessageLookupByLibrary.simpleMessage(
      "משהו השתבש. אנא נסה שוב מאוחר יותר.",
    ),
    "errorHandler_methodNotAllowed": MessageLookupByLibrary.simpleMessage(
      "לא נתמך. אנא נסה שוב מאוחר יותר.",
    ),
    "errorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
      "קישור זה אינו זמין יותר.",
    ),
    "errorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
      "אנא בחר אפשרות כדי להמשיך.",
    ),
    "errorHandler_noContent": MessageLookupByLibrary.simpleMessage(
      "מוצלח אבל ללא תוכן.",
    ),
    "errorHandler_noInternet": MessageLookupByLibrary.simpleMessage(
      "אנא בדוק את חיבור האינטרנט שלך.",
    ),
    "errorHandler_notFound": MessageLookupByLibrary.simpleMessage(
      "הקישור לא נמצא. נסה שוב מאוחר יותר.",
    ),
    "errorHandler_paymentRequired": MessageLookupByLibrary.simpleMessage(
      "נדרש תשלום.",
    ),
    "errorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
      "הפנייה קבועה. השיטה או התוכן לא ישתנו.",
    ),
    "errorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "תם הזמן הקצוב לקבלת נתונים מהשרת.",
    ),
    "errorHandler_requestCancelled": MessageLookupByLibrary.simpleMessage(
      "הבקשה לשרת בוטלה.",
    ),
    "errorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
      "תם הזמן הקצוב לשליחת הנתונים לשרת.",
    ),
    "errorHandler_serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "השרת נמצא בתחזוקה.",
    ),
    "errorHandler_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "משהו השתבש.",
    ),
    "errorHandler_success": MessageLookupByLibrary.simpleMessage("הצלחה"),
    "errorHandler_timeout": MessageLookupByLibrary.simpleMessage(
      "תם הזמן הקצוב לבקשה. נסה שוב מאוחר יותר.",
    ),
    "errorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "יותר מדי בקשות. אנא נסה שוב מאוחר יותר.",
    ),
    "errorHandler_unauthorized": MessageLookupByLibrary.simpleMessage(
      "המשתמש אינו מורשה. נסה שוב מאוחר יותר.",
    ),
    "errorHandler_unavailableForLegalReasons":
        MessageLookupByLibrary.simpleMessage("הגישה נדחתה מסיבות משפטיות."),
    "errorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
      "אירעה שגיאה לא ידועה.",
    ),
    "errorHandler_unprocessableContent": MessageLookupByLibrary.simpleMessage(
      "נתונים בלתי ניתנים לעיבוד. בדוק ונסה שוב.",
    ),
    "errorWidgets_errorCode": MessageLookupByLibrary.simpleMessage("קוד שגיאה"),
    "errorWidgets_errorContext": MessageLookupByLibrary.simpleMessage(
      "פרטי שגיאה",
    ),
    "errorWidgets_errorOccurred": MessageLookupByLibrary.simpleMessage(
      "אירעה שגיאה!",
    ),
    "errorWidgets_errorSummary": MessageLookupByLibrary.simpleMessage(
      "סיכום שגיאה",
    ),
    "errorWidgets_exception": MessageLookupByLibrary.simpleMessage("חריגה"),
    "error_label": MessageLookupByLibrary.simpleMessage("שגיאה"),
    "escalation_required_desc": MessageLookupByLibrary.simpleMessage(
      "סמן למעקב קליני מיידי",
    ),
    "escalation_required_label": MessageLookupByLibrary.simpleMessage(
      "נדרשת הסלמה",
    ),
    "est_time_label": MessageLookupByLibrary.simpleMessage("זמן משוער"),
    "estimated_arrival": MessageLookupByLibrary.simpleMessage("הגעה משוערת"),
    "estimated_compensation": MessageLookupByLibrary.simpleMessage(
      "פיצוי צפוי",
    ),
    "estimated_compensation_label": MessageLookupByLibrary.simpleMessage(
      "פיצוי משוער",
    ),
    "estimated_duration": MessageLookupByLibrary.simpleMessage(
      "משך הזמן הצפוי",
    ),
    "estimated_duration_label": MessageLookupByLibrary.simpleMessage(
      "משך זמן משוער",
    ),
    "evaluations": MessageLookupByLibrary.simpleMessage("דירוגים"),
    "eventSpaces": MessageLookupByLibrary.simpleMessage("חללי אירועים"),
    "excellent": MessageLookupByLibrary.simpleMessage("מעולה"),
    "excellent_provider": MessageLookupByLibrary.simpleMessage("ספק מצוין"),
    "exceptions_desc": MessageLookupByLibrary.simpleMessage(
      "אם אינך יכול להמשיך בביקור זה, אנא ציין את הסיבה למטה.",
    ),
    "exceptions_label": MessageLookupByLibrary.simpleMessage("חריגים"),
    "exp_label": MessageLookupByLibrary.simpleMessage("ניסיון"),
    "exp_stat": MessageLookupByLibrary.simpleMessage("מומחיות"),
    "experience_label": MessageLookupByLibrary.simpleMessage("ניסיון"),
    "expires_label": MessageLookupByLibrary.simpleMessage("תפוגה"),
    "expiring_soon": MessageLookupByLibrary.simpleMessage("פג תוקף בקרוב"),
    "expiring_soon_caps": MessageLookupByLibrary.simpleMessage("פג תוקף בקרוב"),
    "expiry_date": MessageLookupByLibrary.simpleMessage(
      "תאריך תפוגה של הכרטיס",
    ),
    "facebook": MessageLookupByLibrary.simpleMessage("Facebook"),
    "failed_load_allergies": MessageLookupByLibrary.simpleMessage(
      "כשל ברגישות העומס",
    ),
    "failed_to_load_records": MessageLookupByLibrary.simpleMessage(
      "טעינת הנתונים הרפואיים נכשלה",
    ),
    "failed_to_select_location": MessageLookupByLibrary.simpleMessage(
      "המיקום נכשל",
    ),
    "fall_risk_caps": MessageLookupByLibrary.simpleMessage("סיכון נפילה"),
    "family_members": MessageLookupByLibrary.simpleMessage("בני משפחה"),
    "family_members_label": MessageLookupByLibrary.simpleMessage("בני משפחה"),
    "featured": MessageLookupByLibrary.simpleMessage("מובהק"),
    "featuredAd": MessageLookupByLibrary.simpleMessage("מודעה מומלצת"),
    "feedback": MessageLookupByLibrary.simpleMessage(
      "איך היה החוויה שלך איתנו?",
    ),
    "feedback_label": MessageLookupByLibrary.simpleMessage("הערכה ומשוב"),
    "feedback_submitted": MessageLookupByLibrary.simpleMessage(
      "הדירוג נשלח בהצלחה",
    ),
    "feedback_title": MessageLookupByLibrary.simpleMessage("דירוגים"),
    "female": MessageLookupByLibrary.simpleMessage("נקבה"),
    "female_label": MessageLookupByLibrary.simpleMessage("נשי"),
    "fencedYard": MessageLookupByLibrary.simpleMessage("חצר מוקפת חומה"),
    "fetching_clinical_records": MessageLookupByLibrary.simpleMessage(
      "טוען נתונים רפואיים...",
    ),
    "field_is_required": MessageLookupByLibrary.simpleMessage("שדה זה חובה"),
    "field_required": MessageLookupByLibrary.simpleMessage("שדה זה הוא חובה"),
    "file_required": MessageLookupByLibrary.simpleMessage("חובה לבחור קובץ"),
    "file_size_label": m6,
    "finalize_encounter": MessageLookupByLibrary.simpleMessage("סיים ביקור"),
    "findAHomeApartment": MessageLookupByLibrary.simpleMessage(
      "מצא בית או דירה",
    ),
    "finish": MessageLookupByLibrary.simpleMessage("סיום"),
    "fireplace": MessageLookupByLibrary.simpleMessage("אח"),
    "firstName": MessageLookupByLibrary.simpleMessage("שם פרטי"),
    "first_step": MessageLookupByLibrary.simpleMessage("שלב 1"),
    "flatNumber": MessageLookupByLibrary.simpleMessage("מספר דירה"),
    "follow_up_desc": MessageLookupByLibrary.simpleMessage(
      "ביקור מעקב מתוזמן אוטומטית בעוד 48 שעות מעכשיו על סמך תוצאות הדוח שלך.",
    ),
    "follow_up_needed": MessageLookupByLibrary.simpleMessage("נדרש מעקב"),
    "follow_up_needed_hint": MessageLookupByLibrary.simpleMessage("נדרש מעקב"),
    "follow_up_scheduled_desc": MessageLookupByLibrary.simpleMessage(
      "ביקור מעקב מתוזמן אוטומטית בעוד 48 שעות מעכשיו על סמך תוצאות הדוח שלך.",
    ),
    "follow_up_triggered": MessageLookupByLibrary.simpleMessage("מעקב הופעל"),
    "follow_up_triggered_label": MessageLookupByLibrary.simpleMessage(
      "מעקב הופעל",
    ),
    "follow_up_visit": MessageLookupByLibrary.simpleMessage("ביקור מעקב"),
    "forgot": MessageLookupByLibrary.simpleMessage("שכחתי את הסיסמה שלי"),
    "forgotPasswordQuestion": MessageLookupByLibrary.simpleMessage(
      "שכחת את הסיסמה שלך?",
    ),
    "forgotPasswordWord": MessageLookupByLibrary.simpleMessage(
      "שכחתי את הסיסמה שלי",
    ),
    "forgot_password": MessageLookupByLibrary.simpleMessage(
      "שכחת את הסיסמה שלך?",
    ),
    "forgot_password_desc": MessageLookupByLibrary.simpleMessage(
      "הזן את האימייל או מספר הטלפון הרשום שלך. אנו נשלח לך קישור לאיפוס הסיסמה שלך.",
    ),
    "forgot_password_q": MessageLookupByLibrary.simpleMessage(
      "שכחת את הסיסמה שלך?",
    ),
    "forgot_password_title": MessageLookupByLibrary.simpleMessage(
      "שכחת את הסיסמה שלך?",
    ),
    "freq_onetime": MessageLookupByLibrary.simpleMessage("חד-פעמי"),
    "freq_recurring": MessageLookupByLibrary.simpleMessage("טיפול חוזר"),
    "frequency": MessageLookupByLibrary.simpleMessage("תדירות"),
    "fri_short": MessageLookupByLibrary.simpleMessage("יום שישי"),
    "friends_phone": MessageLookupByLibrary.simpleMessage("מספר הטלפון של חבר"),
    "fullName": MessageLookupByLibrary.simpleMessage("שם מלא"),
    "full_name": MessageLookupByLibrary.simpleMessage("שם מלא"),
    "full_name_hint": MessageLookupByLibrary.simpleMessage(
      "דוגמה: ג\'ונתן איילה",
    ),
    "full_name_label": MessageLookupByLibrary.simpleMessage("שם מלא"),
    "fullname_hint": MessageLookupByLibrary.simpleMessage(
      "דוגמה: ג\'ונתן איילה",
    ),
    "fullyFurnished": MessageLookupByLibrary.simpleMessage("מרוהטת לחלוטין"),
    "gardenYard": MessageLookupByLibrary.simpleMessage("גינה/חצר"),
    "gasSupply": MessageLookupByLibrary.simpleMessage("אספקת גז"),
    "gate_code_label": MessageLookupByLibrary.simpleMessage("קוד שער"),
    "gatedCommunity": MessageLookupByLibrary.simpleMessage("קהילה סגורה"),
    "gender": MessageLookupByLibrary.simpleMessage("מין"),
    "gender_label": MessageLookupByLibrary.simpleMessage("מין"),
    "general_error": m7,
    "general_label": MessageLookupByLibrary.simpleMessage("כללי"),
    "general_practitioner": MessageLookupByLibrary.simpleMessage("רופא כללי"),
    "glucose_hint": MessageLookupByLibrary.simpleMessage("לדוגמה: 110"),
    "glucose_mgdl_label": MessageLookupByLibrary.simpleMessage(
      "גלוקוז (mg/dL)",
    ),
    "gold_member": MessageLookupByLibrary.simpleMessage("חבר זהב"),
    "good": MessageLookupByLibrary.simpleMessage("טוב"),
    "good_provider": MessageLookupByLibrary.simpleMessage("ספק טוב"),
    "grandTotal": MessageLookupByLibrary.simpleMessage("סך הכל"),
    "grand_total": MessageLookupByLibrary.simpleMessage("סך הכל (כולל מס)"),
    "great_provider": MessageLookupByLibrary.simpleMessage("ספק מעולה"),
    "greenBuildingCertification": MessageLookupByLibrary.simpleMessage(
      "הסמכת בניין ירוק (LEED, ENERGY STAR)",
    ),
    "gymFitnessCenter": MessageLookupByLibrary.simpleMessage(
      "חדר כושר/מרכז כושר",
    ),
    "health_feed_label": MessageLookupByLibrary.simpleMessage("פיד בריאות"),
    "health_insurance": MessageLookupByLibrary.simpleMessage("ביטוח בריאות"),
    "health_insurance_desc": MessageLookupByLibrary.simpleMessage(
      "פשט את שירותי הבריאות שלך עם מעקב משולב של הכיסוי הביטוחי.",
    ),
    "health_profile_description": MessageLookupByLibrary.simpleMessage(
      "עזור לנו לספק טיפול טוב יותר על ידי מילוי תיק הבריאות שלך. מידע זה נשמר בסודיות מוחלטת.",
    ),
    "healthcare_id": MessageLookupByLibrary.simpleMessage("מזהה בריאות"),
    "healthcare_id_subtitle": MessageLookupByLibrary.simpleMessage(
      "רשומות רפואיות וביטוח",
    ),
    "heart_disease": MessageLookupByLibrary.simpleMessage("מחלת לב"),
    "heart_health": MessageLookupByLibrary.simpleMessage("בריאות הלב"),
    "heart_oxygen": MessageLookupByLibrary.simpleMessage("לב וחמצן"),
    "heart_rate_bpm_label": MessageLookupByLibrary.simpleMessage("דופק (BPM)"),
    "heart_rate_hint": MessageLookupByLibrary.simpleMessage("לדוגמה: 75"),
    "heart_rate_label": MessageLookupByLibrary.simpleMessage("דופק"),
    "heating": MessageLookupByLibrary.simpleMessage("הסקה"),
    "hello": m8,
    "helloFillInTheDetailsOfYourProperty": MessageLookupByLibrary.simpleMessage(
      "שלום, מלאו את פרטי <a>הנכס</a>",
    ),
    "help_support_label": MessageLookupByLibrary.simpleMessage("עזרה ותמיכה"),
    "help_us_better_care_desc": MessageLookupByLibrary.simpleMessage(
      "עזור לנו לספק טיפול טוב יותר על ידי מילוי תיק הבריאות שלך. מידע זה נשאר חסוי לחלוטין.",
    ),
    "highSpeedInternet": MessageLookupByLibrary.simpleMessage("אינטרנט מהיר"),
    "high_label": MessageLookupByLibrary.simpleMessage("גבוה"),
    "hipaa_secure": MessageLookupByLibrary.simpleMessage(
      "תואם HIPAA • התחברות מאובטחת",
    ),
    "history_coming_soon": MessageLookupByLibrary.simpleMessage("תיעוד בקרוב"),
    "history_label": MessageLookupByLibrary.simpleMessage("רשומה"),
    "history_present_illness": MessageLookupByLibrary.simpleMessage(
      "היסטוריה של מחלה נוכחית",
    ),
    "history_present_illness_hint": MessageLookupByLibrary.simpleMessage(
      "היסטוריה של מחלה נוכחית",
    ),
    "history_tab": MessageLookupByLibrary.simpleMessage("רשומה"),
    "home": MessageLookupByLibrary.simpleMessage("בית"),
    "homeOffice": MessageLookupByLibrary.simpleMessage("משרד ביתי"),
    "homeTheater": MessageLookupByLibrary.simpleMessage("קולנוע ביתי"),
    "home_care": MessageLookupByLibrary.simpleMessage("טיפול ביתי"),
    "home_hospitalization": MessageLookupByLibrary.simpleMessage("אשפוז בית"),
    "home_visit_address_label": MessageLookupByLibrary.simpleMessage("כתובת"),
    "home_visit_date_hint": MessageLookupByLibrary.simpleMessage(
      "יום/חודש/שנה",
    ),
    "home_visit_date_label": MessageLookupByLibrary.simpleMessage(
      "תאריך התחלה",
    ),
    "home_visit_date_required": MessageLookupByLibrary.simpleMessage(
      "יש לבחור תאריך",
    ),
    "home_visit_label": MessageLookupByLibrary.simpleMessage("ביקור בית"),
    "home_visit_not_available_yet": MessageLookupByLibrary.simpleMessage(
      "תזמון ביקורי בית עדיין לא מחובר לשרת - נסו שוב בקרוב.",
    ),
    "home_visit_notes_hint": MessageLookupByLibrary.simpleMessage(
      "דרישות או הכנות מיוחדות...",
    ),
    "home_visit_notes_label": MessageLookupByLibrary.simpleMessage(
      "הערות ביקור",
    ),
    "home_visit_patient_label": MessageLookupByLibrary.simpleMessage(
      "שם המטופל",
    ),
    "home_visit_select_patient": MessageLookupByLibrary.simpleMessage(
      "בחר או הקלד שם מטופל",
    ),
    "home_visit_select_patient_required": MessageLookupByLibrary.simpleMessage(
      "יש לבחור מטופל",
    ),
    "home_visit_time_hint": MessageLookupByLibrary.simpleMessage("-- : --"),
    "home_visit_time_label": MessageLookupByLibrary.simpleMessage("שעת התחלה"),
    "home_visit_time_required": MessageLookupByLibrary.simpleMessage(
      "יש לבחור שעה",
    ),
    "hospedale_platform": MessageLookupByLibrary.simpleMessage(
      "פלטפורמת HOSPEDALE",
    ),
    "hospedale_support": MessageLookupByLibrary.simpleMessage(
      "תמיכת Hospedale",
    ),
    "hospitalization_label": MessageLookupByLibrary.simpleMessage("אשפוז"),
    "hours_24_48": MessageLookupByLibrary.simpleMessage("24-48 שעות"),
    "hours_4_6": MessageLookupByLibrary.simpleMessage("4-6 שעות"),
    "house_code": MessageLookupByLibrary.simpleMessage("קוד כניסה לבניין"),
    "house_label": MessageLookupByLibrary.simpleMessage("בית"),
    "house_number": MessageLookupByLibrary.simpleMessage("מספר בית"),
    "house_number_hint": MessageLookupByLibrary.simpleMessage("מספר בית"),
    "how_can_we_help": MessageLookupByLibrary.simpleMessage(
      "איך נוכל לעזור לך?",
    ),
    "how_was_your_experience_with_us": MessageLookupByLibrary.simpleMessage(
      "איך היה החוויה שלך איתנו?",
    ),
    "how_we_use_data_content": MessageLookupByLibrary.simpleMessage(
      "אנו משתמשים בנתונים האישיים שלך רק כאשר החוק מאפשר לנו לעשות זאת. לרוב, אנו משתמשים בנתונים שלך במקרים הבאים:",
    ),
    "how_we_use_data_title": MessageLookupByLibrary.simpleMessage(
      "כיצד אנו משתמשים בנתונים שלך",
    ),
    "hypertension": MessageLookupByLibrary.simpleMessage("לחץ דם גבוה"),
    "i_agree_on": MessageLookupByLibrary.simpleMessage("אני מסכים"),
    "i_am_a": MessageLookupByLibrary.simpleMessage("אני"),
    "id_photo_captured": MessageLookupByLibrary.simpleMessage(
      "תמונת התעודה צולמה ונשמרה",
    ),
    "id_prefix": MessageLookupByLibrary.simpleMessage("מזהה"),
    "id_verified_caps": MessageLookupByLibrary.simpleMessage("אומת"),
    "identity_verified": MessageLookupByLibrary.simpleMessage("זהות מאומתת"),
    "ignore": MessageLookupByLibrary.simpleMessage("התעלם"),
    "imaging": MessageLookupByLibrary.simpleMessage("צילומי רנטגן"),
    "imaging_label": MessageLookupByLibrary.simpleMessage("הדמיה"),
    "immediate_label": MessageLookupByLibrary.simpleMessage("מיידי"),
    "in_clinic_label": MessageLookupByLibrary.simpleMessage("במרפאה"),
    "in_progress_tab": MessageLookupByLibrary.simpleMessage("בביצוע"),
    "in_route_position": m9,
    "includePropertyImagesOnly": MessageLookupByLibrary.simpleMessage(
      "פרסם תמונות של הנכס בלבד (קופסה אופציונלית)",
    ),
    "indicate_symptoms_hint": MessageLookupByLibrary.simpleMessage(
      "ציין תסמינים, קודי אבחון (ICD-10), או הוראות איסוף ספציפיות...",
    ),
    "indoorPool": MessageLookupByLibrary.simpleMessage("בריכת שחייה מקורה"),
    "insertion_site_caps": MessageLookupByLibrary.simpleMessage("אתר ההחדרה"),
    "instagram": MessageLookupByLibrary.simpleMessage("אינסטגרם"),
    "insured_badge": MessageLookupByLibrary.simpleMessage("שירות מבוטח"),
    "internetWiFi": MessageLookupByLibrary.simpleMessage("אינטרנט/Wi-Fi"),
    "invitation_sent": MessageLookupByLibrary.simpleMessage(
      "ההזמנה נשלחה בהצלחה!",
    ),
    "invite_friend": MessageLookupByLibrary.simpleMessage("הזמן חבר"),
    "invite_friends_desc": MessageLookupByLibrary.simpleMessage(
      "הזמן את החברים שלך להצטרף וכל אחד תקבל זיכוי בסך \$10 כשהם יבצעו את הרכישה הראשונה שלו.",
    ),
    "invite_friends_title": MessageLookupByLibrary.simpleMessage("הזמן חברים"),
    "iqd": MessageLookupByLibrary.simpleMessage("IQD"),
    "issuer_label": MessageLookupByLibrary.simpleMessage("גורם מנפיק"),
    "itching_option": MessageLookupByLibrary.simpleMessage("גירוד"),
    "iv_fluid_type_caps": MessageLookupByLibrary.simpleMessage(
      "סוג הנוזל התוך ורידי",
    ),
    "iv_report_submitted": MessageLookupByLibrary.simpleMessage(
      "דוח הנוזלים נשלח בהצלחה",
    ),
    "iv_treatment_report_link": MessageLookupByLibrary.simpleMessage(
      "דוח טיפול תוך ורידי",
    ),
    "iv_treatment_report_title": MessageLookupByLibrary.simpleMessage(
      "דוח טיפול תוך ורידי",
    ),
    "join": MessageLookupByLibrary.simpleMessage("הצטרפות"),
    "joinNetwork": MessageLookupByLibrary.simpleMessage(
      "הצטרפו לרשת שירותי הבריאות הביתית שלנו.\nהתחל בכך שתספר לנו קצת על עצמך.",
    ),
    "join_consultation_action": MessageLookupByLibrary.simpleMessage(
      "הצטרפות לייעוץ",
    ),
    "join_network": MessageLookupByLibrary.simpleMessage(
      "הצטרפו לרשת הבריאות שלנו ונהלו את מסע הבריאות שלכם כבר היום.",
    ),
    "join_window_opens_label": m10,
    "journal_department_label": MessageLookupByLibrary.simpleMessage("מחלקה"),
    "journal_search_results_label": MessageLookupByLibrary.simpleMessage(
      "תוצאות חיפוש",
    ),
    "journal_signed_by_label": MessageLookupByLibrary.simpleMessage(
      "נחתם על ידי",
    ),
    "journal_site_label": MessageLookupByLibrary.simpleMessage("אתר"),
    "keep_profile_updated_desc": MessageLookupByLibrary.simpleMessage(
      "עדכן את הפרופיל שלך כדי לקבל טיפול טוב יותר.",
    ),
    "key_skills_label": MessageLookupByLibrary.simpleMessage("כישורים מרכזיים"),
    "kitchen": MessageLookupByLibrary.simpleMessage("מטבח"),
    "lab_reports_findings": MessageLookupByLibrary.simpleMessage(
      "דוחות ובדיקות מעבדה",
    ),
    "lab_result": MessageLookupByLibrary.simpleMessage("תוצאת מעבדה"),
    "label_hint": MessageLookupByLibrary.simpleMessage(
      "שם הכתובת (למשל: בית, עבודה, הורים)",
    ),
    "label_required": MessageLookupByLibrary.simpleMessage(
      "חובה להזין שם לכתובת",
    ),
    "lang_label": MessageLookupByLibrary.simpleMessage("השפה"),
    "lang_stat": MessageLookupByLibrary.simpleMessage("שפה"),
    "language": MessageLookupByLibrary.simpleMessage("השפה"),
    "languages_spoken": MessageLookupByLibrary.simpleMessage("שפות מדוברות"),
    "lastName": MessageLookupByLibrary.simpleMessage("שם משפחה"),
    "last_month": MessageLookupByLibrary.simpleMessage("החודש שעבר"),
    "last_updated_legal": MessageLookupByLibrary.simpleMessage(
      "עדכון אחרון: 24 באוקטובר 2023",
    ),
    "last_visit": MessageLookupByLibrary.simpleMessage("ביקור אחרון"),
    "last_visit_label": MessageLookupByLibrary.simpleMessage("ביקור אחרון:"),
    "late_visits_30d": MessageLookupByLibrary.simpleMessage(
      "ביקורים באיחור (30 יום)",
    ),
    "late_warning_label": MessageLookupByLibrary.simpleMessage("אזהרת איחור"),
    "late_warnings": MessageLookupByLibrary.simpleMessage("אזהרות איחור"),
    "latest_measurement": MessageLookupByLibrary.simpleMessage("מדידה אחרונה"),
    "latest_vitals_label": MessageLookupByLibrary.simpleMessage(
      "סימנים חיוניים אחרונים",
    ),
    "launch_lexicon": MessageLookupByLibrary.simpleMessage(
      "הסבר מונחים רפואיים 🌐",
    ),
    "laundryRoom": MessageLookupByLibrary.simpleMessage("חדר כביסה"),
    "leave_your_message": MessageLookupByLibrary.simpleMessage(
      "השאר את הודעתך",
    ),
    "legalDivisions": MessageLookupByLibrary.simpleMessage("אנשים משפטיים"),
    "legal_agreements": MessageLookupByLibrary.simpleMessage("הסכמים משפטיים"),
    "legal_rights_content": MessageLookupByLibrary.simpleMessage(
      "בנסיבות מסוימות, יש לך זכויות על פי חוקי הגנת מידע ביחס לנתונים האישיים שלך, לרבות הזכות לבקש גישה, תיקון, מחיקה או הגבלת עיבוד.",
    ),
    "legal_rights_title": MessageLookupByLibrary.simpleMessage(
      "הזכויות החוקיות שלך",
    ),
    "liability_indemnity_content": MessageLookupByLibrary.simpleMessage(
      "הפלטפורמה אינה אחראית לתוצאות הנובעות ממידע לא מדויק שנמסר על ידי המשתמש או תקלות טכניות שאינן בשליטתנו.",
    ),
    "liability_indemnity_title": MessageLookupByLibrary.simpleMessage(
      "אחריות ופיצויים",
    ),
    "license_label": MessageLookupByLibrary.simpleMessage("רישיון"),
    "license_number_label": MessageLookupByLibrary.simpleMessage("מספר רישיון"),
    "live_label": MessageLookupByLibrary.simpleMessage("חי"),
    "livingRoom": MessageLookupByLibrary.simpleMessage("סלון"),
    "loading": MessageLookupByLibrary.simpleMessage("טעינה"),
    "loc_access_required": MessageLookupByLibrary.simpleMessage(
      "נדרשת גישה לאתר",
    ),
    "locating_you": MessageLookupByLibrary.simpleMessage("מאתר אותך…"),
    "locationAndUtilities": MessageLookupByLibrary.simpleMessage(
      "אתר ושירותים",
    ),
    "locationPermissionIsDenied": MessageLookupByLibrary.simpleMessage(
      "הרשאת גישה לאתר נדחתה.",
    ),
    "locationServiceIsDisabled": MessageLookupByLibrary.simpleMessage(
      "שירות האתר מושבת.",
    ),
    "location_access_required": MessageLookupByLibrary.simpleMessage(
      "נדרשת גישה לאתר",
    ),
    "location_label": MessageLookupByLibrary.simpleMessage("האתר"),
    "location_label_caps": MessageLookupByLibrary.simpleMessage("האתר"),
    "location_saved": MessageLookupByLibrary.simpleMessage("המיקום נשמר"),
    "location_status": MessageLookupByLibrary.simpleMessage("סטטוס האתר"),
    "location_status_label": MessageLookupByLibrary.simpleMessage("סטטוס האתר"),
    "location_unavailable": MessageLookupByLibrary.simpleMessage(
      "המיקום אינו זמין",
    ),
    "logIn": MessageLookupByLibrary.simpleMessage("כניסה למערכת"),
    "log_in": MessageLookupByLibrary.simpleMessage("התחברות"),
    "log_medical_findings_desc": MessageLookupByLibrary.simpleMessage(
      "רישום ממצאים רפואיים וטיפול",
    ),
    "log_medication_desc": MessageLookupByLibrary.simpleMessage(
      "תעד את מתן התרופה ואת תגובת המטופל המיידית.",
    ),
    "log_vital_signs_desc": MessageLookupByLibrary.simpleMessage(
      "רישום סימנים חיוניים",
    ),
    "logged_by": MessageLookupByLibrary.simpleMessage("נרשם על ידי"),
    "login": MessageLookupByLibrary.simpleMessage("כניסה למערכת"),
    "login_button": MessageLookupByLibrary.simpleMessage("התחברות"),
    "logout": MessageLookupByLibrary.simpleMessage("התנתק"),
    "logout_confirm": MessageLookupByLibrary.simpleMessage(
      "האם אתה בטוח שאתה רוצה להתנתק?",
    ),
    "low_label": MessageLookupByLibrary.simpleMessage("נמוך"),
    "low_risk": MessageLookupByLibrary.simpleMessage("סיכון נמוך"),
    "loyalty_points": MessageLookupByLibrary.simpleMessage("נקודות נאמנות"),
    "maintenance_services": MessageLookupByLibrary.simpleMessage(
      "שירותי תחזוקה",
    ),
    "male": MessageLookupByLibrary.simpleMessage("זכר"),
    "male_label": MessageLookupByLibrary.simpleMessage("זכר"),
    "manage_health_profiles": MessageLookupByLibrary.simpleMessage(
      "ניהול פרופילי בריאות והזמנות",
    ),
    "manage_label": MessageLookupByLibrary.simpleMessage("ניהול"),
    "map_not_available_yet": MessageLookupByLibrary.simpleMessage(
      "מפה חיה עדיין לא זמינה",
    ),
    "mark_all_read": MessageLookupByLibrary.simpleMessage("סמן הכל כנקראו"),
    "mark_arrived": MessageLookupByLibrary.simpleMessage("סמן כהגיע"),
    "mark_arrived_button": MessageLookupByLibrary.simpleMessage("צ\'ק אין"),
    "marked_as_arrived": MessageLookupByLibrary.simpleMessage("סומן כהגיע"),
    "marked_as_arrived_msg": MessageLookupByLibrary.simpleMessage(
      "עשה צ\'ק אין",
    ),
    "media_label": MessageLookupByLibrary.simpleMessage("מדיה"),
    "medical_credentials": MessageLookupByLibrary.simpleMessage(
      "תעודות רפואיות",
    ),
    "medical_credentials_hint": MessageLookupByLibrary.simpleMessage(
      "לדוגמה: MBBS, MD קרדיולוגיה",
    ),
    "medical_data": MessageLookupByLibrary.simpleMessage("נתונים רפואיים"),
    "medical_data_title": MessageLookupByLibrary.simpleMessage(
      "נתונים רפואיים",
    ),
    "medical_disclaimer_content": MessageLookupByLibrary.simpleMessage(
      "התוכן שסופק הוא למטרות מידע בלבד. זה לא נועד להוות תחליף לייעוץ רפואי, אבחון או טיפול מקצועי. התייעץ תמיד עם ספק שירותי בריאות מוסמך לגבי המצבים הרפואיים הספציפיים שלך. לעולם אל תתעלם מייעוץ רפואי מקצועי בגלל משהו שקראת בפלטפורמה זו.",
    ),
    "medical_disclaimer_title": MessageLookupByLibrary.simpleMessage(
      "הצהרת אחריות רפואית",
    ),
    "medical_emergency": MessageLookupByLibrary.simpleMessage(
      "מקרה חירום רפואי",
    ),
    "medical_file_category": MessageLookupByLibrary.simpleMessage("קטגוריה"),
    "medical_file_description": MessageLookupByLibrary.simpleMessage("תיאור"),
    "medical_file_title": MessageLookupByLibrary.simpleMessage("כותרת"),
    "medical_file_uploaded_success": MessageLookupByLibrary.simpleMessage(
      "הקובץ הרפואי הועלה בהצלחה!",
    ),
    "medical_files": MessageLookupByLibrary.simpleMessage("קבצים רפואיים"),
    "medical_practitioner": MessageLookupByLibrary.simpleMessage("רופא מוסמך"),
    "medical_record": MessageLookupByLibrary.simpleMessage("מידע רפואי"),
    "medical_records": MessageLookupByLibrary.simpleMessage("תיק רפואי"),
    "medication_administration": MessageLookupByLibrary.simpleMessage(
      "מתן תרופות",
    ),
    "medication_confirmed": MessageLookupByLibrary.simpleMessage(
      "מתן התרופה אושר",
    ),
    "medication_name": MessageLookupByLibrary.simpleMessage("שם התרופה"),
    "medication_name_hint": MessageLookupByLibrary.simpleMessage(
      "לדוגמה: פורוסמיד",
    ),
    "medication_reconciliation": MessageLookupByLibrary.simpleMessage(
      "התאמת תרופות",
    ),
    "medication_reconciliation_desc": MessageLookupByLibrary.simpleMessage(
      "סקירה ואישור התרופות הנוכחיות",
    ),
    "medication_update": MessageLookupByLibrary.simpleMessage("עדכון תרופה"),
    "meeting_delivery": MessageLookupByLibrary.simpleMessage(
      "מתקיימת פגישה בין שני הצדדים לאספקת המוצר",
    ),
    "member_added_success": MessageLookupByLibrary.simpleMessage(
      "בן המשפחה נוסף בהצלחה",
    ),
    "member_details": MessageLookupByLibrary.simpleMessage("פרטים אישיים"),
    "member_removed_success": MessageLookupByLibrary.simpleMessage(
      "בן המשפחה הוסר בהצלחה",
    ),
    "member_since": m11,
    "member_updated_success": MessageLookupByLibrary.simpleMessage(
      "הנתונים של בן המשפחה עודכנו בהצלחה",
    ),
    "mentionAreaSize": MessageLookupByLibrary.simpleMessage(
      "כלול פרטים כגון שטח",
    ),
    "message_action": MessageLookupByLibrary.simpleMessage("הודעה"),
    "message_hint_doctor": MessageLookupByLibrary.simpleMessage(
      "שלום דוקטור, ברצוני להתייעץ לגבי...",
    ),
    "message_hint_support": MessageLookupByLibrary.simpleMessage(
      "שלום, אני זקוק לעזרה בנושא...",
    ),
    "message_label": MessageLookupByLibrary.simpleMessage("הודעה"),
    "message_write_subtitle": MessageLookupByLibrary.simpleMessage(
      "נשמח לשמוע ממך, כתוב הודעה ראשונה",
    ),
    "messages_label": MessageLookupByLibrary.simpleMessage("הודעות"),
    "mi_away_suffix": MessageLookupByLibrary.simpleMessage("מייל"),
    "microphone_permission_required": MessageLookupByLibrary.simpleMessage(
      "נדרשת הרשאת מיקרופון לשיחה זו.",
    ),
    "miles_away": MessageLookupByLibrary.simpleMessage("קילומטרים משם"),
    "min_label": MessageLookupByLibrary.simpleMessage("דקה"),
    "mins_label": MessageLookupByLibrary.simpleMessage("דקה"),
    "minutes_label": MessageLookupByLibrary.simpleMessage("דקה"),
    "missing_report_label": MessageLookupByLibrary.simpleMessage("דוח חסר"),
    "missing_reports": MessageLookupByLibrary.simpleMessage("דוחות חסרים"),
    "moderate_pain_label": MessageLookupByLibrary.simpleMessage("בינוני"),
    "modernKitchen": MessageLookupByLibrary.simpleMessage("מטבח מודרני"),
    "mon_short": MessageLookupByLibrary.simpleMessage("יום שני"),
    "month": MessageLookupByLibrary.simpleMessage("חודש"),
    "monthly_overview": MessageLookupByLibrary.simpleMessage("סקירה חודשית"),
    "more": MessageLookupByLibrary.simpleMessage("עוד"),
    "multi_select": MessageLookupByLibrary.simpleMessage("בחירה מרובה"),
    "multi_select_label": MessageLookupByLibrary.simpleMessage("בחירה מרובה"),
    "myAds": MessageLookupByLibrary.simpleMessage("המודעות שלי"),
    "my_allergies_title": MessageLookupByLibrary.simpleMessage("האלרגיה שלי"),
    "my_bookings": MessageLookupByLibrary.simpleMessage("ההזמנות שלי"),
    "my_current_location": MessageLookupByLibrary.simpleMessage(
      "המיקום הנוכחי שלי",
    ),
    "my_location": MessageLookupByLibrary.simpleMessage("המיקום שלי"),
    "my_route_label": MessageLookupByLibrary.simpleMessage("המסלול שלי"),
    "my_saved_locations": MessageLookupByLibrary.simpleMessage(
      "המיקומים השמורים שלי",
    ),
    "na_value": MessageLookupByLibrary.simpleMessage("לא זמין"),
    "name": MessageLookupByLibrary.simpleMessage("שם"),
    "national_id_number": MessageLookupByLibrary.simpleMessage(
      "מספר תעודת זהות",
    ),
    "nausea_option": MessageLookupByLibrary.simpleMessage("בחילה"),
    "navigate_action": MessageLookupByLibrary.simpleMessage("ניווט"),
    "navigate_label": MessageLookupByLibrary.simpleMessage("ניווט"),
    "need_help_contact": MessageLookupByLibrary.simpleMessage(
      "צריכים עזרה? פנו לתמיכת Hospedale",
    ),
    "net_amount": MessageLookupByLibrary.simpleMessage("סכום נטו"),
    "newAds": MessageLookupByLibrary.simpleMessage("מודעות אחרונות"),
    "newPassword": MessageLookupByLibrary.simpleMessage("סיסמה חדשה"),
    "newPasswordConfirmation": MessageLookupByLibrary.simpleMessage(
      "אשר את הסיסמה החדשה",
    ),
    "new_assignment_title": MessageLookupByLibrary.simpleMessage("משימה חדשה"),
    "new_note_label": MessageLookupByLibrary.simpleMessage("הערה חדשה"),
    "new_password": MessageLookupByLibrary.simpleMessage("הזן את הסיסמה החדשה"),
    "new_password_hint": MessageLookupByLibrary.simpleMessage(
      "בריאות_סיסמה123",
    ),
    "new_password_label": MessageLookupByLibrary.simpleMessage("סיסמה חדשה"),
    "next": MessageLookupByLibrary.simpleMessage("הבא"),
    "next_follow_up": MessageLookupByLibrary.simpleMessage("מעקב הבא"),
    "next_visit_label": MessageLookupByLibrary.simpleMessage("הביקור הבא"),
    "nis_currency": MessageLookupByLibrary.simpleMessage("NIS"),
    "nis_label": MessageLookupByLibrary.simpleMessage("NIS"),
    "no": MessageLookupByLibrary.simpleMessage("לא"),
    "noReviews": MessageLookupByLibrary.simpleMessage("אין ביקורות"),
    "noUnitsFound": MessageLookupByLibrary.simpleMessage("לא נמצאו יחידות"),
    "no_account": MessageLookupByLibrary.simpleMessage(
      "אין לי חשבון, צור חשבון חדש",
    ),
    "no_active_assignment": MessageLookupByLibrary.simpleMessage(
      "אין משימה פעילה",
    ),
    "no_active_patient": MessageLookupByLibrary.simpleMessage(
      "אין מטופל פעיל כרגע",
    ),
    "no_active_visit_for_action": MessageLookupByLibrary.simpleMessage(
      "אין ביקור פעיל כרגע",
    ),
    "no_address_provided": MessageLookupByLibrary.simpleMessage(
      "לא נמסרה כתובת",
    ),
    "no_address_selected": MessageLookupByLibrary.simpleMessage(
      "טרם נבחרה כתובת",
    ),
    "no_allergies_listed": MessageLookupByLibrary.simpleMessage(
      "לא רשומות אלרגיות",
    ),
    "no_allergies_recorded": MessageLookupByLibrary.simpleMessage(
      "לא נרשמו אלרגיות ידועות",
    ),
    "no_allergies_reported": MessageLookupByLibrary.simpleMessage(
      "לא דווח על אלרגיות",
    ),
    "no_appointments": MessageLookupByLibrary.simpleMessage("לא נמצאו תאריכים"),
    "no_available_assignments": MessageLookupByLibrary.simpleMessage(
      "אין משימות זמינות",
    ),
    "no_bio_available": MessageLookupByLibrary.simpleMessage(
      "אין קורות חיים זמינים.",
    ),
    "no_bookings_found": MessageLookupByLibrary.simpleMessage("אין הסתייגויות"),
    "no_chats_found": MessageLookupByLibrary.simpleMessage("אין שיחות"),
    "no_clinical_notes": MessageLookupByLibrary.simpleMessage(
      "אין ביקורות ספציפיות עבור ביקור זה.",
    ),
    "no_clinical_records_found": MessageLookupByLibrary.simpleMessage(
      "לא נמצאו נתונים רפואיים",
    ),
    "no_daily_breakdown_yet": MessageLookupByLibrary.simpleMessage(
      "פירוט יומי אינו זמין עדיין",
    ),
    "no_data": MessageLookupByLibrary.simpleMessage("לא זמין"),
    "no_description": MessageLookupByLibrary.simpleMessage("אין תיאור"),
    "no_doctor_accepted": MessageLookupByLibrary.simpleMessage(
      "עדיין לא אישר רופא ביקור זה",
    ),
    "no_doctors_description": MessageLookupByLibrary.simpleMessage(
      "עליך לתאם ביקור רופא על מנת להתחיל צ\'אט",
    ),
    "no_doctors_found": MessageLookupByLibrary.simpleMessage("לא נמצאו רופאים"),
    "no_emergency_contact": MessageLookupByLibrary.simpleMessage(
      "לא נשמר איש קשר לחירום",
    ),
    "no_feedback_available": MessageLookupByLibrary.simpleMessage(
      "אין ביקורות זמינות בשלב זה.",
    ),
    "no_feedback_yet": MessageLookupByLibrary.simpleMessage(
      "אין עדיין ביקורות",
    ),
    "no_label": MessageLookupByLibrary.simpleMessage("לא"),
    "no_latest_vital": MessageLookupByLibrary.simpleMessage(
      "אין מדדים רפואיים זמינים להצגה.",
    ),
    "no_medical_files_found": MessageLookupByLibrary.simpleMessage(
      "לא נמצאו קבצים רפואיים.",
    ),
    "no_members_added": MessageLookupByLibrary.simpleMessage(
      "עדיין לא נוספו אנשים",
    ),
    "no_messages_yet": MessageLookupByLibrary.simpleMessage("עדיין אין הודעות"),
    "no_notes_provided": MessageLookupByLibrary.simpleMessage(
      "אין הערות נוספות.",
    ),
    "no_notifications": MessageLookupByLibrary.simpleMessage(
      "אין עדיין התראות",
    ),
    "no_options_available": MessageLookupByLibrary.simpleMessage(
      "אין אפשרויות זמינות",
    ),
    "no_pain_label": MessageLookupByLibrary.simpleMessage("ללא כאב"),
    "no_patients_found": MessageLookupByLibrary.simpleMessage(
      "לא נמצאו מטופלים",
    ),
    "no_primary_address": MessageLookupByLibrary.simpleMessage(
      "לא נבחרה כתובת ראשית",
    ),
    "no_reaction_option": MessageLookupByLibrary.simpleMessage("ללא תגובה"),
    "no_recent_activity": MessageLookupByLibrary.simpleMessage(
      "אין עדיין פעילות אחרונה",
    ),
    "no_recent_payouts": MessageLookupByLibrary.simpleMessage(
      "אין תשלומים אחרונים",
    ),
    "no_recent_visits": MessageLookupByLibrary.simpleMessage(
      "אין ביקורים אחרונים",
    ),
    "no_reviews_yet": MessageLookupByLibrary.simpleMessage(
      "אין עדיין ביקורות מטופלים",
    ),
    "no_routes_today": MessageLookupByLibrary.simpleMessage(
      "אין ביקורים מתוזמנים ליום זה",
    ),
    "no_saved_locations": MessageLookupByLibrary.simpleMessage(
      "אין עדיין מיקומים שמורים.",
    ),
    "no_services_available": MessageLookupByLibrary.simpleMessage(
      "אין שירותים זמינים",
    ),
    "no_services_moment": MessageLookupByLibrary.simpleMessage(
      "אין שירותים זמינים כרגע",
    ),
    "no_slots_available": MessageLookupByLibrary.simpleMessage(
      "אין משבצות פנויות להיום",
    ),
    "no_specific_notes": MessageLookupByLibrary.simpleMessage(
      "אין ביקורות ספציפיות עבור ביקור זה.",
    ),
    "no_stops_for_filter": MessageLookupByLibrary.simpleMessage(
      "אין ביקורים התואמים למסנן זה",
    ),
    "no_visit_details": MessageLookupByLibrary.simpleMessage(
      "אין פרטים זמינים לביקור",
    ),
    "no_vitals_found": MessageLookupByLibrary.simpleMessage(
      "לא נמצאו מדדים רפואיים שמורים.",
    ),
    "no_waiting_patients": MessageLookupByLibrary.simpleMessage(
      "אין מטופלים ממתינים כרגע",
    ),
    "noiseReductionFeatures": MessageLookupByLibrary.simpleMessage(
      "תכונות הפחתת רעש",
    ),
    "none_label": MessageLookupByLibrary.simpleMessage("שום דבר"),
    "normalAd": MessageLookupByLibrary.simpleMessage("מודעה רגילה"),
    "normal_label": MessageLookupByLibrary.simpleMessage("טבעי"),
    "normal_priority": MessageLookupByLibrary.simpleMessage("נורמלי"),
    "not_available_from_backend": MessageLookupByLibrary.simpleMessage(
      "עדיין לא זמין",
    ),
    "not_paid_yet": MessageLookupByLibrary.simpleMessage("התשלום טרם בוצע"),
    "not_scheduled": MessageLookupByLibrary.simpleMessage("לא מתוכנן"),
    "not_verified": MessageLookupByLibrary.simpleMessage("זהות לא מאומתת"),
    "notes_hint": MessageLookupByLibrary.simpleMessage(
      "הערות רפואיות נוספות (אופציונלי)...",
    ),
    "notes_hint_family": MessageLookupByLibrary.simpleMessage(
      "רשום כל מצב כרוני או תרופות...",
    ),
    "notes_label": MessageLookupByLibrary.simpleMessage("הערות"),
    "notification": MessageLookupByLibrary.simpleMessage("התראה"),
    "notification_preferences_label": MessageLookupByLibrary.simpleMessage(
      "העדפות התראות",
    ),
    "notifications": MessageLookupByLibrary.simpleMessage("התראות"),
    "nurse": MessageLookupByLibrary.simpleMessage("אחות"),
    "nurse_account_tab": MessageLookupByLibrary.simpleMessage("חשבון"),
    "nurse_away": m12,
    "nurse_clinical_tab": MessageLookupByLibrary.simpleMessage("קליני"),
    "nurse_credential_suffix": MessageLookupByLibrary.simpleMessage(
      "אחות מוסמכת",
    ),
    "nurse_dashboard_active_visit": MessageLookupByLibrary.simpleMessage(
      "ביקור פעיל",
    ),
    "nurse_dashboard_greeting": m13,
    "nurse_dashboard_tab": MessageLookupByLibrary.simpleMessage("לוח בקרה"),
    "nurse_dashboard_title": MessageLookupByLibrary.simpleMessage(
      "לוח בקרה לאחות",
    ),
    "nurse_dashboard_todays_routes": MessageLookupByLibrary.simpleMessage(
      "מסלולי היום",
    ),
    "nurse_dashboard_waiting_patients": MessageLookupByLibrary.simpleMessage(
      "מטופלים ממתינים",
    ),
    "nurse_routes_tab": MessageLookupByLibrary.simpleMessage("מסלולים"),
    "nurse_visit": MessageLookupByLibrary.simpleMessage("ביקור אחות"),
    "nurse_visits_tab": MessageLookupByLibrary.simpleMessage("ביקורים"),
    "objective_caps": MessageLookupByLibrary.simpleMessage("אובייקטיבי"),
    "officeAddress": MessageLookupByLibrary.simpleMessage("כתובת חברת התיווך"),
    "officeName": MessageLookupByLibrary.simpleMessage("שם חברת הנדל\"ן"),
    "official_doc": MessageLookupByLibrary.simpleMessage("מסמך רשמי"),
    "offline": MessageLookupByLibrary.simpleMessage("לא מקוון"),
    "offline_caps": MessageLookupByLibrary.simpleMessage("לא מקוון"),
    "oldPassword": MessageLookupByLibrary.simpleMessage("סיסמה ישנה"),
    "on_call_caps": MessageLookupByLibrary.simpleMessage("בכוננות"),
    "on_call_label": MessageLookupByLibrary.simpleMessage("כונן"),
    "on_site_service": MessageLookupByLibrary.simpleMessage("שירותים באתר שלך"),
    "on_the_way": MessageLookupByLibrary.simpleMessage("בדרך"),
    "on_time_rate_label": MessageLookupByLibrary.simpleMessage(
      "אחוז דיוק בזמנים",
    ),
    "online_consultation_label": MessageLookupByLibrary.simpleMessage(
      "ייעוץ מקוון",
    ),
    "online_now": MessageLookupByLibrary.simpleMessage("מחובר"),
    "open_maps": MessageLookupByLibrary.simpleMessage("פתח מפות"),
    "open_maps_button": MessageLookupByLibrary.simpleMessage("פתח מפות"),
    "optimize_label": MessageLookupByLibrary.simpleMessage("אופטימיזציה"),
    "orContinueWith": MessageLookupByLibrary.simpleMessage("או המשך באמצעות"),
    "or_continue_with": MessageLookupByLibrary.simpleMessage("או המשך באמצעות"),
    "or_label": MessageLookupByLibrary.simpleMessage("או"),
    "order_accepted": MessageLookupByLibrary.simpleMessage(
      "משלוח ההזמנה התקבל",
    ),
    "order_code": MessageLookupByLibrary.simpleMessage("מספר הזמנה"),
    "order_delivered": MessageLookupByLibrary.simpleMessage("ההזמנה נמסרה"),
    "order_details": MessageLookupByLibrary.simpleMessage("פרטי הזמנה"),
    "order_pending": MessageLookupByLibrary.simpleMessage("הבקשה בעיבוד"),
    "order_priority": MessageLookupByLibrary.simpleMessage("עדיפות הזמנה"),
    "order_ready": MessageLookupByLibrary.simpleMessage(
      "ההזמנה שלך מוכנה למשלוח",
    ),
    "orders": MessageLookupByLibrary.simpleMessage("בקשות"),
    "orthopedist": MessageLookupByLibrary.simpleMessage("רופא אורטופדי"),
    "other": MessageLookupByLibrary.simpleMessage("אחר"),
    "other_observations": MessageLookupByLibrary.simpleMessage("הערות אחרות"),
    "others": MessageLookupByLibrary.simpleMessage("אחר"),
    "otpIsSendTo": m14,
    "otpMustBe6Digits": MessageLookupByLibrary.simpleMessage(
      "עליך להזין 6 מספרים",
    ),
    "otpResentSuccessfully": MessageLookupByLibrary.simpleMessage(
      "קוד האימות נשלח בהצלחה",
    ),
    "otp_enter": MessageLookupByLibrary.simpleMessage("הזן את קוד האימות"),
    "outcome_complete": MessageLookupByLibrary.simpleMessage("הושלם"),
    "outcome_incomplete": MessageLookupByLibrary.simpleMessage("לא הושלם"),
    "outdoorSeating": MessageLookupByLibrary.simpleMessage(
      "פינת ישיבה חיצונית",
    ),
    "oxygen_sat_label": MessageLookupByLibrary.simpleMessage("רוויית חמצן"),
    "oxygen_sat_short": MessageLookupByLibrary.simpleMessage("SPO2"),
    "oxygen_saturation_label": MessageLookupByLibrary.simpleMessage(
      "רוויית חמצן",
    ),
    "packages": MessageLookupByLibrary.simpleMessage("חבילות"),
    "paid": MessageLookupByLibrary.simpleMessage("שילם"),
    "paid_status": MessageLookupByLibrary.simpleMessage("התשלום בוצע"),
    "pain_hint": MessageLookupByLibrary.simpleMessage(
      "0 (ללא כאב) – 10 (כאב חמור מאוד)",
    ),
    "pain_label": MessageLookupByLibrary.simpleMessage("רמת כאב"),
    "pain_level_label": MessageLookupByLibrary.simpleMessage("רמת כאב"),
    "pain_score_label": MessageLookupByLibrary.simpleMessage("רמת כאב"),
    "pain_score_required": MessageLookupByLibrary.simpleMessage(
      "יש לבחור רמת כאב",
    ),
    "parking": MessageLookupByLibrary.simpleMessage(
      "חניה (מוסך, שביל כניסה פרטי, מקורה)",
    ),
    "parkingLot": MessageLookupByLibrary.simpleMessage("חניה"),
    "password": MessageLookupByLibrary.simpleMessage("סיסמה"),
    "passwordConfirmation": MessageLookupByLibrary.simpleMessage(
      "אשר את הסיסמה",
    ),
    "passwordMustBeAtLeast8Characters": MessageLookupByLibrary.simpleMessage(
      "הסיסמה חייבת להיות באורך 8 תווים לפחות",
    ),
    "password_label": MessageLookupByLibrary.simpleMessage("סיסמה"),
    "password_min_length": MessageLookupByLibrary.simpleMessage(
      "הסיסמה חייבת להכיל לפחות 8 תווים",
    ),
    "password_must_be_at_least_8_characters":
        MessageLookupByLibrary.simpleMessage(
          "הסיסמה חייבת להיות באורך 8 תווים לפחות",
        ),
    "password_reset_success_desc": MessageLookupByLibrary.simpleMessage(
      "הסיסמה שלך עודכנה. כעת תוכל להיכנס לחשבון שלך באמצעות האישורים החדשים שלך.",
    ),
    "password_reset_success_title": MessageLookupByLibrary.simpleMessage(
      "איפוס הסיסמה בהצלחה!",
    ),
    "password_strength_label": MessageLookupByLibrary.simpleMessage(
      "חוזק סיסמא",
    ),
    "password_strength_medium": MessageLookupByLibrary.simpleMessage("בינונית"),
    "password_strength_strong": MessageLookupByLibrary.simpleMessage("חזק"),
    "password_strength_weak": MessageLookupByLibrary.simpleMessage("חלשה"),
    "passwordsDoNotMatch": MessageLookupByLibrary.simpleMessage(
      "הסיסמאות אינן תואמות",
    ),
    "passwordsDoesNotMatch": MessageLookupByLibrary.simpleMessage(
      "אי התאמה של סיסמא",
    ),
    "passwordsMatch": MessageLookupByLibrary.simpleMessage("הסיסמאות תואמות"),
    "passwords_do_not_match": MessageLookupByLibrary.simpleMessage(
      "הסיסמאות אינן תואמות",
    ),
    "passwords_dont_match": MessageLookupByLibrary.simpleMessage(
      "הסיסמאות אינן תואמות",
    ),
    "past": MessageLookupByLibrary.simpleMessage("קודם"),
    "past_appointments": MessageLookupByLibrary.simpleMessage("פגישות קודמות"),
    "past_bookings": MessageLookupByLibrary.simpleMessage("הזמנות קודמות"),
    "patient": MessageLookupByLibrary.simpleMessage("מטופל"),
    "patient_address_caps": MessageLookupByLibrary.simpleMessage("כתובת החולה"),
    "patient_address_label": MessageLookupByLibrary.simpleMessage(
      "כתובת החולה",
    ),
    "patient_assessment": MessageLookupByLibrary.simpleMessage("הערכת מטופל"),
    "patient_documentation": MessageLookupByLibrary.simpleMessage(
      "תיעוד מטופל",
    ),
    "patient_feedback": MessageLookupByLibrary.simpleMessage("משוב מטופלים"),
    "patient_file_label": MessageLookupByLibrary.simpleMessage("תיק מטופל"),
    "patient_files_label": MessageLookupByLibrary.simpleMessage("תיקי מטופלים"),
    "patient_info_label": MessageLookupByLibrary.simpleMessage(
      "מידע על המטופל",
    ),
    "patient_information_label": MessageLookupByLibrary.simpleMessage(
      "מידע על המטופל",
    ),
    "patient_information_title": MessageLookupByLibrary.simpleMessage(
      "מידע על המטופל",
    ),
    "patient_label": MessageLookupByLibrary.simpleMessage("מטופל"),
    "patient_not_home": MessageLookupByLibrary.simpleMessage(
      "המטופל אינו בבית",
    ),
    "patient_profile_title": MessageLookupByLibrary.simpleMessage(
      "פרופיל מטופל",
    ),
    "patient_rating_label": MessageLookupByLibrary.simpleMessage(
      "דירוג מטופלים",
    ),
    "patient_reaction_log": MessageLookupByLibrary.simpleMessage(
      "יומן תגובת מטופל",
    ),
    "patient_verification": MessageLookupByLibrary.simpleMessage("אימות מטופל"),
    "patient_verification_title": MessageLookupByLibrary.simpleMessage(
      "אימות מטופל",
    ),
    "patient_verified_success": MessageLookupByLibrary.simpleMessage(
      "אימות המטופל בוצע בהצלחה",
    ),
    "patient_vitals": MessageLookupByLibrary.simpleMessage(
      "סימנים חיוניים של המטופל",
    ),
    "patients": MessageLookupByLibrary.simpleMessage("מטופלים"),
    "patients_label": MessageLookupByLibrary.simpleMessage("חולים"),
    "patients_title": MessageLookupByLibrary.simpleMessage("חולים"),
    "patients_waiting_count": MessageLookupByLibrary.simpleMessage(
      "מטופלים ממתינים",
    ),
    "pay_now": MessageLookupByLibrary.simpleMessage("שלמו עכשיו"),
    "payment_back_to_home": MessageLookupByLibrary.simpleMessage(
      "חזרה למסך הבית",
    ),
    "payment_booked_on": m15,
    "payment_booking_ref": m16,
    "payment_booking_summary": MessageLookupByLibrary.simpleMessage(
      "סיכום הזמנה",
    ),
    "payment_checkout": MessageLookupByLibrary.simpleMessage("תשלום"),
    "payment_contact_support": MessageLookupByLibrary.simpleMessage(
      "יצירת קשר עם התמיכה",
    ),
    "payment_details": MessageLookupByLibrary.simpleMessage("פרטי תשלום"),
    "payment_dispatch_label": MessageLookupByLibrary.simpleMessage(
      "רופא משובץ",
    ),
    "payment_history_label": MessageLookupByLibrary.simpleMessage(
      "היסטוריית תשלומים",
    ),
    "payment_info": MessageLookupByLibrary.simpleMessage("פרטי תשלום"),
    "payment_label": MessageLookupByLibrary.simpleMessage("תשלום"),
    "payment_method": MessageLookupByLibrary.simpleMessage("אמצעי תשלום"),
    "payment_method_label": MessageLookupByLibrary.simpleMessage("אמצעי תשלום"),
    "payment_method_title": MessageLookupByLibrary.simpleMessage("אמצעי תשלום"),
    "payment_questions_booking": MessageLookupByLibrary.simpleMessage(
      "יש לך שאלות לגבי ההזמנה?",
    ),
    "payment_status": MessageLookupByLibrary.simpleMessage("מצב תשלום"),
    "payment_status_label": MessageLookupByLibrary.simpleMessage("מצב תשלום"),
    "payment_success": MessageLookupByLibrary.simpleMessage(
      "התשלום הושלם בהצלחה",
    ),
    "payment_success_subtitle": MessageLookupByLibrary.simpleMessage(
      "הבקשה שלך התקבלה בהצלחה",
    ),
    "payment_success_title": MessageLookupByLibrary.simpleMessage(
      "ההזמנה בוצעה בהצלחה",
    ),
    "payment_total_amount_label": MessageLookupByLibrary.simpleMessage(
      "סה\"כ לתשלום",
    ),
    "payment_view_my_bookings": MessageLookupByLibrary.simpleMessage(
      "ההזמנות שלי",
    ),
    "payout_processing_note": MessageLookupByLibrary.simpleMessage(
      "משיכות מעובדות בדרך כלל תוך 2-3 ימי עסקים בהתאם למדיניות הבנק שלך.",
    ),
    "payout_requested": MessageLookupByLibrary.simpleMessage(
      "בקשת המשיכה נשלחה",
    ),
    "payout_requested_desc": MessageLookupByLibrary.simpleMessage(
      "הכספים שלך בטיפול ויהיו זמינים בקרוב.",
    ),
    "payout_to_bank": MessageLookupByLibrary.simpleMessage("העברה לבנק"),
    "pending": MessageLookupByLibrary.simpleMessage("בבדיקה"),
    "pending_badge": MessageLookupByLibrary.simpleMessage("ממתין"),
    "pending_label": MessageLookupByLibrary.simpleMessage("ממתין"),
    "pending_payout_label": MessageLookupByLibrary.simpleMessage(
      "ממתין לתשלום",
    ),
    "pending_reports_label": MessageLookupByLibrary.simpleMessage(
      "דוחות ממתינים",
    ),
    "pending_verification": MessageLookupByLibrary.simpleMessage(
      "ממתין לאימות",
    ),
    "pending_verification_desc": MessageLookupByLibrary.simpleMessage(
      "פרטי הזהות שלך נמצאים כעת בבדיקה של הצוות שלנו.",
    ),
    "perMonth": MessageLookupByLibrary.simpleMessage("ירחון"),
    "personalAccount": MessageLookupByLibrary.simpleMessage("החשבון הוא אישי"),
    "personal_details": MessageLookupByLibrary.simpleMessage("פרטים אישיים"),
    "personal_details_description": MessageLookupByLibrary.simpleMessage(
      "עזור לנו לספק טיפול טוב יותר על ידי מילוי תיק הבריאות שלך. מידע זה נשאר חסוי לחלוטין.",
    ),
    "personal_details_title": MessageLookupByLibrary.simpleMessage(
      "פרטים אישיים",
    ),
    "personal_info": MessageLookupByLibrary.simpleMessage("מידע אישי"),
    "personal_info_subtitle": MessageLookupByLibrary.simpleMessage(
      "שם, מייל, טלפון",
    ),
    "personalization_desc": MessageLookupByLibrary.simpleMessage(
      "כדי להתאים אישית תוכן והמלצות על סמך העדפותיך.",
    ),
    "personalization_title": MessageLookupByLibrary.simpleMessage(
      "התאמה אישית",
    ),
    "petFriendlyFeatures": MessageLookupByLibrary.simpleMessage(
      "תכונות ידידותיות לחיות מחמד",
    ),
    "phone": MessageLookupByLibrary.simpleMessage("טלפון"),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("מספר טלפון"),
    "phoneNumberAlreadyRegistered": MessageLookupByLibrary.simpleMessage(
      "מספר נייד כבר רשום",
    ),
    "phone_hint": MessageLookupByLibrary.simpleMessage("+201000000000"),
    "phone_label": MessageLookupByLibrary.simpleMessage("טלפון"),
    "phone_number_hint": MessageLookupByLibrary.simpleMessage("+201000000000"),
    "phone_number_label": MessageLookupByLibrary.simpleMessage("מספר טלפון"),
    "photo_id_check": MessageLookupByLibrary.simpleMessage("אימות זהות"),
    "photo_id_check_desc": MessageLookupByLibrary.simpleMessage(
      "נא לאמת את זהות המטופל באמצעות תעודה מזהה שהונפקה על ידי הממשלה.",
    ),
    "photo_id_check_title": MessageLookupByLibrary.simpleMessage("אימות זהות"),
    "physical_examination": MessageLookupByLibrary.simpleMessage(
      "בדיקה גופנית",
    ),
    "physical_examination_hint": MessageLookupByLibrary.simpleMessage(
      "בדיקה גופנית",
    ),
    "physical_therapy": MessageLookupByLibrary.simpleMessage("פיזיותרפיה"),
    "pinIsIncorrect": MessageLookupByLibrary.simpleMessage("הקוד שגוי"),
    "pinterest": MessageLookupByLibrary.simpleMessage("פינטרסט"),
    "plan_caps": MessageLookupByLibrary.simpleMessage("תוכנית"),
    "plan_of_care_update": MessageLookupByLibrary.simpleMessage(
      "עדכון תוכנית הטיפול",
    ),
    "plan_of_care_update_desc": MessageLookupByLibrary.simpleMessage(
      "דורש חתימה",
    ),
    "platinum": MessageLookupByLibrary.simpleMessage("פלטינה"),
    "playground": MessageLookupByLibrary.simpleMessage("אצטדיון"),
    "pleaseAcceptTheTermsAndConditions": MessageLookupByLibrary.simpleMessage(
      "נא לאשר את התנאים וההגבלות",
    ),
    "pleaseConfirmYourNewPassword": MessageLookupByLibrary.simpleMessage(
      "נא לאשר את הסיסמה החדשה",
    ),
    "pleaseConfirmYourPassword": MessageLookupByLibrary.simpleMessage(
      "נא לאשר את הסיסמה",
    ),
    "pleaseEnterAValidEmail": MessageLookupByLibrary.simpleMessage(
      "נא להזין אימייל חוקי",
    ),
    "pleaseEnterAValidPassword": MessageLookupByLibrary.simpleMessage(
      "נא להזין סיסמה נכונה",
    ),
    "pleaseEnterAValidPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "נא להזין מספר טלפון חוקי",
    ),
    "pleaseEnterOtp": MessageLookupByLibrary.simpleMessage(
      "נא להזין קוד אימות",
    ),
    "pleaseEnterTheActivationCode": MessageLookupByLibrary.simpleMessage(
      "נא להזין קוד הפעלה",
    ),
    "pleaseEnterYourConfirmPassword": MessageLookupByLibrary.simpleMessage(
      "נא להזין סיסמת אישור",
    ),
    "pleaseEnterYourEmail": MessageLookupByLibrary.simpleMessage(
      "נא להזין כתובת אימייל",
    ),
    "pleaseEnterYourFirstName": MessageLookupByLibrary.simpleMessage(
      "נא להזין שם פרטי",
    ),
    "pleaseEnterYourLastName": MessageLookupByLibrary.simpleMessage(
      "נא להזין שם משפחה",
    ),
    "pleaseEnterYourName": MessageLookupByLibrary.simpleMessage(
      "נא להזין את שמך",
    ),
    "pleaseEnterYourNewPassword": MessageLookupByLibrary.simpleMessage(
      "נא להזין את הסיסמה החדשה",
    ),
    "pleaseEnterYourOldPassword": MessageLookupByLibrary.simpleMessage(
      "נא להזין את הסיסמה הישנה",
    ),
    "pleaseEnterYourPassword": MessageLookupByLibrary.simpleMessage(
      "נא להזין סיסמה",
    ),
    "pleaseEnterYourPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "נא להזין מספר טלפון",
    ),
    "pleaseSelectYourLocationFirst": MessageLookupByLibrary.simpleMessage(
      "נא לבחור מיקום תחילה",
    ),
    "please_confirm_password": MessageLookupByLibrary.simpleMessage(
      "נא לאשר את הסיסמה",
    ),
    "please_enter_email": MessageLookupByLibrary.simpleMessage(
      "נא להזין כתובת אימייל",
    ),
    "please_enter_message": MessageLookupByLibrary.simpleMessage(
      "נא להקליד הודעה",
    ),
    "please_enter_name": MessageLookupByLibrary.simpleMessage(
      "נא להזין את שמך",
    ),
    "please_enter_password": MessageLookupByLibrary.simpleMessage(
      "נא להזין סיסמה",
    ),
    "please_enter_phone": MessageLookupByLibrary.simpleMessage(
      "נא להזין מספר טלפון",
    ),
    "please_enter_valid_email": MessageLookupByLibrary.simpleMessage(
      "נא להזין כתובת אימייל תקינה",
    ),
    "please_fill_required_fields": MessageLookupByLibrary.simpleMessage(
      "נא למלא את כל השדות הנדרשים לפני שתמשיך",
    ),
    "please_select_doctor": MessageLookupByLibrary.simpleMessage(
      "נא לבחור רופא מהרשימה",
    ),
    "please_select_document": MessageLookupByLibrary.simpleMessage(
      "נא לבחור קובץ מזהה תחילה",
    ),
    "please_specify_hint": MessageLookupByLibrary.simpleMessage("אנא פרט/י"),
    "policy_number_label": MessageLookupByLibrary.simpleMessage("מספר פוליסה"),
    "policy_questions": MessageLookupByLibrary.simpleMessage(
      "יש לך שאלות לגבי מדיניות זו?",
    ),
    "postCode": MessageLookupByLibrary.simpleMessage("מיקוד"),
    "preferences": MessageLookupByLibrary.simpleMessage("העדפות"),
    "preparing_your_call": MessageLookupByLibrary.simpleMessage(
      "מכין את השיחה שלך...",
    ),
    "prescribed": MessageLookupByLibrary.simpleMessage("ניתן מרשם"),
    "prescribed_medications_label": MessageLookupByLibrary.simpleMessage(
      "תרופות רשומות",
    ),
    "prescription": MessageLookupByLibrary.simpleMessage("מרשם"),
    "previous_orders": MessageLookupByLibrary.simpleMessage("הזמנות קודמות"),
    "price": MessageLookupByLibrary.simpleMessage("המחיר"),
    "priceMustBeAdded": MessageLookupByLibrary.simpleMessage("יש להוסיף מחיר"),
    "pricePerMonth": m17,
    "price_breakdown_header": MessageLookupByLibrary.simpleMessage(
      "פירוט תשלום",
    ),
    "price_label": MessageLookupByLibrary.simpleMessage("המחיר"),
    "primary": MessageLookupByLibrary.simpleMessage("ראשי"),
    "primary_address": MessageLookupByLibrary.simpleMessage("כתובת ראשית"),
    "primary_reason_for_outcome": MessageLookupByLibrary.simpleMessage(
      "הסיבה העיקרית לתוצאה",
    ),
    "print_plan": MessageLookupByLibrary.simpleMessage("הדפס תוכנית"),
    "priority_actions": MessageLookupByLibrary.simpleMessage("פעולות בעדיפות"),
    "priority_alerts_center": MessageLookupByLibrary.simpleMessage(
      "מרכז התראות עדיפות",
    ),
    "priority_alerts_desc": MessageLookupByLibrary.simpleMessage(
      "פיקוח תפעולי מרכזי והסלמות קריטיות של מטופלים לתגובה מיידית.",
    ),
    "priority_assignment_caps": MessageLookupByLibrary.simpleMessage(
      "הקצאת עדיפות",
    ),
    "priority_assignment_suffix": MessageLookupByLibrary.simpleMessage(
      "משימה בעדיפות גבוהה",
    ),
    "priority_level": MessageLookupByLibrary.simpleMessage("רמת עדיפות"),
    "priority_level_caps": MessageLookupByLibrary.simpleMessage("רמת עדיפות"),
    "privacyAndCondition": MessageLookupByLibrary.simpleMessage(
      "המדיניות והתנאים שלנו",
    ),
    "privacy_data": MessageLookupByLibrary.simpleMessage("פרטיות ונתונים"),
    "privacy_desc": MessageLookupByLibrary.simpleMessage(
      "אנו מעריכים את האמון שאתה נותן בנו כאשר אתה משתף את הנתונים האישיים שלך. מדיניות זו מסבירה כיצד אנו אוספים, משתמשים ומגנים על המידע שלך בכל השירותים שלנו.",
    ),
    "privacy_matters": MessageLookupByLibrary.simpleMessage(
      "הפרטיות שלך חשובה לנו",
    ),
    "privacy_policy": MessageLookupByLibrary.simpleMessage("מדיניות הפרטיות"),
    "privacy_policy_description": MessageLookupByLibrary.simpleMessage(
      "ב-Hospedale אנו מכבדים את פרטיותכם ומחויבים להגן על המידע האישי שלכם. אנו אוספים רק את הנתונים הנדרשים לספק ולשפר את השירות, כגון שם, מספר טלפון ומיקום. המידע לא יועבר לצדדים שלישיים מחוץ להקשר מתן השירות, והוא נשמר באמצעות מערכות אבטחה מתקדמות. בשימוש באפליקציה אתם מסכימים למדיניות זו, ונעדכן אתכם על כל שינוי עתידי.",
    ),
    "privacy_policy_title": MessageLookupByLibrary.simpleMessage(
      "מדיניות הפרטיות",
    ),
    "privacy_security_content": MessageLookupByLibrary.simpleMessage(
      "הפרטיות שלך חשובה לנו. אנו משתמשים בהצפנה רגילה כדי להגן על הנתונים שלך. על ידי שימוש בשירות זה, אתה מסכים לנוהלי איסוף הנתונים שלנו כמתואר במדיניות הפרטיות שלנו.",
    ),
    "privacy_security_title": MessageLookupByLibrary.simpleMessage(
      "פרטיות ואבטחת מידע",
    ),
    "privateBeachAccess": MessageLookupByLibrary.simpleMessage(
      "גישה פרטית לחוף הים",
    ),
    "processed_caps": MessageLookupByLibrary.simpleMessage("מעובד"),
    "processed_label": MessageLookupByLibrary.simpleMessage("מעובד"),
    "processed_label_caps": MessageLookupByLibrary.simpleMessage("מעובד"),
    "processing_fee": MessageLookupByLibrary.simpleMessage("עמלת עיבוד (1.5%)"),
    "processing_request_caps": MessageLookupByLibrary.simpleMessage(
      "מעבד בקשה",
    ),
    "products": MessageLookupByLibrary.simpleMessage("מוצרים"),
    "professional_credentials": MessageLookupByLibrary.simpleMessage(
      "תעודות מקצועיות",
    ),
    "professional_info_label": MessageLookupByLibrary.simpleMessage(
      "מידע מקצועי",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("פרופיל"),
    "profile_setup": MessageLookupByLibrary.simpleMessage("הגדרת פרופיל"),
    "profile_setup_title": MessageLookupByLibrary.simpleMessage("הגדרת פרופיל"),
    "profile_updated_success": MessageLookupByLibrary.simpleMessage(
      "הפרופיל עודכן בהצלחה!",
    ),
    "profile_updated_successfully": MessageLookupByLibrary.simpleMessage(
      "הפרופיל עודכן בהצלחה!",
    ),
    "progress_label": MessageLookupByLibrary.simpleMessage("התקדמות"),
    "propertyDescription": MessageLookupByLibrary.simpleMessage("תיאור הנכס"),
    "propertyDescriptionMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "עליך להוסיף תיאור נכס",
    ),
    "propertyDetails": MessageLookupByLibrary.simpleMessage("פרטי הנכס"),
    "propertyImages": MessageLookupByLibrary.simpleMessage("תמונות של הנכס"),
    "propertyImagesMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "יש להוסיף תמונות של הנכס",
    ),
    "propertyType": MessageLookupByLibrary.simpleMessage("סוג נכס"),
    "provide_reason": MessageLookupByLibrary.simpleMessage(
      "אנא ספק סיבה לביקור",
    ),
    "provider": MessageLookupByLibrary.simpleMessage("ספק"),
    "provider_digital_signature": MessageLookupByLibrary.simpleMessage(
      "חתימה דיגיטלית של הספק",
    ),
    "provider_quality_score": MessageLookupByLibrary.simpleMessage(
      "ציון איכות ספק",
    ),
    "provider_status_caps": MessageLookupByLibrary.simpleMessage("סטטוס ספק"),
    "proximityToHospitals": MessageLookupByLibrary.simpleMessage(
      "קרבה לבתי חולים",
    ),
    "proximityToParks": MessageLookupByLibrary.simpleMessage("קרבה לפארקים"),
    "proximityToPublicTransport": MessageLookupByLibrary.simpleMessage(
      "קרבה לתחבורה ציבורית",
    ),
    "proximityToSchools": MessageLookupByLibrary.simpleMessage("קרבה לבתי ספר"),
    "proximityToShoppingCenters": MessageLookupByLibrary.simpleMessage(
      "קרבה למרכזי קניות",
    ),
    "publicAuctions": MessageLookupByLibrary.simpleMessage("מכירות פומביות"),
    "quantity": MessageLookupByLibrary.simpleMessage("כמות"),
    "quarterly_caps": MessageLookupByLibrary.simpleMessage("רבעוני"),
    "quick_book": MessageLookupByLibrary.simpleMessage("הזמנה מהירה"),
    "radiology_consent_note": MessageLookupByLibrary.simpleMessage(
      "בשליחת הזמנה זו, אתה מאשר את הצורך הקליני ושהתקבלה הסכמת מטופל מתאימה להליך ההדמיה הזה.",
    ),
    "rate_experience": MessageLookupByLibrary.simpleMessage(
      "דרג את החוויה שלך",
    ),
    "rating": m18,
    "ratings": MessageLookupByLibrary.simpleMessage("ביקורות"),
    "ratings_count": m19,
    "reaction_desc_label": MessageLookupByLibrary.simpleMessage("תיאור התגובה"),
    "reaction_label": MessageLookupByLibrary.simpleMessage("תגובה:"),
    "reaction_not_specified": MessageLookupByLibrary.simpleMessage(
      "התגובה אינה ספציפית",
    ),
    "read_latest_article": MessageLookupByLibrary.simpleMessage(
      "קרא את המאמר האחרון",
    ),
    "readyToExplore": MessageLookupByLibrary.simpleMessage(
      "האם אתה מוכן לחקור?",
    ),
    "ready_for_check_in": MessageLookupByLibrary.simpleMessage(
      "מוכן לעשות צ\'ק אין",
    ),
    "realEstateOffices": MessageLookupByLibrary.simpleMessage("משרדי תיווך"),
    "realEstates": MessageLookupByLibrary.simpleMessage("מקרקעין"),
    "realStateOffices": MessageLookupByLibrary.simpleMessage("משרדי תיווך"),
    "reason_for_scan": MessageLookupByLibrary.simpleMessage(
      "סיבת הסריקה / הערות",
    ),
    "reason_for_visit": MessageLookupByLibrary.simpleMessage(
      "סיבת ביקור (ביקורות)",
    ),
    "reason_medical_emergency": MessageLookupByLibrary.simpleMessage(
      "חירום רפואי",
    ),
    "reason_patient_not_home": MessageLookupByLibrary.simpleMessage(
      "המטופל אינו בבית",
    ),
    "reason_safety_concern": MessageLookupByLibrary.simpleMessage(
      "דאגות ביטחוניות",
    ),
    "reasoning_label": MessageLookupByLibrary.simpleMessage("נימוק"),
    "recent_activity_caps": MessageLookupByLibrary.simpleMessage(
      "פעילות אחרונה",
    ),
    "recent_activity_label": MessageLookupByLibrary.simpleMessage(
      "פעילות אחרונה",
    ),
    "recent_activity_title": MessageLookupByLibrary.simpleMessage(
      "פעילות אחרונה",
    ),
    "recent_documents": MessageLookupByLibrary.simpleMessage("מסמכים אחרונים"),
    "recent_history": MessageLookupByLibrary.simpleMessage("היסטוריה אחרונה"),
    "recent_lab_results": MessageLookupByLibrary.simpleMessage(
      "תוצאות מעבדה אחרונות",
    ),
    "recent_payouts": MessageLookupByLibrary.simpleMessage("משיכות אחרונות"),
    "recent_reviews": MessageLookupByLibrary.simpleMessage("ביקורות אחרונות"),
    "recent_reviews_label": MessageLookupByLibrary.simpleMessage(
      "ביקורות אחרונות",
    ),
    "recent_visits": MessageLookupByLibrary.simpleMessage("ביקורים אחרונים"),
    "recent_visits_label": MessageLookupByLibrary.simpleMessage(
      "ביקורים אחרונים",
    ),
    "receptionArea": MessageLookupByLibrary.simpleMessage("אזור קבלה"),
    "record_vitals": MessageLookupByLibrary.simpleMessage(
      "רישום סימנים חיוניים",
    ),
    "record_vitals_label": MessageLookupByLibrary.simpleMessage(
      "רישום סימנים חיוניים",
    ),
    "recorded_at": MessageLookupByLibrary.simpleMessage("נרשם בתאריך"),
    "recorded_label": MessageLookupByLibrary.simpleMessage("נרשם"),
    "recyclingServices": MessageLookupByLibrary.simpleMessage("שירותי מיחזור"),
    "redeem_label": MessageLookupByLibrary.simpleMessage("מימוש"),
    "referral_code_copied": MessageLookupByLibrary.simpleMessage(
      "קוד הפניה הועתק!",
    ),
    "referral_code_label": MessageLookupByLibrary.simpleMessage(
      "קוד ההפניה שלך",
    ),
    "region": MessageLookupByLibrary.simpleMessage("אזור"),
    "register": MessageLookupByLibrary.simpleMessage("הרשמה"),
    "registerAccount": MessageLookupByLibrary.simpleMessage("צור חשבון"),
    "registerAsOffice": MessageLookupByLibrary.simpleMessage("חברת נדל\"ן"),
    "registerAsUser": MessageLookupByLibrary.simpleMessage("משתמש"),
    "register_account": MessageLookupByLibrary.simpleMessage("יצירת חשבון"),
    "register_complete_later_hint": MessageLookupByLibrary.simpleMessage(
      "ניתן להשלים זאת מאוחר יותר בהגדרות ← פרטים אישיים.",
    ),
    "register_location_payment_subtitle": MessageLookupByLibrary.simpleMessage(
      "עזר לנו להגיע אליך לביקורי בית ולשמר את אפן התשלום המועדף שלך.",
    ),
    "register_location_payment_title": MessageLookupByLibrary.simpleMessage(
      "כתובת ואמצעי תשלום",
    ),
    "registrationByPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "הרשמה באמצעות מספר נייד",
    ),
    "rejected": MessageLookupByLibrary.simpleMessage("בלתי מקובל"),
    "relationship_aunt": MessageLookupByLibrary.simpleMessage("דודה"),
    "relationship_brother": MessageLookupByLibrary.simpleMessage("אח"),
    "relationship_child": MessageLookupByLibrary.simpleMessage("ילד"),
    "relationship_cousin": MessageLookupByLibrary.simpleMessage("בן/בת דוד"),
    "relationship_daughter": MessageLookupByLibrary.simpleMessage("בת"),
    "relationship_father": MessageLookupByLibrary.simpleMessage("אבא"),
    "relationship_grandchild": MessageLookupByLibrary.simpleMessage("נכד/נכדה"),
    "relationship_granddaughter": MessageLookupByLibrary.simpleMessage("נכדה"),
    "relationship_grandfather": MessageLookupByLibrary.simpleMessage("סבא"),
    "relationship_grandmother": MessageLookupByLibrary.simpleMessage("סבתא"),
    "relationship_grandparent": MessageLookupByLibrary.simpleMessage(
      "סבא/סבתא",
    ),
    "relationship_grandson": MessageLookupByLibrary.simpleMessage("נכד"),
    "relationship_husband": MessageLookupByLibrary.simpleMessage("בעל"),
    "relationship_label": MessageLookupByLibrary.simpleMessage("קרבה"),
    "relationship_mother": MessageLookupByLibrary.simpleMessage("אמא"),
    "relationship_nephew": MessageLookupByLibrary.simpleMessage("אחיין"),
    "relationship_niece": MessageLookupByLibrary.simpleMessage("אחיינית"),
    "relationship_parent": MessageLookupByLibrary.simpleMessage("אפוטרופוס"),
    "relationship_sibling": MessageLookupByLibrary.simpleMessage("אח"),
    "relationship_sister": MessageLookupByLibrary.simpleMessage("אחות"),
    "relationship_son": MessageLookupByLibrary.simpleMessage("בן"),
    "relationship_spouse": MessageLookupByLibrary.simpleMessage("שותף"),
    "relationship_uncle": MessageLookupByLibrary.simpleMessage("דוד"),
    "relationship_wife": MessageLookupByLibrary.simpleMessage("אשה"),
    "remaining_label": MessageLookupByLibrary.simpleMessage("נותרו"),
    "remaining_visits_label": MessageLookupByLibrary.simpleMessage(
      "ביקורים שנותרו",
    ),
    "rememberMe": MessageLookupByLibrary.simpleMessage("תזכור אותי"),
    "remember_me": MessageLookupByLibrary.simpleMessage("תזכור אותי"),
    "remember_password_q": MessageLookupByLibrary.simpleMessage(
      "האם אתה זוכר את הסיסמה שלך?",
    ),
    "remove": MessageLookupByLibrary.simpleMessage("הסרה"),
    "remove_member": MessageLookupByLibrary.simpleMessage("הסר את הפרט"),
    "remove_member_confirm": m20,
    "rent": MessageLookupByLibrary.simpleMessage("לשכור"),
    "rentalPrice": MessageLookupByLibrary.simpleMessage("מחיר השכרה"),
    "report_description": MessageLookupByLibrary.simpleMessage(
      "תיעד את התוצאות ואת תוכנית הטיפול שלך",
    ),
    "report_processed_success": MessageLookupByLibrary.simpleMessage(
      "דוח ביקור המטופל נשלח וטופל בהצלחה.",
    ),
    "report_submitted_success": MessageLookupByLibrary.simpleMessage(
      "הדוח נשלח בהצלחה",
    ),
    "request": MessageLookupByLibrary.simpleMessage("לבקש"),
    "requestSchedule": MessageLookupByLibrary.simpleMessage("תזמן את הבקשה"),
    "request_details": MessageLookupByLibrary.simpleMessage("פרטי הזמנה"),
    "request_export": MessageLookupByLibrary.simpleMessage("בקשת ייצוא נתונים"),
    "request_id_label": MessageLookupByLibrary.simpleMessage("מזהה בקשה"),
    "request_lab_test": MessageLookupByLibrary.simpleMessage("בקש בדיקת מעבדה"),
    "request_payout": MessageLookupByLibrary.simpleMessage("בקשת תשלום"),
    "request_radiology": MessageLookupByLibrary.simpleMessage("בקש הדמיה"),
    "request_submitted_desc": MessageLookupByLibrary.simpleMessage(
      "בקשתך הרפואית נשלחה והיא בטיפול הצוות שלנו.",
    ),
    "request_submitted_successfully": MessageLookupByLibrary.simpleMessage(
      "הבקשה נשלחה בהצלחה",
    ),
    "request_visit": MessageLookupByLibrary.simpleMessage("בקש ביקור"),
    "requested_amount": MessageLookupByLibrary.simpleMessage("סכום מבוקש"),
    "requested_status": MessageLookupByLibrary.simpleMessage("לפי בקשה"),
    "requests": MessageLookupByLibrary.simpleMessage("בקשות"),
    "required_field": MessageLookupByLibrary.simpleMessage("דרוש"),
    "resend": MessageLookupByLibrary.simpleMessage("שידור חוזר?"),
    "resendOtp": MessageLookupByLibrary.simpleMessage("שידור חוזר?"),
    "resend_code_prefix": MessageLookupByLibrary.simpleMessage(
      "שלח שוב את הקוד במהלך",
    ),
    "reset_password": MessageLookupByLibrary.simpleMessage("הגדר סיסמה חדשה"),
    "respiratory_rate": MessageLookupByLibrary.simpleMessage("קצב נשימה"),
    "rest_recommendation_label": MessageLookupByLibrary.simpleMessage(
      "טיפ למנוחה",
    ),
    "restrooms": MessageLookupByLibrary.simpleMessage("שרותים"),
    "retake_label": MessageLookupByLibrary.simpleMessage("צילום מחדש"),
    "retry": MessageLookupByLibrary.simpleMessage("נסה שוב"),
    "return_home": MessageLookupByLibrary.simpleMessage("חזור הביתה"),
    "return_to_execution": MessageLookupByLibrary.simpleMessage("חזרה ליישום"),
    "return_to_execution_button": MessageLookupByLibrary.simpleMessage(
      "חזרה ליישום",
    ),
    "review_booking": MessageLookupByLibrary.simpleMessage("הערכת הזמנה"),
    "review_submitted": MessageLookupByLibrary.simpleMessage(
      "הדירוג נשלח בהצלחה",
    ),
    "reviews_count": m21,
    "role": MessageLookupByLibrary.simpleMessage("התפקיד"),
    "rooftopDeck": MessageLookupByLibrary.simpleMessage("משטח עליון"),
    "route_label": MessageLookupByLibrary.simpleMessage("נתיב"),
    "route_optimize_not_available": MessageLookupByLibrary.simpleMessage(
      "אופטימיזציית מסלול עדיין לא זמינה",
    ),
    "route_progress_label": MessageLookupByLibrary.simpleMessage(
      "התקדמות המסלול",
    ),
    "routes_title": MessageLookupByLibrary.simpleMessage("מסלול היום"),
    "routine_label": MessageLookupByLibrary.simpleMessage("שגרתי"),
    "safety_concern": MessageLookupByLibrary.simpleMessage("דאגות בטיחות"),
    "saled": MessageLookupByLibrary.simpleMessage("נמכר"),
    "sat_short": MessageLookupByLibrary.simpleMessage("שבת"),
    "saunaSteamRoom": MessageLookupByLibrary.simpleMessage("סאונה/חדר אדים"),
    "save_allergy_button": MessageLookupByLibrary.simpleMessage("שמור רגישות"),
    "save_as_draft": MessageLookupByLibrary.simpleMessage("שמור כטיוטה"),
    "save_changes": MessageLookupByLibrary.simpleMessage("שמור שינויים"),
    "save_changes_button": MessageLookupByLibrary.simpleMessage("שמור שינויים"),
    "save_draft": MessageLookupByLibrary.simpleMessage("שמור טיוטה"),
    "save_label": MessageLookupByLibrary.simpleMessage("שמירה"),
    "save_location_btn": MessageLookupByLibrary.simpleMessage("שמירת כתובת"),
    "save_member": MessageLookupByLibrary.simpleMessage("שמור פרטי חבר"),
    "save_slot": MessageLookupByLibrary.simpleMessage("שמור תקופה"),
    "save_vitals": MessageLookupByLibrary.simpleMessage("שמירת סימנים חיוניים"),
    "saved_locations": MessageLookupByLibrary.simpleMessage("מיקומים שמורים"),
    "scan_id_required": MessageLookupByLibrary.simpleMessage(
      "יש לסרוק את תעודת המטופל לפני ההמשך",
    ),
    "scan_id_with_camera": MessageLookupByLibrary.simpleMessage("סריקה במצלמה"),
    "scan_meds_label": MessageLookupByLibrary.simpleMessage("סריקת תרופות"),
    "scan_patient_id": MessageLookupByLibrary.simpleMessage(
      "סריקת תעודת מטופל",
    ),
    "schedule": MessageLookupByLibrary.simpleMessage("לוח"),
    "schedule_home_visit_button": MessageLookupByLibrary.simpleMessage(
      "שמירת פרטי הביקור",
    ),
    "schedule_home_visit_subtitle": MessageLookupByLibrary.simpleMessage(
      "הזן את הפרטים למטה כדי לתזמן ביקור חדש למטופל.",
    ),
    "schedule_home_visit_title": MessageLookupByLibrary.simpleMessage(
      "תזמון ביקור בית",
    ),
    "schedule_label": MessageLookupByLibrary.simpleMessage("לוח"),
    "schedule_new_absence": MessageLookupByLibrary.simpleMessage(
      "תזמן היעדרות חדשה",
    ),
    "schedule_order": MessageLookupByLibrary.simpleMessage("תזמן את הבקשה"),
    "schedule_visit": MessageLookupByLibrary.simpleMessage("קבע ביקור"),
    "scheduled_break_label": MessageLookupByLibrary.simpleMessage(
      "הפסקה מתוזמנת",
    ),
    "scheduled_breaks": MessageLookupByLibrary.simpleMessage("הפסקות מתוזמנות"),
    "scheduled_caps": MessageLookupByLibrary.simpleMessage("מתוזמן"),
    "scheduled_for": MessageLookupByLibrary.simpleMessage("מתוכנן ל"),
    "scheduled_for_label": MessageLookupByLibrary.simpleMessage("מתוכנן ל"),
    "scheduled_label": MessageLookupByLibrary.simpleMessage("מתוזמן"),
    "scheduled_prefix": MessageLookupByLibrary.simpleMessage("מתוזמן"),
    "scheduled_status_label": MessageLookupByLibrary.simpleMessage("מתוזמן"),
    "scribing_live": MessageLookupByLibrary.simpleMessage("תמלול בשידור חי..."),
    "scrollForMore": MessageLookupByLibrary.simpleMessage("החלק לעוד"),
    "search": MessageLookupByLibrary.simpleMessage("חיפוש"),
    "searchFor": MessageLookupByLibrary.simpleMessage("חפש..."),
    "searchNow": MessageLookupByLibrary.simpleMessage("חפש עכשיו"),
    "search_location": MessageLookupByLibrary.simpleMessage("חיפוש מיקום"),
    "search_patient_case_hint": MessageLookupByLibrary.simpleMessage(
      "חיפוש שם מטופל, מזהה או מספר תיק...",
    ),
    "search_patients_hint": MessageLookupByLibrary.simpleMessage(
      "חיפוש מטופלים...",
    ),
    "search_records_label": MessageLookupByLibrary.simpleMessage(
      "חיפוש ורשומות",
    ),
    "second_step": MessageLookupByLibrary.simpleMessage("שלב 2"),
    "seconds": MessageLookupByLibrary.simpleMessage("שניות"),
    "secure_encrypted": MessageLookupByLibrary.simpleMessage("מאובטח ומוצפן"),
    "secure_encrypted_badge": MessageLookupByLibrary.simpleMessage(
      "תשלום מאובטח ומוצפן",
    ),
    "secure_pay_badge": MessageLookupByLibrary.simpleMessage("תשלום מאובטח"),
    "secure_payment": MessageLookupByLibrary.simpleMessage("תשלום מאובטח"),
    "security": MessageLookupByLibrary.simpleMessage("בטחון"),
    "security24_7": MessageLookupByLibrary.simpleMessage("אבטחה 24/7"),
    "securityServices": MessageLookupByLibrary.simpleMessage("שירותי אבטחה"),
    "securitySystem": MessageLookupByLibrary.simpleMessage("מערכת אבטחה"),
    "security_biometrics_label": MessageLookupByLibrary.simpleMessage(
      "אבטחה וזיהוי ביומטרי",
    ),
    "security_checklist_title": MessageLookupByLibrary.simpleMessage(
      "רשימת תיוג אבטחה",
    ),
    "see_all": MessageLookupByLibrary.simpleMessage("הצג הכל"),
    "see_all_label": MessageLookupByLibrary.simpleMessage("הצג הכל"),
    "see_details": MessageLookupByLibrary.simpleMessage("הצג פרטים"),
    "selectAdType": MessageLookupByLibrary.simpleMessage("בחר את סוג המודעה"),
    "selectArea": MessageLookupByLibrary.simpleMessage("הגדירו את השטח"),
    "selectDate": MessageLookupByLibrary.simpleMessage("בחר את התאריך"),
    "selectDetailsAccurately": MessageLookupByLibrary.simpleMessage(
      "הגדירו במדויק את האזור, המטרה, הסוג והסוג",
    ),
    "selectGender": MessageLookupByLibrary.simpleMessage("בחר מגדר"),
    "selectRole": MessageLookupByLibrary.simpleMessage("בחר את התפקיד"),
    "selectTheTypeOfAdYouWantToAdd": MessageLookupByLibrary.simpleMessage(
      "בחר את סוג המודעה שברצונך להוסיף",
    ),
    "selectType": MessageLookupByLibrary.simpleMessage("בחר את הסוג"),
    "select_allergy_type": MessageLookupByLibrary.simpleMessage(
      "בחר את סוג האלרגיה",
    ),
    "select_anatomical_region": MessageLookupByLibrary.simpleMessage(
      "בחר אזור אנטומי",
    ),
    "select_blood_type": MessageLookupByLibrary.simpleMessage(
      "אנא בחר את סוג הדם שלך",
    ),
    "select_cancel_reason": MessageLookupByLibrary.simpleMessage(
      "ציין סיבת ביטול",
    ),
    "select_cancellation_reason": MessageLookupByLibrary.simpleMessage(
      "בחר סיבת ביטול",
    ),
    "select_category": MessageLookupByLibrary.simpleMessage("בחר קטגוריה"),
    "select_date": MessageLookupByLibrary.simpleMessage(
      "אנא בחר את תאריך הלידה שלך",
    ),
    "select_department_hint": MessageLookupByLibrary.simpleMessage("בחר מחלקה"),
    "select_dob": MessageLookupByLibrary.simpleMessage(
      "אנא בחר את תאריך הלידה שלך",
    ),
    "select_doctor_subtitle": MessageLookupByLibrary.simpleMessage(
      "בחר מתוך הרופאים המטפלים שלך",
    ),
    "select_doctor_title": MessageLookupByLibrary.simpleMessage("בחירת רופא"),
    "select_document_file": MessageLookupByLibrary.simpleMessage("בחירת קובץ"),
    "select_fluid_type": MessageLookupByLibrary.simpleMessage(
      "יש לבחור סוג נוזל",
    ),
    "select_hint": MessageLookupByLibrary.simpleMessage("לבחור"),
    "select_journal_subtitle": MessageLookupByLibrary.simpleMessage(
      "חיפוש וניהול יומני מטופלים, מדיניות ורשומות מחלקתיות בכל האתרים הקליניים.",
    ),
    "select_journal_title": MessageLookupByLibrary.simpleMessage("בחירת יומן"),
    "select_lab_tests": MessageLookupByLibrary.simpleMessage(
      "בחר בדיקות מעבדה",
    ),
    "select_location": MessageLookupByLibrary.simpleMessage("לאתר"),
    "select_payment_method": MessageLookupByLibrary.simpleMessage(
      "בחר אמצעי תשלום",
    ),
    "select_payout_method_caps": MessageLookupByLibrary.simpleMessage(
      "בחר אמצעי תשלום",
    ),
    "select_reason": MessageLookupByLibrary.simpleMessage("בחר סיבה"),
    "select_relationship": MessageLookupByLibrary.simpleMessage(
      "אנא בחר מערכת יחסים",
    ),
    "select_scan_type": MessageLookupByLibrary.simpleMessage("בחר סוג סריקה"),
    "select_service_first": MessageLookupByLibrary.simpleMessage(
      "אנא בחר תחילה את השירות",
    ),
    "select_site_hint": MessageLookupByLibrary.simpleMessage("בחר אתר"),
    "select_specific_area": MessageLookupByLibrary.simpleMessage(
      "בחר אזור ספציפי",
    ),
    "selectedLocation": MessageLookupByLibrary.simpleMessage("מיקום ספציפי"),
    "selected_address_label": MessageLookupByLibrary.simpleMessage(
      "הכתובת לביקור הרופא",
    ),
    "selected_tests": MessageLookupByLibrary.simpleMessage("בדיקות נבחרות:"),
    "sell": MessageLookupByLibrary.simpleMessage("מכירה"),
    "seller_phone": MessageLookupByLibrary.simpleMessage(
      "הטלפון הנייד של המוכר",
    ),
    "send": MessageLookupByLibrary.simpleMessage("שלח"),
    "send_reset_link": MessageLookupByLibrary.simpleMessage("שלח קישור לאיפוס"),
    "sent_to_wallet": MessageLookupByLibrary.simpleMessage("נשלח לארנק"),
    "sent_to_wallet_label": MessageLookupByLibrary.simpleMessage("נשלח לארנק"),
    "serviceFee": MessageLookupByLibrary.simpleMessage("דמי שירות"),
    "service_advantages": MessageLookupByLibrary.simpleMessage("יתרונות שירות"),
    "service_default": MessageLookupByLibrary.simpleMessage("שרות"),
    "service_delivery_desc": MessageLookupByLibrary.simpleMessage(
      "כדי לנהל את הרישום שלך ולספק תכונות חיוניות של הפלטפורמה שלנו.",
    ),
    "service_delivery_title": MessageLookupByLibrary.simpleMessage(
      "מתן השירות",
    ),
    "service_description": MessageLookupByLibrary.simpleMessage(
      "עם Hospedale, אתה כבר לא צריך להסיר את הצמיגים! אנו מספקים לכם שירותי החלפת צמיגים, התאמת איזון וכיוון גלגלים באיכות גבוהה ומהירות ביצוע, בין אם במרכז ובין אם במיקומכם. אתה יכול לבחור מבין מיטב המותגים, והצוותים הטכניים שלנו מבטיחים התקנה בטוחה וביצועים מושלמים לרכב שלך, כך שתוכל לנהוג בראש שקט.",
    ),
    "service_details": MessageLookupByLibrary.simpleMessage("פרטי שירות"),
    "service_details_assessment": MessageLookupByLibrary.simpleMessage(
      "פרטי שירות והערכה",
    ),
    "service_features": MessageLookupByLibrary.simpleMessage("יתרונות שירות"),
    "service_fee": MessageLookupByLibrary.simpleMessage("דמי שירות"),
    "service_info": MessageLookupByLibrary.simpleMessage("מידע שירות"),
    "service_label": MessageLookupByLibrary.simpleMessage("שרות"),
    "service_performance_trend": MessageLookupByLibrary.simpleMessage(
      "מגמת ביצועי שירות",
    ),
    "service_price": MessageLookupByLibrary.simpleMessage("מחיר שירות"),
    "service_requested_label": MessageLookupByLibrary.simpleMessage(
      "שירות נדרש",
    ),
    "service_review": MessageLookupByLibrary.simpleMessage("הערכת שירות"),
    "service_type_label": MessageLookupByLibrary.simpleMessage("סוג שירות"),
    "services": MessageLookupByLibrary.simpleMessage("שירותים"),
    "set_as_primary": MessageLookupByLibrary.simpleMessage("קבע ככתובת ראשית"),
    "set_as_primary_loc": MessageLookupByLibrary.simpleMessage(
      "קבע ככתובת הראשית שלי",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("הגדרות"),
    "severity_label": MessageLookupByLibrary.simpleMessage("עצמה:"),
    "severity_title": MessageLookupByLibrary.simpleMessage("מצוקה"),
    "sewageSystem": MessageLookupByLibrary.simpleMessage("מערכת ניקוז"),
    "share": MessageLookupByLibrary.simpleMessage("שיתוף"),
    "shareLink": m22,
    "share_love": MessageLookupByLibrary.simpleMessage(
      "שתפו את האפליקציה וקבלו פרסים",
    ),
    "share_medical_info_label": MessageLookupByLibrary.simpleMessage(
      "שיתוף מידע רפואי",
    ),
    "sharedGym": MessageLookupByLibrary.simpleMessage("חדר כושר משותף"),
    "sharedPool": MessageLookupByLibrary.simpleMessage("בריכת שחייה משותפת"),
    "shift_hours_label": MessageLookupByLibrary.simpleMessage("שעות משמרת"),
    "shift_label": MessageLookupByLibrary.simpleMessage("משמרת"),
    "show_profile_in_discovery": MessageLookupByLibrary.simpleMessage(
      "הצג את הפרופיל שלך בתוצאות החיפוש",
    ),
    "signUpWithApple": MessageLookupByLibrary.simpleMessage("הרשמה עם Apple"),
    "signUpWithGoogle": MessageLookupByLibrary.simpleMessage("הרשמה עם Google"),
    "sign_and_submit": MessageLookupByLibrary.simpleMessage("חתום ושלח"),
    "sign_confirm_desc": MessageLookupByLibrary.simpleMessage(
      "בחתימה, אתה מאשר שהטיפול המתועד משקף את הביקור שניתן.",
    ),
    "sign_here_hint": MessageLookupByLibrary.simpleMessage("חתום כאן עם האצבע"),
    "sign_in_desc": MessageLookupByLibrary.simpleMessage(
      "התחברו כדי לגשת ללוח הבקרה הרפואי שלכם.",
    ),
    "sign_out": MessageLookupByLibrary.simpleMessage("התנתק"),
    "sign_up": MessageLookupByLibrary.simpleMessage("הרשמה"),
    "sign_up_apple": MessageLookupByLibrary.simpleMessage("הרשמה עם Apple"),
    "sign_up_google": MessageLookupByLibrary.simpleMessage("הרשמה עם Google"),
    "signature_is_required": MessageLookupByLibrary.simpleMessage(
      "נדרשת חתימה",
    ),
    "signed_on": m23,
    "skip": MessageLookupByLibrary.simpleMessage("דלג"),
    "slots_added_success": MessageLookupByLibrary.simpleMessage(
      "תקופות נוספו בהצלחה",
    ),
    "slots_count_caps": m24,
    "slots_label_caps": MessageLookupByLibrary.simpleMessage("תקופות"),
    "smartHomeFeatures": MessageLookupByLibrary.simpleMessage(
      "תכונות של בית חכם",
    ),
    "snapchat": MessageLookupByLibrary.simpleMessage("סנאפצ\'ט"),
    "soap_note_draft": MessageLookupByLibrary.simpleMessage("טיוטת רשומת SOAP"),
    "socialMediaLinks": MessageLookupByLibrary.simpleMessage(
      "קישורי מדיה חברתית",
    ),
    "solarPower": MessageLookupByLibrary.simpleMessage("אנרגיה סולארית"),
    "sold": MessageLookupByLibrary.simpleMessage("הכרטיסים אזלו"),
    "something_went_wrong_label": MessageLookupByLibrary.simpleMessage(
      "משהו השתבש",
    ),
    "spare_parts": MessageLookupByLibrary.simpleMessage("חלפים"),
    "special_notes_hint": MessageLookupByLibrary.simpleMessage(
      "יש הערות או הנחיות מיוחדות?",
    ),
    "specialization_label": MessageLookupByLibrary.simpleMessage("התמחות"),
    "specializations_label": MessageLookupByLibrary.simpleMessage("התמחויות"),
    "specialties_label": MessageLookupByLibrary.simpleMessage("התמחויות"),
    "specific_tasks_caps": MessageLookupByLibrary.simpleMessage(
      "משימות ספציפיות",
    ),
    "spo2_hint": MessageLookupByLibrary.simpleMessage("לדוגמה: 98"),
    "spo2_label": MessageLookupByLibrary.simpleMessage("ריווי חמצן בדם"),
    "staff_label": MessageLookupByLibrary.simpleMessage("צוות רפואי"),
    "standard_hours_label": MessageLookupByLibrary.simpleMessage(
      "שעות סטנדרטיות",
    ),
    "standard_working_hours": MessageLookupByLibrary.simpleMessage(
      "שעות עבודה סטנדרטיות",
    ),
    "start_assessment": MessageLookupByLibrary.simpleMessage(
      "מעקב אחר ביקורים",
    ),
    "start_assessment_button": MessageLookupByLibrary.simpleMessage(
      "התחל את ההערכה",
    ),
    "start_chat_doctor": MessageLookupByLibrary.simpleMessage(
      "פתיחת שיחה עם הרופא",
    ),
    "start_date": MessageLookupByLibrary.simpleMessage("תחילתה של ההיסטוריה"),
    "start_label_caps": MessageLookupByLibrary.simpleMessage("התחל"),
    "start_report": MessageLookupByLibrary.simpleMessage("התחל דוח"),
    "start_time": MessageLookupByLibrary.simpleMessage("ראשית הזמן"),
    "start_treatment": MessageLookupByLibrary.simpleMessage("התחל טיפול"),
    "start_treatment_button": MessageLookupByLibrary.simpleMessage(
      "התחל טיפול",
    ),
    "start_visit": MessageLookupByLibrary.simpleMessage("התחל את הביקור"),
    "start_visit_button": MessageLookupByLibrary.simpleMessage("התחלת ביקור"),
    "start_visit_label": MessageLookupByLibrary.simpleMessage("התחלת ביקור"),
    "stat_label": MessageLookupByLibrary.simpleMessage("מיידי (STAT)"),
    "stat_not_available": MessageLookupByLibrary.simpleMessage("עדיין לא זמין"),
    "status": MessageLookupByLibrary.simpleMessage("סטטוס"),
    "status_label": MessageLookupByLibrary.simpleMessage("סטטוס"),
    "status_label_caps": MessageLookupByLibrary.simpleMessage("סטטוס"),
    "status_updates_automatically": MessageLookupByLibrary.simpleMessage(
      "שלב זה מתעדכן אוטומטית ולא ניתן לשנותו ידנית.",
    ),
    "stc_pay": MessageLookupByLibrary.simpleMessage("STC Pay"),
    "step1": MessageLookupByLibrary.simpleMessage(
      "שלב 1 - השלם את תהליך ההזמנה",
    ),
    "step2": MessageLookupByLibrary.simpleMessage("שלב 2 - קבע את המיקום"),
    "step3": MessageLookupByLibrary.simpleMessage("שלב 3 - סקור את הנתונים"),
    "storageSpace": MessageLookupByLibrary.simpleMessage("מקום אחסון"),
    "store": MessageLookupByLibrary.simpleMessage("חנות"),
    "street": MessageLookupByLibrary.simpleMessage("רחוב"),
    "street_name": MessageLookupByLibrary.simpleMessage("שם רחוב"),
    "sub_total": MessageLookupByLibrary.simpleMessage("סכום משנה"),
    "subjective_caps": MessageLookupByLibrary.simpleMessage("סובייקטיבי"),
    "submit": MessageLookupByLibrary.simpleMessage("שלח"),
    "submitReview": MessageLookupByLibrary.simpleMessage("שלח הערכה"),
    "submit_documentation": MessageLookupByLibrary.simpleMessage("שלח תיעוד"),
    "submit_feedback": MessageLookupByLibrary.simpleMessage("שלח הערכה"),
    "submit_iv_report": MessageLookupByLibrary.simpleMessage(
      "שליחת דוח נוזלים",
    ),
    "submit_order": MessageLookupByLibrary.simpleMessage("שלח הזמנה"),
    "submit_report": MessageLookupByLibrary.simpleMessage("שלח דוח"),
    "submit_request": MessageLookupByLibrary.simpleMessage("שלח בקשה"),
    "submit_review": MessageLookupByLibrary.simpleMessage("שלח הערכה"),
    "submitting_verification": MessageLookupByLibrary.simpleMessage("שולח..."),
    "substitute_coverage_note": MessageLookupByLibrary.simpleMessage(
      "המחליף יקבל את כל בקשות השליחה הלא-קריטיות בזמן היעדרותך המתוזמנת.",
    ),
    "subtotal": MessageLookupByLibrary.simpleMessage("סכום משנה"),
    "success": MessageLookupByLibrary.simpleMessage("הצלחה"),
    "suggestions_label": MessageLookupByLibrary.simpleMessage("הצעות"),
    "sun_short": MessageLookupByLibrary.simpleMessage("יום ראשון"),
    "support": MessageLookupByLibrary.simpleMessage("תמיכה טכנית"),
    "support_description": MessageLookupByLibrary.simpleMessage(
      "צוות התמיכה זמין עבורך 24/7 לכל שאלה",
    ),
    "support_legal": MessageLookupByLibrary.simpleMessage("תמיכה וחוק"),
    "support_team_subtitle": MessageLookupByLibrary.simpleMessage(
      "נציגי התמיכה שלנו זמינים לשירותך",
    ),
    "support_team_title": MessageLookupByLibrary.simpleMessage("צוות התמיכה"),
    "swimmingPool": MessageLookupByLibrary.simpleMessage("בריכת שחייה"),
    "systolic": MessageLookupByLibrary.simpleMessage("סיסטולי"),
    "systolic_label": MessageLookupByLibrary.simpleMessage("סיסטולי"),
    "take_photo": MessageLookupByLibrary.simpleMessage("צילום תמונה"),
    "tap_for_directions": MessageLookupByLibrary.simpleMessage(
      "הקש לקבלת הוראות הגעה",
    ),
    "tap_to_scan_id": MessageLookupByLibrary.simpleMessage("הקש לסריקת תעודה"),
    "task_adherence": MessageLookupByLibrary.simpleMessage("עמידה במשימות"),
    "tasks_label": MessageLookupByLibrary.simpleMessage("משימות"),
    "tax_included_label": MessageLookupByLibrary.simpleMessage("כולל מע\"מ"),
    "technical_support": MessageLookupByLibrary.simpleMessage("תמיכה טכנית"),
    "technician_services": MessageLookupByLibrary.simpleMessage(
      "שירותים טכניים",
    ),
    "telehealth_consent_content": MessageLookupByLibrary.simpleMessage(
      "על ידי שימוש בשירותי הבריאות שלנו, אתה מכיר במגבלות של ייעוץ טלפוני ומסכים לקבל טיפול באמצעות ערוצי תקשורת אלקטרוניים.",
    ),
    "telehealth_consent_title": MessageLookupByLibrary.simpleMessage(
      "הסכמה לטלמדיסין",
    ),
    "tell_us_more": MessageLookupByLibrary.simpleMessage("ספר לנו עוד..."),
    "temp_bp": MessageLookupByLibrary.simpleMessage("טמפרטורה ולחץ דם"),
    "temp_celsius_label": MessageLookupByLibrary.simpleMessage("טמפרטורה (°C)"),
    "temp_hint": MessageLookupByLibrary.simpleMessage("לדוגמה: 37.5"),
    "temp_short": MessageLookupByLibrary.simpleMessage("טמפ׳"),
    "temperature": MessageLookupByLibrary.simpleMessage("טמפרטורה"),
    "temperature_label": MessageLookupByLibrary.simpleMessage("טמפרטורה"),
    "tennisBasketballCourt": MessageLookupByLibrary.simpleMessage(
      "מגרש טניס/כדורסל",
    ),
    "termsOfAddition": MessageLookupByLibrary.simpleMessage("תנאי הוספה"),
    "terms_and_conditions": MessageLookupByLibrary.simpleMessage(
      "תנאים והגבלות",
    ),
    "terms_apply": MessageLookupByLibrary.simpleMessage(
      "חלים תנאים והגבלות. ההטבות יזכו לאחר הרכישה המוצלחת הראשונה של חברך בסך \$50 או יותר.",
    ),
    "terms_conditions": MessageLookupByLibrary.simpleMessage("תנאים והגבלות"),
    "terms_of_service": MessageLookupByLibrary.simpleMessage("תנאים והגבלות"),
    "terms_of_use": MessageLookupByLibrary.simpleMessage("תנאי השימוש"),
    "thank_you": MessageLookupByLibrary.simpleMessage("תודה על זמנך"),
    "thanks_for_time": MessageLookupByLibrary.simpleMessage("תודה על זמנך"),
    "third_step": MessageLookupByLibrary.simpleMessage("שלב 3"),
    "thu_short": MessageLookupByLibrary.simpleMessage("יום חמישי"),
    "tiktok": MessageLookupByLibrary.simpleMessage("טיק טוק"),
    "timeAgo": m25,
    "timeAgoDay": m26,
    "timeAgoHour": m27,
    "timeAgoMinute": m28,
    "time_future": MessageLookupByLibrary.simpleMessage(
      "הזמן המדויק חייב להיות בעתיד",
    ),
    "time_label": MessageLookupByLibrary.simpleMessage("הזמן"),
    "time_off": MessageLookupByLibrary.simpleMessage("חופשה"),
    "tires_and_wheels": MessageLookupByLibrary.simpleMessage("צמיגים וגלגלים"),
    "tires_wheels": MessageLookupByLibrary.simpleMessage("צמיגים וגלגלים"),
    "title_required": MessageLookupByLibrary.simpleMessage("חובה להזין כותרת"),
    "today_goal_caps": MessageLookupByLibrary.simpleMessage("המטרה של היום"),
    "today_label": MessageLookupByLibrary.simpleMessage("היום"),
    "today_tab": MessageLookupByLibrary.simpleMessage("היום"),
    "todays_schedule_label": MessageLookupByLibrary.simpleMessage(
      "לוח הזמנים של היום",
    ),
    "todays_tasks_label": MessageLookupByLibrary.simpleMessage("משימות היום"),
    "total": MessageLookupByLibrary.simpleMessage("סך הכל"),
    "totalCost": MessageLookupByLibrary.simpleMessage("עלות כוללת"),
    "totalVat": MessageLookupByLibrary.simpleMessage("סך הכל (Q.T.C.)"),
    "total_amount_label": MessageLookupByLibrary.simpleMessage("סה\"כ לתשלום"),
    "total_caps": MessageLookupByLibrary.simpleMessage("סה\"כ"),
    "total_cost": MessageLookupByLibrary.simpleMessage("עלות כוללת"),
    "total_distance_label": MessageLookupByLibrary.simpleMessage("מרחק כולל"),
    "total_earnings_label": MessageLookupByLibrary.simpleMessage(
      "סך הכל רווחים",
    ),
    "total_earnings_mtd": MessageLookupByLibrary.simpleMessage(
      "סך הכנסות (החודש)",
    ),
    "total_service_cost": MessageLookupByLibrary.simpleMessage(
      "סך העלות של השירות",
    ),
    "total_service_cost_with_vat": MessageLookupByLibrary.simpleMessage(
      "סך הכל (כולל מע\"מ)",
    ),
    "total_suffix": MessageLookupByLibrary.simpleMessage("סה\"כ"),
    "total_visits_label": MessageLookupByLibrary.simpleMessage("סה\"כ ביקורים"),
    "track_order": MessageLookupByLibrary.simpleMessage("מעקב אחר הזמנות"),
    "tracking_active_label": MessageLookupByLibrary.simpleMessage("מעקב פעיל"),
    "tracking_inactive_label": MessageLookupByLibrary.simpleMessage(
      "מעקב כבוי",
    ),
    "trade": MessageLookupByLibrary.simpleMessage("להחליף"),
    "trashCollection": MessageLookupByLibrary.simpleMessage("איסוף פסולת"),
    "treating_label": MessageLookupByLibrary.simpleMessage("בטיפול"),
    "treating_step": MessageLookupByLibrary.simpleMessage("הטיפול בעיצומו"),
    "treatment_completed": MessageLookupByLibrary.simpleMessage(
      "הטיפול הושלם בהצלחה",
    ),
    "treatment_given": MessageLookupByLibrary.simpleMessage("ניתן טיפול"),
    "treatment_given_hint": MessageLookupByLibrary.simpleMessage("ניתן טיפול"),
    "treatment_in_progress": MessageLookupByLibrary.simpleMessage(
      "הטיפול בעיצומו",
    ),
    "treatment_started": MessageLookupByLibrary.simpleMessage("הטיפול החל"),
    "treatment_started_msg": MessageLookupByLibrary.simpleMessage("הטיפול החל"),
    "tue_short": MessageLookupByLibrary.simpleMessage("יום שלישי"),
    "twitter": MessageLookupByLibrary.simpleMessage("טוויטר"),
    "type_clinical_findings": MessageLookupByLibrary.simpleMessage(
      "הקלד ממצאים קליניים כאן...",
    ),
    "type_message": MessageLookupByLibrary.simpleMessage("כתוב הודעה..."),
    "un_known": MessageLookupByLibrary.simpleMessage("לא ידוע"),
    "unable_proceed_desc": MessageLookupByLibrary.simpleMessage(
      "אם אינך יכול להמשיך בביקור זה, אנא בחר סיבה למטה.",
    ),
    "unavailable_label": MessageLookupByLibrary.simpleMessage("לא זמין"),
    "unified_health_feed": MessageLookupByLibrary.simpleMessage(
      "פיד בריאות מאוחד",
    ),
    "unit_label": MessageLookupByLibrary.simpleMessage("יחידה"),
    "unknown_allergy": MessageLookupByLibrary.simpleMessage("רגישות לא ידועה"),
    "unknown_doctor": MessageLookupByLibrary.simpleMessage("רופא לא ידוע"),
    "unpaid": MessageLookupByLibrary.simpleMessage("ללא תשלום"),
    "unpaid_status": MessageLookupByLibrary.simpleMessage("התשלום לא בוצע"),
    "unread_only": MessageLookupByLibrary.simpleMessage("לא נקרא בלבד"),
    "unverified_label": MessageLookupByLibrary.simpleMessage("לא מאומת"),
    "upcoming": MessageLookupByLibrary.simpleMessage("קרובים"),
    "upcoming_label": MessageLookupByLibrary.simpleMessage("קרובים"),
    "upcoming_tab": MessageLookupByLibrary.simpleMessage("קרוב"),
    "upcoming_visits": MessageLookupByLibrary.simpleMessage("ביקורים קרובים"),
    "update": MessageLookupByLibrary.simpleMessage("עדכן"),
    "updateAd": MessageLookupByLibrary.simpleMessage("עדכן את המודעה"),
    "update_availability": MessageLookupByLibrary.simpleMessage("עדכן זמינות"),
    "update_clinical_record_for": MessageLookupByLibrary.simpleMessage(
      "עדכן רשומה קלינית עבור:",
    ),
    "update_details": MessageLookupByLibrary.simpleMessage("עדכן פרטים"),
    "update_password_button": MessageLookupByLibrary.simpleMessage(
      "עדכן סיסמה",
    ),
    "updates": MessageLookupByLibrary.simpleMessage("עדכונים"),
    "upload": MessageLookupByLibrary.simpleMessage("העלאה"),
    "upload_failed_caps": MessageLookupByLibrary.simpleMessage(
      "ההעלאה נכשלה - הקש לניסיון חוזר",
    ),
    "upload_id_document": MessageLookupByLibrary.simpleMessage(
      "העלאת תעודה מזהה",
    ),
    "upload_medical_file": MessageLookupByLibrary.simpleMessage(
      "העלאת קובץ רפואי",
    ),
    "upload_new_document": MessageLookupByLibrary.simpleMessage(
      "העלה מסמך חדש",
    ),
    "upload_new_report": MessageLookupByLibrary.simpleMessage("העלה דוח חדש"),
    "upload_symptom_photo": MessageLookupByLibrary.simpleMessage(
      "העלה תמונת תסמין",
    ),
    "uploaded_at_label": m29,
    "uploading_label": MessageLookupByLibrary.simpleMessage("מעלה..."),
    "urgent_alerts_caps": MessageLookupByLibrary.simpleMessage("התראות דחופות"),
    "urgent_alerts_label": MessageLookupByLibrary.simpleMessage(
      "התראות דחופות",
    ),
    "urgent_label": MessageLookupByLibrary.simpleMessage("דחוף"),
    "urgent_tab": MessageLookupByLibrary.simpleMessage("דחוף"),
    "urgent_visit_label": MessageLookupByLibrary.simpleMessage("ביקור דחוף"),
    "urgent_visits": MessageLookupByLibrary.simpleMessage("ביקורים דחופים"),
    "use_sms_instead": MessageLookupByLibrary.simpleMessage(
      "השתמש בהודעות טקסט במקום זאת",
    ),
    "used": MessageLookupByLibrary.simpleMessage("משומש"),
    "user_resp_content": MessageLookupByLibrary.simpleMessage(
      "אתה אחראי לספק היסטוריה רפואית מדויקת ולמלא אחר ההנחיות המסופקות על ידי אנשי מקצוע בתחום הבריאות בפלטפורמה.",
    ),
    "user_resp_title": MessageLookupByLibrary.simpleMessage("אחריות המשתמש"),
    "verification_code_desc": MessageLookupByLibrary.simpleMessage(
      "שלחנו קוד בן 6 ספרות ל-WhatsApp שלכם ב-\n+1 234 ••• ••01",
    ),
    "verification_code_title": MessageLookupByLibrary.simpleMessage(
      "קוד אימות",
    ),
    "verification_history": MessageLookupByLibrary.simpleMessage(
      "היסטוריית אימות",
    ),
    "verification_rejected": MessageLookupByLibrary.simpleMessage("אימות נדחה"),
    "verification_rejected_desc": MessageLookupByLibrary.simpleMessage(
      "התעודה שהועלתה אינה עומדת בדרישות שלנו. אנא נסה להעלות שוב.",
    ),
    "verified_desc": MessageLookupByLibrary.simpleMessage(
      "תודה! הזהות שלך אומתה בהצלחה.",
    ),
    "verified_label": MessageLookupByLibrary.simpleMessage("מאומת"),
    "verified_patient": MessageLookupByLibrary.simpleMessage("מטופל מאומת"),
    "verify_continue_button": MessageLookupByLibrary.simpleMessage(
      "אימות ומעקב",
    ),
    "verify_identity_desc": MessageLookupByLibrary.simpleMessage(
      "כדי לקבל גישה לכל השירותים הרפואיים, אנא הזן מספר זהות והעלה צילום תעודה מזהה.",
    ),
    "verify_patient_id_desc": MessageLookupByLibrary.simpleMessage(
      "נא לאמת את זהות המטופל באמצעות תעודה מזהה שהונפקה על ידי הממשלה.",
    ),
    "very_good": MessageLookupByLibrary.simpleMessage("טוב מאוד"),
    "vetted_pro_badge": MessageLookupByLibrary.simpleMessage(
      "צוות רפואי מוסמך",
    ),
    "viewAll": MessageLookupByLibrary.simpleMessage("הצג הכל"),
    "view_all": MessageLookupByLibrary.simpleMessage("הצג הכל"),
    "view_all_label": MessageLookupByLibrary.simpleMessage("הצג הכל"),
    "view_all_reviews": MessageLookupByLibrary.simpleMessage(
      "צפה בכל הביקורות",
    ),
    "view_details": MessageLookupByLibrary.simpleMessage("צפייה בפרטים"),
    "view_details_label": MessageLookupByLibrary.simpleMessage("הצגת פרטים"),
    "view_label": MessageLookupByLibrary.simpleMessage("צפייה"),
    "view_live_area_map": MessageLookupByLibrary.simpleMessage(
      "צפה במפת אזור חי",
    ),
    "view_on_map": MessageLookupByLibrary.simpleMessage("הצג על המפה"),
    "view_request_details": MessageLookupByLibrary.simpleMessage(
      "צפה בפרטי הבקשה",
    ),
    "view_tracking": MessageLookupByLibrary.simpleMessage("הצג מעקב"),
    "view_visit_details_desc": MessageLookupByLibrary.simpleMessage(
      "הצגת כל פרטי הביקור",
    ),
    "visa_label": MessageLookupByLibrary.simpleMessage("כרטיס אשראי"),
    "visit_code_label": MessageLookupByLibrary.simpleMessage("קוד ביקור"),
    "visit_completed": MessageLookupByLibrary.simpleMessage("הביקור הושלם"),
    "visit_completed_desc": MessageLookupByLibrary.simpleMessage(
      "הביקור הסתיים בהצלחה. תודה על השירות שלך.",
    ),
    "visit_completed_success": MessageLookupByLibrary.simpleMessage(
      "הביקור הושלם בהצלחה!",
    ),
    "visit_completion_notes_hint": MessageLookupByLibrary.simpleMessage(
      "הוסף הערות נוספות לגבי הביקור",
    ),
    "visit_completion_submitted": MessageLookupByLibrary.simpleMessage(
      "דוח סיום הביקור נשלח",
    ),
    "visit_completion_title": MessageLookupByLibrary.simpleMessage(
      "סיום ביקור",
    ),
    "visit_details": MessageLookupByLibrary.simpleMessage("פרטי הביקור"),
    "visit_details_label": MessageLookupByLibrary.simpleMessage("פרטי הביקור"),
    "visit_details_title": MessageLookupByLibrary.simpleMessage("פרטי הביקור"),
    "visit_execution_title": MessageLookupByLibrary.simpleMessage(
      "ביצוע ביקור",
    ),
    "visit_history": MessageLookupByLibrary.simpleMessage("היסטוריית ביקורים"),
    "visit_id_label": MessageLookupByLibrary.simpleMessage("מזהה ביקור"),
    "visit_in_progress": MessageLookupByLibrary.simpleMessage("הביקור בעיצומו"),
    "visit_not_found_desc": MessageLookupByLibrary.simpleMessage(
      "לא ניתן היה למצוא ביקור זה. ייתכן שהוסר, בוטל, או שאינו משויך אליך.",
    ),
    "visit_not_found_subtitle": MessageLookupByLibrary.simpleMessage(
      "ייתכן שביקור זה הוסר, הוקצה מחדש, או שאינו זמין עוד.",
    ),
    "visit_not_found_title": MessageLookupByLibrary.simpleMessage(
      "הביקור לא נמצא",
    ),
    "visit_outcome": MessageLookupByLibrary.simpleMessage("תוצאת הביקור"),
    "visit_progress": MessageLookupByLibrary.simpleMessage("התקדמות הביקור"),
    "visit_progress_label": MessageLookupByLibrary.simpleMessage(
      "התקדמות הביקור",
    ),
    "visit_report_btn": MessageLookupByLibrary.simpleMessage("דוח ביקור"),
    "visit_report_desc": MessageLookupByLibrary.simpleMessage(
      "רישום ממצאים רפואיים וטיפול",
    ),
    "visit_report_label": MessageLookupByLibrary.simpleMessage("דוח ביקור"),
    "visit_report_submitted_success_desc": MessageLookupByLibrary.simpleMessage(
      "דוח הביקור של המטופל הוגש וטופל בהצלחה.",
    ),
    "visit_successful": MessageLookupByLibrary.simpleMessage("ביקור מוצלח"),
    "visit_successful_title": MessageLookupByLibrary.simpleMessage(
      "הביקור הושלם בהצלחה",
    ),
    "visit_summary_desc": MessageLookupByLibrary.simpleMessage(
      "דוח ביקור המטופל נשלח וטופל בהצלחה.",
    ),
    "visit_summary_title": MessageLookupByLibrary.simpleMessage("סיכום ביקור"),
    "visit_tracking_title": MessageLookupByLibrary.simpleMessage("מעקב ביקור"),
    "visits_done_caps": MessageLookupByLibrary.simpleMessage("ביקורים שהושלמו"),
    "visits_label": MessageLookupByLibrary.simpleMessage("ביקורים"),
    "visits_stat": MessageLookupByLibrary.simpleMessage("לבקר"),
    "visits_title": MessageLookupByLibrary.simpleMessage("ביקורים"),
    "vital_deleted_success": MessageLookupByLibrary.simpleMessage(
      "רשומת המדדים נמחקה בהצלחה.",
    ),
    "vital_details": MessageLookupByLibrary.simpleMessage("פרטי המדדים"),
    "vital_recorded_success": MessageLookupByLibrary.simpleMessage(
      "המדדים נשמרו בהצלחה!",
    ),
    "vital_signs": MessageLookupByLibrary.simpleMessage("מדדי בריאות"),
    "vital_signs_btn": MessageLookupByLibrary.simpleMessage("סימנים חיוניים"),
    "vital_signs_desc": MessageLookupByLibrary.simpleMessage(
      "רישום סימנים חיוניים",
    ),
    "vital_signs_history": MessageLookupByLibrary.simpleMessage(
      "היסטוריית מדדים",
    ),
    "vital_signs_label": MessageLookupByLibrary.simpleMessage("סימנים חיוניים"),
    "vitals_description": MessageLookupByLibrary.simpleMessage(
      "הזינו מדידות פיזיולוגיות עדכניות",
    ),
    "vitals_recorded_success": MessageLookupByLibrary.simpleMessage(
      "הסימנים החיוניים נרשמו בהצלחה",
    ),
    "vitals_trend_caps": MessageLookupByLibrary.simpleMessage(
      "מגמת סימנים חיוניים",
    ),
    "waiting_for_patient": MessageLookupByLibrary.simpleMessage(
      "ממתין להצטרפות המטופל...",
    ),
    "waiting_for_visit_label": MessageLookupByLibrary.simpleMessage(
      "ממתין לביקור",
    ),
    "waiting_patients_subtitle": MessageLookupByLibrary.simpleMessage(
      "התור של היום",
    ),
    "waiting_patients_title": MessageLookupByLibrary.simpleMessage(
      "מטופלים ממתינים",
    ),
    "waiting_status_label": MessageLookupByLibrary.simpleMessage("ממתין"),
    "walkInCloset": MessageLookupByLibrary.simpleMessage("ארון בגדים מרווח"),
    "walkingJoggingTrails": MessageLookupByLibrary.simpleMessage(
      "מסלולי הליכה/ריצה",
    ),
    "warning": MessageLookupByLibrary.simpleMessage("אזהרה"),
    "waterEfficientFixtures": MessageLookupByLibrary.simpleMessage(
      "גופי חיסכון במים",
    ),
    "waterSupply": MessageLookupByLibrary.simpleMessage("אספקת מים"),
    "weHaveCollectedTheMaintenanceCentersForYou":
        MessageLookupByLibrary.simpleMessage(
          "אספנו עבורכם מרכזי תחזוקה בזמן שאתם במקומכם",
        ),
    "wed_short": MessageLookupByLibrary.simpleMessage("יום רביעי"),
    "weekly_engagement": MessageLookupByLibrary.simpleMessage("מעורבות שבועית"),
    "weekly_goals": MessageLookupByLibrary.simpleMessage("יעדים שבועיים"),
    "weekly_performance": MessageLookupByLibrary.simpleMessage(
      "ביצועים שבועיים",
    ),
    "weight_glucose": MessageLookupByLibrary.simpleMessage("משקל וגלוקוז"),
    "weight_hint": MessageLookupByLibrary.simpleMessage("לדוגמה: 70.5"),
    "weight_kg_label": MessageLookupByLibrary.simpleMessage("משקל (ק\"ג)"),
    "weight_label": MessageLookupByLibrary.simpleMessage("משקל"),
    "welcome": MessageLookupByLibrary.simpleMessage("ברוכים הבאים ל-Hospedale"),
    "welcomeToCarak": MessageLookupByLibrary.simpleMessage(
      "ברוכים הבאים ל-Hospedale",
    ),
    "welcome_back": MessageLookupByLibrary.simpleMessage("ברוכים השבים"),
    "welcome_legal": MessageLookupByLibrary.simpleMessage(
      "ברוכים הבאים לפלטפורמת השירותים הרפואיים שלנו. אנא קרא תנאים והגבלות אלה בעיון. בגישה לשירותים שלנו, אתה מאשר שקראת, הבנת ומסכים להיות מחויב מבחינה משפטית לתנאים המתוארים בהסכם זה.",
    ),
    "wellness_score": MessageLookupByLibrary.simpleMessage("ציון בריאות"),
    "whatsapp": MessageLookupByLibrary.simpleMessage("WhatsApp"),
    "whatsappChat": MessageLookupByLibrary.simpleMessage("צ\'אט WhatsApp"),
    "whatsappMessage": m30,
    "whatsapp_label": MessageLookupByLibrary.simpleMessage("WhatsApp"),
    "wheelchairAccessibility": MessageLookupByLibrary.simpleMessage(
      "נגישות לכיסאות גלגלים",
    ),
    "whereIsTheLocation": MessageLookupByLibrary.simpleMessage(
      "היכן <a>המיקום</a>?",
    ),
    "whyDoYouWantToDeleteThisAd": MessageLookupByLibrary.simpleMessage(
      "מדוע אתה רוצה למחוק את המודעה הזו?",
    ),
    "whyNeedThis": MessageLookupByLibrary.simpleMessage(
      "למה אנחנו צריכים את זה: השם החוקי שלך ופרטי הקשר שלך נדרשים כדי לאמת מרשמים ולהתאים לך אנשי מקצוע מורשים באזור שלך.",
    ),
    "why_need_this": MessageLookupByLibrary.simpleMessage(
      "אנו אוספים מידע זה כדי להבטיח שתקבל את הטיפול הרפואי המדויק והמותאם ביותר האפשרי.",
    ),
    "willBeShipped": MessageLookupByLibrary.simpleMessage("האם זה יישלח?"),
    "withdrawal_amount_caps": MessageLookupByLibrary.simpleMessage(
      "סכום משיכה",
    ),
    "working_days_label": MessageLookupByLibrary.simpleMessage("ימי עבודה"),
    "working_hours_label": MessageLookupByLibrary.simpleMessage("שעות עבודה"),
    "worst_pain_label": MessageLookupByLibrary.simpleMessage("כאב חמור"),
    "would_recommend": MessageLookupByLibrary.simpleMessage(
      "האם אתה ממליץ על הרופא הזה?",
    ),
    "writeInSimpleArabic": MessageLookupByLibrary.simpleMessage(
      "נא לכתוב בערבית פשוטה וברורה",
    ),
    "write_something": MessageLookupByLibrary.simpleMessage(
      "שתף פרטים נוספים על החוויה שלך...",
    ),
    "write_your_allergy_hint": MessageLookupByLibrary.simpleMessage(
      "כתוב את הרגישות שלך...",
    ),
    "years_in_practice": m31,
    "years_of_experience_label": MessageLookupByLibrary.simpleMessage(
      "שנות ניסיון",
    ),
    "years_old": MessageLookupByLibrary.simpleMessage("שנה"),
    "years_old_suffix": MessageLookupByLibrary.simpleMessage("שנה"),
    "yes": MessageLookupByLibrary.simpleMessage("כן"),
    "yes_label": MessageLookupByLibrary.simpleMessage("כן"),
    "youHaveNoNotificationsYet": MessageLookupByLibrary.simpleMessage(
      "עדיין אין לך התראות",
    ),
    "yourCarBrokeDown": MessageLookupByLibrary.simpleMessage(
      "הרכב שלך התקלקל? אל תדאג, Hospedale כאן בשבילך",
    ),
    "yourPropertyHasBeenSuccessfullyAdded":
        MessageLookupByLibrary.simpleMessage("הנכס שלך נוסף בהצלחה"),
    "your_comment": MessageLookupByLibrary.simpleMessage("ההערה שלך"),
    "your_family": MessageLookupByLibrary.simpleMessage("המשפחה שלך"),
    "your_live_location": MessageLookupByLibrary.simpleMessage(
      "המיקום שלך בזמן אמת",
    ),
    "youtube": MessageLookupByLibrary.simpleMessage("יוטיוב"),
    "yrs_capital": MessageLookupByLibrary.simpleMessage("שנה"),
    "yrs_label": MessageLookupByLibrary.simpleMessage("שנה"),
    "yrs_old": MessageLookupByLibrary.simpleMessage("שנה"),
  };
}
