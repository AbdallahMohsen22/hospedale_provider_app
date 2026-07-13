import json
from pathlib import Path

def load_arb(path):
    with open(path, encoding="utf-8") as f:
        return json.load(f)

en = load_arb("lib/l10n/intl_en.arb")
ar = load_arb("lib/l10n/intl_ar.arb")
he = load_arb("lib/l10n/intl_he.arb")

def msg_keys(d):
    return [k for k in d if not k.startswith("@") and k != "@@locale"]

en_keys = set(msg_keys(en))
ar_keys = set(msg_keys(ar))
he_keys = set(msg_keys(he))
print("en", len(en_keys), "ar", len(ar_keys), "he", len(he_keys))
print("missing in ar", sorted(en_keys - ar_keys)[:20], "count", len(en_keys - ar_keys))
print("missing in he", len(en_keys - he_keys))
