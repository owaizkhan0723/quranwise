#!/usr/bin/env python3
"""
Fetch all hadith collections via fawazahmed0/hadith-api (jsdelivr CDN).
Books: Bukhari, Muslim, Abu Dawud, Tirmidhi, Nasa'i, Ibn Majah,
       Muwatta Malik, Riyadh as-Salihin, Mishkat al-Masabih
"""

import json, urllib.request, time, os, ssl
_CTX = ssl.create_default_context(); _CTX.check_hostname = False; _CTX.verify_mode = ssl.CERT_NONE

CDN = "https://cdn.jsdelivr.net/gh/fawazahmed0/hadith-api@1/editions"
DATA_DIR = os.path.join(os.path.dirname(__file__), "../../data/hadith")
os.makedirs(DATA_DIR, exist_ok=True)

BOOKS = [
    {"id": "bukhari",         "ar": "ara-bukhari",         "en": "eng-bukhari",         "name": "Sahih Al-Bukhari",       "short": "Bukhari"},
    {"id": "muslim",          "ar": "ara-muslim",          "en": "eng-muslim",           "name": "Sahih Muslim",           "short": "Muslim"},
    {"id": "abudawud",        "ar": "ara-abudawud",        "en": "eng-abudawud",         "name": "Sunan Abu Dawud",        "short": "Abu Dawud"},
    {"id": "tirmidhi",        "ar": "ara-tirmidhi",        "en": "eng-tirmidhi",         "name": "Jami at-Tirmidhi",       "short": "Tirmidhi"},
    {"id": "nasai",           "ar": "ara-nasai",           "en": "eng-nasai",            "name": "Sunan an-Nasa'i",        "short": "Nasa'i"},
    {"id": "ibnmajah",        "ar": "ara-ibnmajah",        "en": "eng-ibnmajah",         "name": "Sunan Ibn Majah",        "short": "Ibn Majah"},
    {"id": "malik",           "ar": "ara-malik",           "en": "eng-malik",            "name": "Muwatta Imam Malik",     "short": "Malik"},
    {"id": "riyadussalihin",  "ar": "ara-riyadussalihin",  "en": "eng-riyadussalihin",   "name": "Riyadh as-Salihin",      "short": "Riyadh"},
    {"id": "mishkat",         "ar": "ara-mishkat",         "en": "eng-mishkat",          "name": "Mishkat al-Masabih",     "short": "Mishkat"},
]

def fetch_json(url):
    for attempt in range(3):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "AskDeen/1.0"})
            with urllib.request.urlopen(req, timeout=60, context=_CTX) as r:
                return json.loads(r.read().decode())
        except Exception as e:
            print(f"  Retry {attempt+1}: {e}"); time.sleep(3)
    return None

def fetch_book(edition_id):
    url = f"{CDN}/{edition_id}.json"
    print(f"  Fetching {url} ...")
    return fetch_json(url)

for book in BOOKS:
    out_file = os.path.join(DATA_DIR, f"{book['id']}.json")
    if os.path.exists(out_file):
        print(f"[SKIP] {book['name']} already exists")
        continue

    print(f"\n[{book['name']}]")
    ar_data = fetch_book(book["ar"])
    time.sleep(1)
    en_data = fetch_book(book["en"])
    time.sleep(1)

    if not en_data:
        print(f"  FAILED — skipping {book['name']}")
        continue

    # Normalise structure — API returns {"hadiths": [{...}]} or {"chapters": [{hadiths:[]}]}
    hadiths_en = en_data.get("hadiths", [])
    hadiths_ar = ar_data.get("hadiths", []) if ar_data else []

    # Build Arabic lookup by hadith number
    ar_map = {}
    for h in hadiths_ar:
        ar_map[h.get("hadithnumber")] = h.get("text", "")

    structured = []
    for h in hadiths_en:
        num = h.get("hadithnumber")
        structured.append({
            "book": book["id"],
            "book_name": book["name"],
            "book_short": book["short"],
            "hadith_number": num,
            "chapter": h.get("chapter", ""),
            "chapter_number": h.get("chapternumber", ""),
            "arabic": ar_map.get(num, ""),
            "english": h.get("text", ""),
            "grades": h.get("grades", []),
            "reference": f"{book['short']} {num}"
        })

    output = {
        "book_id": book["id"],
        "book_name": book["name"],
        "book_short": book["short"],
        "total": len(structured),
        "hadiths": structured
    }

    with open(out_file, "w", encoding="utf-8") as f:
        json.dump(output, f, ensure_ascii=False, indent=2)
    print(f"  Saved {len(structured)} hadiths → {book['id']}.json")

# Build index file
print("\nBuilding hadith_index.json...")
index = []
for book in BOOKS:
    fp = os.path.join(DATA_DIR, f"{book['id']}.json")
    if os.path.exists(fp):
        with open(fp, encoding="utf-8") as f:
            d = json.load(f)
        index.append({"book_id": book["id"], "book_name": book["name"], "book_short": book["short"], "total": d["total"]})

with open(os.path.join(DATA_DIR, "hadith_index.json"), "w", encoding="utf-8") as f:
    json.dump(index, f, ensure_ascii=False, indent=2)
print("Done:", json.dumps(index, indent=2))
