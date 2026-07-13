"""Add niqqud (Hebrew diacritics) and fix key translations in intl_he.arb."""
from __future__ import annotations

import json
import re
from pathlib import Path

import onnxruntime as ort
from dicta_onnx.model import OnnxDiacritizationModel, remove_nikkud
from transformers import PreTrainedTokenizerFast

ROOT = Path(__file__).resolve().parents[1]
HE_PATH = ROOT / "lib/l10n/intl_he.arb"
EN_PATH = ROOT / "lib/l10n/intl_en.arb"
MODEL_DIR = ROOT / "tool/dicta_model"
MODEL_PATH = MODEL_DIR / "dicta-1.0.int8.onnx"
TOKENIZER_PATH = MODEL_DIR / "tokenizer.json"
CACHE_PATH = ROOT / "tool/he_niqqud_cache.json"

ICU_RE = re.compile(r"\{count,\s*plural,[^}]+\}(?:\s*\{[^{}]*\})*")
TOKEN_RE = re.compile(
    r"(\{[^{}]+\}|<a>|</a>|https?://[^\s]+|\*[^*\n]+\*|[A-Za-z][A-Za-z0-9+#./\-]*(?:\s+[A-Za-z0-9+#./\-]*)*)"
)
HEBREW_RUN_RE = re.compile(r"[\u05D0-\u05EA][\u05D0-\u05EA\s'\".,!?;:()\-]*[\u05D0-\u05EA]|[\u05D0-\u05EA]+")

# Plain Hebrew fixes (Dicta adds niqqud). Brand names stay Latin.
PLAIN_FIXES: dict[str, str] = {
    "about_label": "אודות",
    "about_app_description": (
        "אפליקציית Hospedale מחברת אתכם לרשת שירותי בריאות ביתיים מקצועיים "
        "בצורה נוחה ומאובטחת. ניתן להזמין ביקורי רופא, אחות ומגוון שירותים רפואיים, "
        "לעקוב אחר הזמנות ולנהל את המידע הרפואי שלכם במקום אחד."
    ),
    "privacy_policy_description": (
        "ב-Hospedale אנו מכבדים את פרטיותכם ומחויבים להגן על המידע האישי שלכם. "
        "אנו אוספים רק את הנתונים הנדרשים לספק ולשפר את השירות, כגון שם, מספר טלפון "
        "ומיקום. המידע לא יועבר לצדדים שלישיים מחוץ להקשר מתן השירות, והוא נשמר "
        "באמצעות מערכות אבטחה מתקדמות. בשימוש באפליקציה אתם מסכימים למדיניות זו, "
        "ונעדכן אתכם על כל שינוי עתידי."
    ),
    "ErrorHandler_success": "הצלחה",
    "ErrorWidgets_exception": "חריגה",
    "New": "חדש",
    "aboutUs": "אודותינו",
    "complete_payment": "השלמת תשלום",
    "payment_checkout": "תשלום",
    "welcome": "ברוכים הבאים ל-Hospedale",
    "welcomeToCarak": "ברוכים הבאים ל-Hospedale",
    "carak": "Hospedale",
    "welcome_back": "ברוכים השבים",
    "sign_in_desc": "התחברו כדי לגשת ללוח הבקרה הרפואי שלכם.",
    "join_network": "הצטרפו לרשת הבריאות שלנו ונהלו את מסע הבריאות שלכם כבר היום.",
    "register_account": "יצירת חשבון",
    "login_button": "התחברות",
    "please_enter_name": "נא להזין את שמכם",
    "please_enter_phone": "נא להזין את מספר הטלפון",
    "please_enter_password": "נא להזין את הסיסמה",
    "please_enter_email": "נא להזין את כתובת הדוא\"ל",
    "please_enter_valid_email": "נא להזין כתובת דוא\"ל תקינה",
    "please_confirm_password": "נא לאשר את הסיסמה",
    "passwords_dont_match": "הסיסמאות אינן תואמות",
    "dont_have_account": "אין לכם חשבון? ",
    "sign_up": "הרשמה",
    "create_account": "יצירת חשבון",
    "log_in": "התחברות",
    "patient": "מטופל",
    "doctor": "רופא",
    "patients": "מטופלים",
    "male": "זכר",
    "female": "נקבה",
    "gender": "מין",
    "date_of_birth": "תאריך לידה",
    "home_care": "טיפול ביתי",
    "doctor_visit": "ביקור רופא",
    "nurse_visit": "ביקור אחות",
    "book_now": "הזמינו עכשיו",
    "my_bookings": "ההזמנות שלי",
    "cancel_booking": "ביטול הזמנה",
    "pay_now": "שלמו עכשיו",
    "general_practitioner": "רופא משפחה",
    "hipaa_secure": "תואם HIPAA • התחברות מאובטחת",
    "hospedale_platform": "פלטפורמת HOSPEDALE",
    "need_help_contact": "צריכים עזרה? פנו לתמיכת Hospedale",
}


