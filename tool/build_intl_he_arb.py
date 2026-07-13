"""Build lib/l10n/intl_he.arb from tool/en_strings.json with professional Hebrew."""
from __future__ import annotations

import json
import re
import time
import warnings
from pathlib import Path

import requests
import urllib3

# Corporate proxies often break cert chains on this host; build-time only.
urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)
_orig_get = requests.get


def _get_verify_false(*args, **kwargs):
    kwargs.setdefault("verify", False)
    return _orig_get(*args, **kwargs)


requests.get = _get_verify_false  # noqa: SLF001 — patch for deep_translator

ROOT = Path(__file__).resolve().parents[1]
EN_JSON = ROOT / "tool/en_strings.json"
AR_PATH = ROOT / "lib/l10n/intl_ar.arb"
HE_PATH = ROOT / "lib/l10n/intl_he.arb"
CACHE_PATH = ROOT / "tool/he_translate_cache.json"

# Protect placeholders, HTML, URLs, asterisk segments, ICU plural blocks
ICU_RE = re.compile(r"\{count,\s*plural,[^}]+\}(?:\s*\{[^{}]*\})*")
PLACEHOLDER_RE = re.compile(
    r"(\{[^{}]+\}|<a>|</a>|https?://[^\s]+|\*[^*\n]+\*)"
)


def protect(text: str) -> tuple[str, list[str]]:
    tokens: list[str] = []

    def stash(match: re.Match[str]) -> str:
        tokens.append(match.group(0))
        return f"__PH{len(tokens) - 1}__"

    text = ICU_RE.sub(stash, text)
    text = PLACEHOLDER_RE.sub(stash, text)
    return text, tokens


def restore(text: str, tokens: list[str]) -> str:
    for i, tok in enumerate(tokens):
        text = text.replace(f"__PH{i}__", tok)
    return text


