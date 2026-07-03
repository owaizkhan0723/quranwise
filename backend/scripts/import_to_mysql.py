#!/usr/bin/env python3
"""
Import all JSON data into MySQL.
Usage: python3 import_to_mysql.py --host localhost --user root --password secret --db quranwise
"""

import json, os, sys, argparse
import mysql.connector

DATA_DIR = os.path.join(os.path.dirname(__file__), "../../data")

def connect(args):
    return mysql.connector.connect(
        host=args.host, port=args.port,
        user=args.user, password=args.password,
        database=args.db, charset="utf8mb4"
    )

def import_quran(cur):
    print("\n[QURAN] Importing surahs and ayahs...")
    meta_file = os.path.join(DATA_DIR, "quran/surah_metadata.json")
    with open(meta_file, encoding="utf-8") as f:
        surahs = json.load(f)

    cur.execute("DELETE FROM ayahs"); cur.execute("DELETE FROM surahs")

    for s in surahs:
        cur.execute("""INSERT INTO surahs (id,name_arabic,name_english,name_translation,revelation_type,ayah_count)
                       VALUES (%s,%s,%s,%s,%s,%s)""",
                    (s["number"], s["name_arabic"], s["name_english"],
                     s["name_translation"], s["revelation_type"], s["ayah_count"]))

    total_ayahs = 0
    for num in range(1, 115):
        fp = os.path.join(DATA_DIR, f"quran/surah_{num:03d}.json")
        if not os.path.exists(fp): continue
        with open(fp, encoding="utf-8") as f:
            d = json.load(f)
        for a in d["ayahs"]:
            cur.execute("""INSERT INTO ayahs
                           (surah_id,ayah_number,ayah_global,arabic,english,transliteration,juz,page,hizb,sajda)
                           VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)""",
                        (num, a["ayah_number"], a["ayah_global"],
                         a["arabic"], a.get("english",""), a.get("transliteration",""),
                         a.get("juz"), a.get("page"), a.get("hizb"), bool(a.get("sajda"))))
            total_ayahs += 1
    print(f"  Imported {len(surahs)} surahs, {total_ayahs} ayahs")

def import_hadith(cur):
    print("\n[HADITH] Importing hadith collections...")
    cur.execute("DELETE FROM hadiths"); cur.execute("DELETE FROM hadith_books")
    hadith_dir = os.path.join(DATA_DIR, "hadith")
    total = 0
    for fname in os.listdir(hadith_dir):
        if not fname.endswith(".json") or fname == "hadith_index.json": continue
        with open(os.path.join(hadith_dir, fname), encoding="utf-8") as f:
            d = json.load(f)
        cur.execute("INSERT INTO hadith_books (id,name,short_name,total_hadiths) VALUES (%s,%s,%s,%s)",
                    (d["book_id"], d["book_name"], d["book_short"], d["total"]))
        for h in d["hadiths"]:
            grades = h.get("grades", [])
            grade_str = grades[0].get("grade","") if grades else ""
            cur.execute("""INSERT INTO hadiths
                           (book_id,hadith_number,chapter,chapter_number,arabic,english,grade,reference)
                           VALUES (%s,%s,%s,%s,%s,%s,%s,%s)""",
                        (d["book_id"], str(h.get("hadith_number","")),
                         h.get("chapter",""), str(h.get("chapter_number","")),
                         h.get("arabic",""), h.get("english",""),
                         grade_str, h.get("reference","")))
            total += 1
        print(f"  {d['book_name']}: {d['total']} hadiths")
    print(f"  Total: {total} hadiths imported")

def import_duas(cur):
    print("\n[DUAS] Importing duas library...")
    cur.execute("DELETE FROM duas")
    fp = os.path.join(DATA_DIR, "duas/duas_library.json")
    with open(fp, encoding="utf-8") as f:
        duas = json.load(f)
    for d in duas:
        cur.execute("""INSERT INTO duas
                       (id,category,category_name,sub_category,arabic,transliteration,english,source,source_ref,occasion,repeat_count)
                       VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)""",
                    (d["id"], d["category"], d["category_name"], d.get("sub",""),
                     d["arabic"], d["transliteration"], d["english"],
                     d.get("source",""), d.get("source_ref",""),
                     d.get("occasion",""), d.get("repeat",1)))
    print(f"  Imported {len(duas)} duas")

def main():
    p = argparse.ArgumentParser()
    p.add_argument("--host", default="localhost")
    p.add_argument("--port", type=int, default=3306)
    p.add_argument("--user", default="root")
    p.add_argument("--password", default="")
    p.add_argument("--db", default="quranwise")
    args = p.parse_args()

    print(f"Connecting to MySQL at {args.host}:{args.port}/{args.db}...")
    con = connect(args)
    cur = con.cursor()
    cur.execute("SET NAMES utf8mb4")
    cur.execute("SET foreign_key_checks = 0")

    import_quran(cur)
    import_hadith(cur)
    import_duas(cur)

    cur.execute("SET foreign_key_checks = 1")
    con.commit()
    cur.close(); con.close()
    print("\nAll data imported successfully.")

if __name__ == "__main__":
    main()
