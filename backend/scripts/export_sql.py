#!/usr/bin/env python3
"""Generate SQL INSERT statements from JSON data — pipe output to mysql."""
import json, os, sys

DATA_DIR = os.path.join(os.path.dirname(__file__), "../../data")

def esc(s):
    if s is None: return 'NULL'
    return "'" + str(s).replace("\\", "\\\\").replace("'", "\\'").replace("\0", "") + "'"

lines = []
lines.append("SET NAMES utf8mb4;")
lines.append("SET foreign_key_checks=0;")

# ── SURAHS ──────────────────────────────────────────────────────────────────
lines.append("\nDELETE FROM ayahs;")
lines.append("DELETE FROM surahs;")

with open(os.path.join(DATA_DIR, "quran/surah_metadata.json"), encoding="utf-8") as f:
    surahs = json.load(f)

for s in surahs:
    lines.append(
        f"INSERT INTO surahs (id,name_arabic,name_english,name_translation,revelation_type,ayah_count) VALUES "
        f"({s['number']},{esc(s['name_arabic'])},{esc(s['name_english'])},{esc(s['name_translation'])},"
        f"{esc(s['revelation_type'])},{s['ayah_count']});"
    )

sys.stderr.write(f"[QURAN] {len(surahs)} surahs...\n")

# ── AYAHS ───────────────────────────────────────────────────────────────────
total_ayahs = 0
for num in range(1, 115):
    fp = os.path.join(DATA_DIR, f"quran/surah_{num:03d}.json")
    if not os.path.exists(fp): continue
    with open(fp, encoding="utf-8") as f:
        d = json.load(f)
    batch = []
    for a in d["ayahs"]:
        batch.append(
            f"({num},{a['ayah_number']},{a['ayah_global']},"
            f"{esc(a['arabic'])},{esc(a.get('english',''))},{esc(a.get('transliteration',''))},"
            f"{a.get('juz') or 'NULL'},{a.get('page') or 'NULL'},{a.get('hizb') or 'NULL'},"
            f"{'1' if a.get('sajda') else '0'})"
        )
        total_ayahs += 1
    if batch:
        lines.append(
            "INSERT INTO ayahs (surah_id,ayah_number,ayah_global,arabic,english,transliteration,juz,page,hizb,sajda) VALUES\n"
            + ",\n".join(batch) + ";"
        )

sys.stderr.write(f"[QURAN] {total_ayahs} ayahs\n")

# ── HADITHS ─────────────────────────────────────────────────────────────────
lines.append("\nDELETE FROM hadiths;")
lines.append("DELETE FROM hadith_books;")

hadith_dir = os.path.join(DATA_DIR, "hadith")
total_h = 0
for fname in sorted(os.listdir(hadith_dir)):
    if not fname.endswith(".json") or fname == "hadith_index.json": continue
    with open(os.path.join(hadith_dir, fname), encoding="utf-8") as f:
        d = json.load(f)
    lines.append(
        f"INSERT INTO hadith_books (id,name,short_name,total_hadiths) VALUES "
        f"({esc(d['book_id'])},{esc(d['book_name'])},{esc(d['book_short'])},{d['total']});"
    )
    batch = []
    for h in d["hadiths"]:
        grades = h.get("grades", [])
        grade = grades[0].get("grade","") if grades else ""
        batch.append(
            f"({esc(d['book_id'])},{esc(str(h.get('hadith_number','')))},"
            f"{esc(h.get('chapter',''))},{esc(str(h.get('chapter_number','')))},"
            f"{esc(h.get('arabic',''))},{esc(h.get('english',''))},"
            f"{esc(grade)},{esc(h.get('reference',''))})"
        )
        total_h += 1
    # Insert in batches of 500 to avoid huge packets
    for i in range(0, len(batch), 500):
        lines.append(
            "INSERT INTO hadiths (book_id,hadith_number,chapter,chapter_number,arabic,english,grade,reference) VALUES\n"
            + ",\n".join(batch[i:i+500]) + ";"
        )
    sys.stderr.write(f"[HADITH] {d['book_name']}: {d['total']}\n")

sys.stderr.write(f"[HADITH] Total: {total_h}\n")

# ── DUAS ────────────────────────────────────────────────────────────────────
lines.append("\nDELETE FROM duas;")
fp = os.path.join(DATA_DIR, "duas/duas_library.json")
with open(fp, encoding="utf-8") as f:
    duas = json.load(f)
for d in duas:
    lines.append(
        f"INSERT INTO duas (id,category,category_name,sub_category,arabic,transliteration,english,source,source_ref,occasion,repeat_count) VALUES "
        f"({esc(d['id'])},{esc(d['category'])},{esc(d['category_name'])},{esc(d.get('sub',''))},"
        f"{esc(d['arabic'])},{esc(d['transliteration'])},{esc(d['english'])},"
        f"{esc(d.get('source',''))},{esc(d.get('source_ref',''))},{esc(d.get('occasion',''))},{d.get('repeat',1)});"
    )
sys.stderr.write(f"[DUAS] {len(duas)} duas\n")

lines.append("\nSET foreign_key_checks=1;")

print("\n".join(lines))
sys.stderr.write("Done.\n")
