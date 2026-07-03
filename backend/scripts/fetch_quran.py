#!/usr/bin/env python3
"""
Fetch complete Quran data from Al-Quran Cloud API.
Pulls Arabic text + English translation + transliteration for all 114 Surahs.
"""

import json
import urllib.request
import urllib.error
import time
import os
import ssl

_CTX = ssl.create_default_context()
_CTX.check_hostname = False
_CTX.verify_mode = ssl.CERT_NONE

BASE_URL = "https://api.alquran.cloud/v1"
DATA_DIR = os.path.join(os.path.dirname(__file__), "../../data/quran")


def fetch_json(url):
    """Fetch JSON from URL with retry."""
    for attempt in range(3):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "AskDeen/1.0"})
            with urllib.request.urlopen(req, timeout=30, context=_CTX) as resp:
                return json.loads(resp.read().decode())
        except Exception as e:
            print(f"  Retry {attempt+1}/3: {e}")
            time.sleep(2)
    return None


def fetch_surah_list():
    """Fetch metadata for all 114 Surahs."""
    print("Fetching Surah list...")
    data = fetch_json(f"{BASE_URL}/surah")
    if data and data["status"] == "OK":
        return data["data"]
    return []


def fetch_surah_edition(surah_num, edition):
    """Fetch a single Surah in a specific edition."""
    data = fetch_json(f"{BASE_URL}/surah/{surah_num}/{edition}")
    if data and data["status"] == "OK":
        return data["data"]
    return None


def fetch_juz_mapping():
    """Fetch Juz/Para mapping."""
    print("Fetching Juz mapping...")
    juz_map = {}
    for juz_num in range(1, 31):
        data = fetch_json(f"{BASE_URL}/juz/{juz_num}/quran-uthmani")
        if data and data["status"] == "OK":
            ayahs = data["data"]["ayahs"]
            surah_set = set()
            for a in ayahs:
                surah_set.add(a["surah"]["number"])
            juz_map[juz_num] = {
                "juz": juz_num,
                "surahs": sorted(list(surah_set)),
                "start": {
                    "surah": ayahs[0]["surah"]["number"],
                    "surah_name": ayahs[0]["surah"]["englishName"],
                    "ayah": ayahs[0]["numberInSurah"]
                },
                "end": {
                    "surah": ayahs[-1]["surah"]["number"],
                    "surah_name": ayahs[-1]["surah"]["englishName"],
                    "ayah": ayahs[-1]["numberInSurah"]
                }
            }
            print(f"  Juz {juz_num}: Surahs {juz_map[juz_num]['surahs']}")
        time.sleep(0.3)
    return juz_map


def main():
    os.makedirs(DATA_DIR, exist_ok=True)

    # 1. Fetch Surah metadata
    surahs_meta = fetch_surah_list()
    if not surahs_meta:
        print("ERROR: Could not fetch Surah list")
        return

    surah_metadata = []
    for s in surahs_meta:
        surah_metadata.append({
            "number": s["number"],
            "name_arabic": s["name"],
            "name_english": s["englishName"],
            "name_translation": s["englishNameTranslation"],
            "revelation_type": s["revelationType"],  # Meccan or Medinan
            "ayah_count": s["numberOfAyahs"]
        })

    with open(os.path.join(DATA_DIR, "surah_metadata.json"), "w", encoding="utf-8") as f:
        json.dump(surah_metadata, f, ensure_ascii=False, indent=2)
    print(f"Saved metadata for {len(surah_metadata)} Surahs")

    # 2. Fetch each Surah — Arabic + English + Transliteration
    editions = {
        "arabic": "quran-uthmani",
        "english": "en.sahih",
        "transliteration": "en.transliteration"
    }

    all_ayahs = []
    for surah in surah_metadata:
        num = surah["number"]
        print(f"Fetching Surah {num}/114: {surah['name_english']}...")

        surah_data = {
            "surah_number": num,
            "surah_name_arabic": surah["name_arabic"],
            "surah_name_english": surah["name_english"],
            "surah_name_translation": surah["name_translation"],
            "revelation_type": surah["revelation_type"],
            "ayah_count": surah["ayah_count"],
            "ayahs": []
        }

        arabic_data = fetch_surah_edition(num, editions["arabic"])
        english_data = fetch_surah_edition(num, editions["english"])
        translit_data = fetch_surah_edition(num, editions["transliteration"])

        if arabic_data and english_data:
            for i, ayah in enumerate(arabic_data["ayahs"]):
                ayah_obj = {
                    "ayah_number": ayah["numberInSurah"],
                    "ayah_global": ayah["number"],
                    "arabic": ayah["text"],
                    "english": english_data["ayahs"][i]["text"] if english_data else "",
                    "transliteration": translit_data["ayahs"][i]["text"] if translit_data else "",
                    "juz": ayah["juz"],
                    "page": ayah["page"],
                    "hizb": ayah["hizbQuarter"],
                    "sajda": ayah.get("sajda", False)
                }
                surah_data["ayahs"].append(ayah_obj)
                all_ayahs.append({
                    **ayah_obj,
                    "surah_number": num,
                    "surah_name": surah["name_english"]
                })

        # Save individual Surah file
        surah_file = os.path.join(DATA_DIR, f"surah_{num:03d}.json")
        with open(surah_file, "w", encoding="utf-8") as f:
            json.dump(surah_data, f, ensure_ascii=False, indent=2)

        time.sleep(0.5)  # Rate limiting

    # 3. Save complete Quran as single file
    with open(os.path.join(DATA_DIR, "quran_complete.json"), "w", encoding="utf-8") as f:
        json.dump(all_ayahs, f, ensure_ascii=False, indent=2)
    print(f"\nComplete! {len(all_ayahs)} Ayahs saved across 114 Surahs")

    # 4. Fetch Juz mapping
    juz_map = fetch_juz_mapping()
    with open(os.path.join(DATA_DIR, "juz_mapping.json"), "w", encoding="utf-8") as f:
        json.dump(juz_map, f, ensure_ascii=False, indent=2)
    print(f"Saved Juz mapping for 30 Juz")

    # 5. Build Sajdah Ayahs list
    sajdah_ayahs = [a for a in all_ayahs if a.get("sajda")]
    with open(os.path.join(DATA_DIR, "sajdah_ayahs.json"), "w", encoding="utf-8") as f:
        json.dump(sajdah_ayahs, f, ensure_ascii=False, indent=2)
    print(f"Saved {len(sajdah_ayahs)} Sajdah Ayahs")


if __name__ == "__main__":
    main()