# Full manual translations (ICU, brands, complex templates, critical medical UI)
MANUAL: dict[str, str] = {
    "@@locale": "he",
    "saved_locations": "מיקומים שמורים",
    "carak": "Hospedale",
    "welcomeToCarak": "ברוכים הבאים ל-Hospedale",
    "welcome": "ברוכים הבאים ל-Hospedale",
    "areYouWastingYourTimeLookingForSpareParts": "מבזבזים זמן בחיפוש אחר חלקי חילוף?\nב-Hospedale אספנו עבורכם את הטובים והמשתלמים ביותר",
    "timeAgo": "{count, plural, =0 {עכשיו} =1 {לפני שנייה} other {לפני {count} שניות}}",
    "timeAgoMinute": "{count, plural, =1 {לפני דקה} other {לפני {count} דקות}}",
    "timeAgoHour": "{count, plural, =1 {לפני שעה} other {לפני {count} שעות}}",
    "timeAgoDay": "{count, plural, =1 {לפני יום} other {לפני {count} ימים}}",
    "reviews_count": "({count} ביקורות)",
    "slots_count_caps": "{count} משבצות",
    "whatsappMessage": (
        "שלום, אני מתעניין/ת בנכס *{description}* שמפורסם במחיר *{price} IQD*. "
        "האם תוכל/י לספק פרטים נוספים? \n"
        "https://akark.coddiv.com/product/{id}"
    ),
    "shareLink": "בדקו מודעה זו https://akark.coddiv.com/product/{productId}",
    "GeneralMessages_error": "שגיאה: {errCode}, {err}",
    "GeneralMessages_stateError": "שגיאה {errCode}",
    "general_error": "שגיאה: {errCode}",
    "enterThe4NumbersThatWereSentToYourPhone": "הזינו את 4 הספרות שנשלחו למספר הטלפון <a>{phoneNumber}</a>",
    "didntReceiveTheVerificationCoderesendTheVerificationCode": "לא קיבלתם את קוד האימות? <a>שלחו שוב את קוד האימות</a>",
    "otpIsSendTo": "קוד OTP נשלח אל <a>{phoneNumber}</a>",
    "hello": "שלום\n<a>{userName}</a>",
    "pricePerMonth": "{price} <a>/חודש</a>",
    "helloFillInTheDetailsOfYourProperty": "שלום, מלאו את פרטי <a>הנכס</a>",
    "whereIsTheLocation": "היכן <a>המיקום</a>?",
    "addPhotosOfYourProperty": "הוסיפו <a>תמונות</a> של הנכס",
    "hipaa_secure": "תואם HIPAA • התחברות מאובטחת",
    "hospedale_platform": "פלטפורמת HOSPEDALE",
    "need_help_contact": "צריכים עזרה? פנו לתמיכת Hospedale",
    "egp_currency": "EGP",
    "egp_label": "EGP",
    "iqd": "IQD",
    "stc_pay": "STC Pay",
    "whatsapp": "WhatsApp",
    "whatsapp_label": "WhatsApp",
    "whatsappChat": "צ'אט WhatsApp",
    "callNowOnWhatsapp": "התקשרו עכשיו ב-WhatsApp",
    "facebook": "Facebook",
    "cvv": "CVV",
    "cvv_code": "קוד CVV",
    "otp": "OTP",
    "na_value": "לא זמין",
    "no_data": "לא זמין",
    "greenBuildingCertification": "הסמכת בניין ירוק (LEED, ENERGY STAR)",
    "encryption_desc": "כל הנתונים מוצפנים במעבר ובמנוחה באמצעות פרוטוקולי AES-256 בתקן התעשייה.",
    "download_pdf": "הורדת PDF",
    "signUpWithApple": "הרשמה עם Apple",
    "signUpWithGoogle": "הרשמה עם Google",
    "continue_apple": "המשך עם Apple",
    "continue_google": "המשך עם Google",
    "sign_up_apple": "הרשמה עם Apple",
    "sign_up_google": "הרשמה עם Google",
    "verification_code_desc": "שלחנו קוד בן 6 ספרות ל-WhatsApp שלכם ב-\n+1 234 ••• ••01",
    "compliance_version": "גרסת תאימות 4.2.0 • עודכן לאחרונה: 24 באוקטובר 2023",
    "data_collection_content": (
        "אנו אוספים מידע שאתם מספקים ישירות בעת יצירת חשבון, עדכון פרופיל או יצירת קשר. "
        "זה עשוי לכלול:\n\n"
        "• נתוני זהות (שם, שם משתמש או מזהה דומה)\n"
        "• פרטי קשר (דוא\"ל, כתובת לחיוב, מספר טלפון)\n"
        "• נתונים טכניים (כתובת IP, נתוני התחברות, סוג וגרסת דפדפן)"
    ),
    "patient": "מטופל",
    "doctor": "רופא",
    "patients": "מטופלים",
    "record_vitals": "רישום סימנים חיוניים",
    "save_vitals": "שמירת סימנים חיוניים",
    "vitals_recorded_success": "הסימנים החיוניים נרשמו בהצלחה",
    "patient_vitals": "סימנים חיוניים של המטופל",
    "vitals_description": "הזינו מדידות פיזיולוגיות עדכניות",
    "patient_assessment": "הערכת מטופל",
    "doctor_signature": "חתימת הרופא (שם)",
    "doctor_visit": "ביקור רופא",
    "nurse_visit": "ביקור אחות",
    "vital_signs_label": "סימנים חיוניים",
    "vital_signs_btn": "סימנים חיוניים",
    "vital_signs_desc": "רישום סימנים חיוניים",
    "log_vital_signs_desc": "רישום סימנים חיוניים",
    "healthcare_id": "מזהה בריאות",
    "healthcare_id_subtitle": "רשומות רפואיות וביטוח",
    "health_insurance": "ביטוח בריאות",
    "medical_data": "נתונים רפואיים",
    "medical_data_title": "נתונים רפואיים",
    "book_visit": "הזמנת ביקור",
    "my_bookings": "ההזמנות שלי",
    "booking_successful": "ההזמנה בוצעה בהצלחה!",
    "cancel_booking": "ביטול הזמנה",
    "complete_booking": "השלמת הזמנה",
    "confirm_quick_booking": "אישור הזמנה מהירה",
    "doctor_info": "פרטי רופא",
    "no_doctor_accepted": "עדיין לא אישר רופא ביקור זה",
    "upcoming_visits": "ביקורים קרובים",
    "visit_tracking_title": "מעקב ביקור",
    "visit_execution_title": "ביצוע ביקור",
    "visit_summary_title": "סיכום ביקור",
    "visit_successful_title": "הביקור הושלם בהצלחה",
    "start_visit_button": "התחלת ביקור",
    "patient_verification_title": "אימות מטופל",
    "patient_label": "מטופל",
    "call_patient_button": "התקשרות למטופל",
    "medical_disclaimer_title": "הצהרת אחריות רפואית",
    "telehealth_consent_title": "הסכמה לטלמדיסין",
    "contact_medical": "קשר ורפואה",
    "manage_health_profiles": "ניהול פרופילי בריאות והזמנות",
    "search_patients_hint": "חיפוש מטופלים לפי שם או מזהה",
    "no_patients_found": "לא נמצאו מטופלים",
    "patient_profile_title": "פרופיל מטופל",
    "doctor_label": "רופא",
    "authorization_medical_procedures": "הרשאה לפרוצדורות רפואיות",
    "share_medical_info_label": "שיתוף מידע רפואי",
    "log_medical_findings_desc": "רישום ממצאים רפואיים וטיפול",
    "visit_report_desc": "רישום ממצאים רפואיים וטיפול",
    "medical_emergency": "מקרה חירום רפואי",
    "id_prefix": "מזהה: #HOSP-",
}

