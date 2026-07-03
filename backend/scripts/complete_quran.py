#!/usr/bin/env python3
"""Complete missing Quran surahs (106-114)."""

import json, urllib.request, urllib.error, time, os, ssl

BASE_URL = "https://api.alquran.cloud/v1"
_CTX = ssl.create_default_context(); _CTX.check_hostname = False; _CTX.verify_mode = ssl.CERT_NONE
DATA_DIR = os.path.join(os.path.dirname(__file__), "../../data/quran")

def fetch_json(url):
    for attempt in range(3):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "AskDeen/1.0"})
            with urllib.request.urlopen(req, timeout=30, context=_CTX) as r:
                return json.loads(r.read().decode())
        except Exception as e:
            print(f"  Retry {attempt+1}: {e}"); time.sleep(2)
    return None

def fetch_surah(num, edition):
    d = fetch_json(f"{BASE_URL}/surah/{num}/{edition}")
    return d["data"] if d and d["status"] == "OK" else None

# Load metadata
with open(os.path.join(DATA_DIR, "surah_metadata.json"), encoding="utf-8") as f:
    meta = {s["number"]: s for s in json.load(f)}

# Find missing surahs
existing = {int(f.split("_")[1].split(".")[0]) for f in os.listdir(DATA_DIR) if f.startswith("surah_") and f[6].isdigit()}
missing = [n for n in range(1, 115) if n not in existing]
print(f"Missing surahs: {missing}")

all_new = []
for num in missing:
    s = meta[num]
    print(f"Fetching {num}/114: {s['name_english']}...")
    ar = fetch_surah(num, "quran-uthmani")
    en = fetch_surah(num, "en.sahih")
    tr = fetch_surah(num, "en.transliteration")
    if not ar:
        print(f"  FAILED surah {num}"); continue

    ayahs = []
    for i, a in enumerate(ar["ayahs"]):
        ayahs.append({
            "ayah_number": a["numberInSurah"],
            "ayah_global": a["number"],
            "arabic": a["text"],
            "english": en["ayahs"][i]["text"] if en else "",
            "transliteration": tr["ayahs"][i]["text"] if tr else "",
            "juz": a["juz"], "page": a["page"],
            "hizb": a["hizbQuarter"], "sajda": a.get("sajda", False)
        })
        all_new.append({**ayahs[-1], "surah_number": num, "surah_name": s["name_english"]})

    surah_data = {
        "surah_number": num, "surah_name_arabic": s["name_arabic"],
        "surah_name_english": s["name_english"], "surah_name_translation": s["name_translation"],
        "revelation_type": s["revelation_type"], "ayah_count": s["ayah_count"], "ayahs": ayahs
    }
    with open(os.path.join(DATA_DIR, f"surah_{num:03d}.json"), "w", encoding="utf-8") as f:
        json.dump(surah_data, f, ensure_ascii=False, indent=2)
    print(f"  Saved {len(ayahs)} ayahs")
    time.sleep(0.5)

# Rebuild quran_complete.json
print("\nRebuilding quran_complete.json...")
all_ayahs = []
for num in range(1, 115):
    fp = os.path.join(DATA_DIR, f"surah_{num:03d}.json")
    if os.path.exists(fp):
        with open(fp, encoding="utf-8") as f:
            d = json.load(f)
        for a in d["ayahs"]:
            all_ayahs.append({**a, "surah_number": num, "surah_name": d["surah_name_english"]})

with open(os.path.join(DATA_DIR, "quran_complete.json"), "w", encoding="utf-8") as f:
    json.dump(all_ayahs, f, ensure_ascii=False, indent=2)
print(f"Done — {len(all_ayahs)} total ayahs across 114 surahs")