def load_local_dicta() -> OnnxDiacritizationModel:
    model = OnnxDiacritizationModel.__new__(OnnxDiacritizationModel)
    model.tokenizer = PreTrainedTokenizerFast(tokenizer_file=str(TOKENIZER_PATH))
    model.session = ort.InferenceSession(str(MODEL_PATH))
    model.input_names = [i.name for i in model.session.get_inputs()]
    model.output_names = [o.name for o in model.session.get_outputs()]
    return model


def protect(text: str) -> tuple[str, list[str]]:
    tokens: list[str] = []

    def stash(m: re.Match[str]) -> str:
        tokens.append(m.group(0))
        return f"__T{len(tokens) - 1}__"

    text = ICU_RE.sub(stash, text)
    text = TOKEN_RE.sub(stash, text)
    return text, tokens


def restore(text: str, tokens: list[str]) -> str:
    for i, tok in enumerate(tokens):
        text = text.replace(f"__T{i}__", tok)
    return text


def strip_niqqud_text(text: str) -> str:
    return remove_nikkud(text)


def collect_hebrew_segments(text: str) -> list[tuple[int, str]]:
    """Return (index in segments list placeholder) Hebrew spans from protected text."""
    segments: list[tuple[int, str]] = []
    for m in HEBREW_RUN_RE.finditer(text):
        seg = m.group(0).strip()
        if seg and any("\u05d0" <= c <= "\u05ea" for c in seg):
            segments.append((m.start(), seg))
    return segments


def extract_plain_hebrew_chunks(text: str) -> list[str]:
    protected, _ = protect(text)
    found: list[str] = []
    seen: set[str] = set()
    for m in HEBREW_RUN_RE.finditer(protected):
        s = strip_niqqud_text(m.group(0).strip())
        if s and any("\u05d0" <= c <= "\u05ea" for c in s) and s not in seen:
            seen.add(s)
            found.append(s)
    return found


def vocalize_all_chunks(model: OnnxDiacritizationModel, chunks: list[str], cache: dict[str, str]) -> None:
    pending = [c[:2040] for c in chunks if c not in cache]
    total = len(pending)
    for i, src in enumerate(pending, 1):
        cache[src] = model.predict([src], padding=False)[0]
        if i % 100 == 0 or i == total:
            print(f"    {i}/{total}", flush=True)


def apply_niqqud(text: str, cache: dict[str, str]) -> str:
    protected, tokens = protect(text)

    def replace_hebrew(m: re.Match[str]) -> str:
        s = strip_niqqud_text(m.group(0).strip())
        return cache.get(s, m.group(0))

    vocalized = HEBREW_RUN_RE.sub(replace_hebrew, protected)
    return restore(vocalized, tokens)


def write_arb(data: dict[str, str]) -> None:
    ordered: dict[str, str] = {}
    if "saved_locations" in data:
        ordered["saved_locations"] = data.pop("saved_locations")
    ordered["@@locale"] = "he"
    for k in sorted(data.keys()):
        ordered[k] = data[k]
    HE_PATH.write_text(
        json.dumps(ordered, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )


def main() -> None:
    raw = json.loads(HE_PATH.read_text(encoding="utf-8"))
    he = {k: v for k, v in raw.items() if not k.startswith("@") and k != "@@locale"}

    for k, v in PLAIN_FIXES.items():
        he[k] = v

    cache: dict[str, str] = {}
    if CACHE_PATH.exists():
        cache = json.loads(CACHE_PATH.read_text(encoding="utf-8"))

    print("Collecting Hebrew segments...")
    all_chunks: list[str] = []
    seen_chunks: set[str] = set()
    for v in he.values():
        for c in extract_plain_hebrew_chunks(v):
            if c not in seen_chunks:
                seen_chunks.add(c)
                all_chunks.append(c)
    print(f"  {len(all_chunks)} unique segments")

    print("Loading Dicta model...")
    model = load_local_dicta()
    print("Adding niqqud...")
    vocalize_all_chunks(model, all_chunks, cache)
    CACHE_PATH.write_text(json.dumps(cache, ensure_ascii=False), encoding="utf-8")

    for k in he:
        he[k] = apply_niqqud(he[k], cache)

    write_arb(he)
    total = len(he)
    print(f"Updated {HE_PATH} ({total} keys with niqqud)")


if __name__ == "__main__":
    main()
