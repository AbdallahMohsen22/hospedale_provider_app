"""Generate lib/l10n/intl_he.arb from intl_en.arb with Hebrew translations."""
import json
import re
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
EN_PATH = ROOT / "lib/l10n/intl_en.arb"
HE_PATH = ROOT / "lib/l10n/intl_he.arb"

# Protect tokens during translation
PLACEHOLDER_RE = re.compile(
    r"(\{[^{}]+\}|<a>|</a>|https?://[^\s]+|\*[^*]+\*)"
)


def protect(text: str) -> tuple[str, list[str]]:
    tokens: list[str] = []

    def repl(m: re.Match) -> str:
        tokens.append(m.group(0))
        return f"__PH{len(tokens) - 1}__"

    return PLACEHOLDER_RE.sub(repl, text), tokens


def restore(text: str, tokens: list[str]) -> str:
    for i, tok in enumerate(tokens):
        text = text.replace(f"__PH{i}__", tok)
    return text


# Manual overrides for brand names, acronyms, and ICU fragments
OVERRIDES: dict[str, str] = {
    "carak": "Hospedale",
    "welcomeToCarak": "ברוכים הבאים ל-Hospedale",
    "welcome": "ברוכים הבאים ל-Hospedale",
    "hipaa_secure": "תואם HIPAA • התחברות מאובטחת",
    "hospedale_platform": "פלטפורמת HOSPEDALE",
    "need_help_contact": "צריכים עזרה? פנו לתמיכת Hospedale",
    "egp_currency": "EGP",
    "egp_label": "EGP",
    "iqd": "IQD",
    "stc_pay": "STC Pay",
    "whatsapp": "WhatsApp",
    "facebook": "Facebook",
    "twitter": "Twitter",
    "youtube": "YouTube",
    "instagram": "Instagram",
    "snapchat": "Snapchat",
    "tiktok": "TikTok",
    "pinterest": "Pinterest",
    "cvv": "CVV",
    "cvv_code": "קוד CVV",
    "otp": "OTP",
    "na_value": "לא זמין",
    "no_data": "לא זמין",
}


def translate_batch(texts: list[str], translator) -> list[str]:
    out = []
    for t in texts:
        if t in OVERRIDES:
            out.append(OVERRIDES[t])
            continue
        protected, tokens = protect(t)
        try:
            he = translator.translate(protected)
            he = restore(he, tokens)
        except Exception as e:
            print(f"  translate error: {e!r} for {t[:60]!r}")
            he = t
        out.append(he)
        time.sleep(0.05)
    return out


def main():
    from deep_translator import GoogleTranslator

    en = json.loads(EN_PATH.read_text(encoding="utf-8"))
    translator = GoogleTranslator(source="en", target="iw")  # Hebrew (Google code)

    he: dict = {"@@locale": "he"}
    keys = [k for k in en if not k.startswith("@") and k != "@@locale"]
    print(f"Translating {len(keys)} keys...")

    batch_size = 40
    for i in range(0, len(keys), batch_size):
        batch_keys = keys[i : i + batch_size]
        batch_vals = [en[k] for k in batch_keys]
        # key-level overrides
        translated = []
        for k, v in zip(batch_keys, batch_vals):
            if k in OVERRIDES:
                translated.append(OVERRIDES[k])
            else:
                translated.append(None)
        to_translate = [
            (k, v)
            for k, v, t in zip(batch_keys, batch_vals, translated)
            if t is None
        ]
        if to_translate:
            texts = [v for _, v in to_translate]
            protected_batch = []
            token_maps = []
            for t in texts:
                p, tok = protect(t)
                protected_batch.append(p)
                token_maps.append(tok)
            try:
                results = translator.translate_batch(protected_batch)
            except Exception:
                results = []
                for p in protected_batch:
                    results.append(translator.translate(p))
                    time.sleep(0.1)
            idx = 0
            result_map = {}
            for k, v in to_translate:
                r = restore(results[idx], token_maps[idx])
                result_map[k] = r
                idx += 1
        else:
            result_map = {}

        for k, v, preset in zip(batch_keys, batch_vals, translated):
            he[k] = preset if preset is not None else result_map.get(k, v)

        print(f"  {min(i + batch_size, len(keys))}/{len(keys)}")
        time.sleep(0.3)

    HE_PATH.write_text(
        json.dumps(he, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    print(f"Wrote {HE_PATH}")


if __name__ == "__main__":
    main()