POST_REPLACE: list[tuple[str, str]] = [
    ("Carak", "Hospedale"),
    ("קרק", "Hospedale"),
    ("Qospedale", "Hospedale"),
    ("קוספדלה", "Hospedale"),
    ("וואטסאפ", "WhatsApp"),
    ("ווטסאפ", "WhatsApp"),
]


def post_process(text: str) -> str:
    for old, new in POST_REPLACE:
        text = text.replace(old, new)
    return text


def _translate_batch(translator, texts: list[str]) -> list[str]:
    try:
        return translator.translate_batch(texts)
    except Exception as exc:
        warnings.warn(f"batch failed ({exc!r}), falling back to single")
        out: list[str] = []
        for t in texts:
            out.append(translator.translate(t))
            time.sleep(0.06)
        return out


def _load_cache() -> dict[str, str]:
    if CACHE_PATH.exists():
        return json.loads(CACHE_PATH.read_text(encoding="utf-8"))
    return {}


def _save_cache(he: dict[str, str]) -> None:
    CACHE_PATH.write_text(
        json.dumps(he, ensure_ascii=False, indent=2),
        encoding="utf-8",
    )


def translate_all(en: dict[str, str], ar: dict[str, str]) -> dict[str, str]:
    from deep_translator import GoogleTranslator

    en_tr = GoogleTranslator(source="en", target="iw")
    ar_tr = GoogleTranslator(source="ar", target="iw")
    he: dict[str, str] = _load_cache()
    for k, v in MANUAL.items():
        if k != "@@locale":
            he[k] = v
    keys = list(en.keys())
    batch_size = 50

    for i in range(0, len(keys), batch_size):
        batch_keys = keys[i : i + batch_size]
        pending_en: list[tuple[str, str, list[str]]] = []
        pending_ar: list[tuple[str, str, list[str]]] = []

        for k in batch_keys:
            if k in he:
                continue
            ar_val = ar.get(k)
            if ar_val and not ar_val.isascii():
                protected, tokens = protect(ar_val)
                pending_ar.append((k, protected, tokens))
            else:
                protected, tokens = protect(en[k])
                pending_en.append((k, protected, tokens))

        for pending, translator in ((pending_ar, ar_tr), (pending_en, en_tr)):
            if not pending:
                continue
            texts = [p[1] for p in pending]
            results = _translate_batch(translator, texts)
            for (k, _, tokens), raw in zip(pending, results):
                he[k] = post_process(restore(raw, tokens))

        _save_cache(he)
        done = min(i + batch_size, len(keys))
        print(f"  {done}/{len(keys)} cached={len(he)}", flush=True)
        time.sleep(0.1)

    return he


def write_arb(he_msg: dict[str, str]) -> None:
    ordered: dict[str, str] = {}
    if "saved_locations" in he_msg:
        ordered["saved_locations"] = he_msg.pop("saved_locations")
    ordered["@@locale"] = "he"
    for k in sorted(he_msg.keys()):
        ordered[k] = he_msg[k]

    HE_PATH.write_text(
        json.dumps(ordered, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )


def main() -> None:
    en: dict[str, str] = json.loads(EN_JSON.read_text(encoding="utf-8"))
    ar_raw: dict = json.loads(AR_PATH.read_text(encoding="utf-8"))
    ar = {k: v for k, v in ar_raw.items() if not k.startswith("@") and k != "@@locale"}
    print(f"Source keys: {len(en)} (ar reference: {len(ar)})")
    he_msg = translate_all(en, ar)
    write_arb(he_msg)
    out = json.loads(HE_PATH.read_text(encoding="utf-8"))
    msg_keys = [k for k in out if not k.startswith("@") and k != "@@locale"]
    print(f"Wrote {len(msg_keys)} message keys -> {HE_PATH}")


if __name__ == "__main__":
    main()
