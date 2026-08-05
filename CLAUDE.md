# QuranWise.in — Claude Code Handoff Document
**Last updated: 2026-08-05 | Current HEAD: `46004c7434558a04fa2a9fff80298e63bc0aa36a`**

---

## 🚨 CRITICAL RULES — READ BEFORE TOUCHING ANYTHING

### 1. Git commit ALWAYS hangs — never use `git commit`
Use this exact sequence every time:
```bash
# Step 1
git add -A
TREE=$(git write-tree)
echo $TREE          # copy this SHA

# Step 2
PARENT=$(cat .git/refs/heads/main)
echo $PARENT        # copy this SHA

# Step 3
COMMIT=$(git commit-tree <TREE> -p <PARENT> -m "your message here")
echo $COMMIT        # copy this SHA
```
Then use the **Write tool** (not bash) to write the SHA to `.git/refs/heads/main`:
```
Write file: /Users/.../askdeen/.git/refs/heads/main
Content: <COMMIT_SHA>\n
```

### 2. Deploy: ALWAYS run locally, NEVER SSH in
```bash
cd /Users/owaiz-personal/Documents/askdeen
bash deploy.sh
```
Uses `~/.ssh/quranwise_deploy` key, port 65002, IP 185.232.14.29.

### 3. config.php MUST NEVER be committed to git
It lives on the server only. Contains DB credentials + API keys. The `deploy.sh` already excludes it via `--exclude='config.php'`.

### 4. If setting up on a new Mac — first-time deploy
Upload `backend/api/config.php` manually via Hostinger File Manager or scp before running `bash deploy.sh` for the first time:
```
scp -i ~/.ssh/quranwise_deploy -P 65002 backend/api/config.php u102340773@185.232.14.29:~/domains/quranwise.in/public_html/api/config.php
```

---

## 📦 Project Overview

| Item | Value |
|---|---|
| **Domain** | https://quranwise.in |
| **Hosting** | Hostinger Shared Hosting |
| **Server IP** | 185.232.14.29 |
| **SSH Port** | 65002 |
| **SSH User** | u102340773 |
| **SSH Key** | `~/.ssh/quranwise_deploy` (must exist on the Mac you deploy from) |
| **DB Name** | u102340773_quranwise |
| **DB User** | u102340773_qw |
| **Docroot** | `~/domains/quranwise.in/public_html` |
| **Git branch** | `main` |
| **Local path** | `/Users/owaiz-personal/Documents/askdeen` |

### Tech Stack
- **Frontend:** Pure HTML + Tailwind CDN + Vanilla JS (no build step)
- **Backend:** PHP 8 (Hostinger) — REST API at `/api/*.php`
- **Database:** MySQL — `u102340773_quranwise`
- **AI:** Groq API (3 keys in config.php) + Gemini key + Freepik key
- **PWA:** Service worker at `frontend/sw.js`, manifest at `frontend/manifest.json`

### Design System
- Dark theme: `#0D0906` bg, `#D4A853` gold accent, `#F5D06A` bright gold
- Light mode: toggled via `body.light` class, saved to `localStorage` key `qw_theme`
- Fonts: Playfair Display, Plus Jakarta Sans, Amiri (Arabic), Aref Ruqaa (logo)
- Icons: Tabler Icons webfont (`ti-*` CSS classes)

---

## 📁 File Structure

```
askdeen/
├── frontend/                    ← rsync'd to server docroot
│   ├── index.html               ← Landing page (Hadith of Day, Noor, Quran tabs)
│   ├── quran.html               ← 114 Surahs browser
│   ├── quran-surah.html         ← Single Surah ayah view (?surah=N)
│   ├── hadith.html              ← Hadith library (?book=N&hadith=N)
│   ├── duas.html                ← Dua library by category
│   ├── search.html              ← Global search (?q=term)
│   ├── chat.html                ← AI chat (Groq)
│   ├── journey.html             ← Islamic eras timeline
│   ├── journey-detail.html      ← Individual prophet/sahabi page
│   ├── learn.html               ← 5 Pillars, Iman, 99 Names, Salah guide
│   ├── calendar.html            ← Islamic calendar + prayer times
│   ├── profile.html             ← Noor Points, streaks, badges, bookmarks
│   ├── prayers.html             ← Prayer times by city
│   ├── dhikr.html               ← Dhikr counter
│   ├── sw.js                    ← Service worker (currently qw-v5)
│   ├── manifest.json            ← PWA manifest
│   └── js/pwa.js                ← PWA install prompt
│
├── backend/
│   └── api/                     ← rsync'd to server /api/ (config.php excluded)
│       ├── config.php           ← ⚠️ NEVER COMMIT — DB + API keys
│       ├── chat.php             ← AI chat (Groq streaming)
│       ├── noor.php             ← Noor of the Day + hadith of day
│       ├── hadith.php           ← Hadith library API
│       ├── duas.php             ← Duas API
│       ├── quran.php            ← Quran surahs/ayahs API
│       └── search.php           ← Global full-text search
│
├── deploy.sh                    ← Local deploy script
├── CLAUDE.md                    ← This file
└── EXECUTION_PLAN.md            ← Original architecture plan
```

---

## 🗄️ Database Schema

**Tables in `u102340773_quranwise`:**

| Table | Status | Notes |
|---|---|---|
| `hadiths` | ✅ Seeded | has `arabic`, `english`, `book_id`, `hadith_number` columns |
| `hadith_books` | ✅ Seeded | has `id`, `name`, `slug` |
| `hadith_of_day` | ✅ Seeded | rotates daily |
| `duas` | ✅ Seeded | has `arabic`, `transliteration`, `english`, `category` |
| `surahs` | ❌ EMPTY | Phase 2 — needs seeding |
| `ayahs` | ❌ EMPTY | Phase 2 — needs seeding |

**Note on `noor.php` and `hadith.php`:** Both run `ALTER TABLE ... ADD COLUMN IF NOT EXISTS` DDL on every request. This is a known issue — should be converted to a one-time migration but hasn't been fixed yet. It still works, just wasteful.

---

## 🔑 localStorage Keys (Frontend)

| Key | Type | Used By |
|---|---|---|
| `qw_theme` | `"dark"` \| `"light"` | All pages |
| `qw_points` | integer | profile.html, gamification |
| `qw_streak` | JSON `{date, count}` | profile.html |
| `qw_chat_count` | integer | profile.html |
| `qw_bookmarks` | JSON array of `"surah:ayah"` strings | profile.html |

**⚠️ Known gap:** No page actually writes `qw_points` / `qw_streak` / `qw_chat_count` to localStorage. The gamification system is UI-only — profile.html reads and displays from localStorage but nothing writes to it yet.

---

## 🔗 URL Routing (Query Params)

| Page | Param | Example |
|---|---|---|
| `quran-surah.html` | `?surah=N` | `?surah=2` (Surah Al-Baqarah) |
| `hadith.html` | `?book=N&hadith=N` | `?book=1&hadith=47` |
| `search.html` | `?q=term` | `?q=patience` |
| `journey-detail.html` | `?id=name` | `?id=ibrahim` |

---

## ✅ What Was Fixed (Session: 2026-07-XX → 2026-08-05)

### Deployed in commit `da7877a`
- **index.html** — Added Arabic transliteration to Hadith of the Day
  - `transliterateArabic()` function: Unicode diacritic → Latin mapping (harakat, shadda doubling, long vowels ā/ī/ū, tanwin)
  - Added `<div id="hadithTranslit">` between Arabic and English hadith text

### Deployed in commit `46004c7`
- **calendar.html** — Dynamic dates (was hardcoded to July 2, 2026)
  - `gregToHijri()` function: Tabular Islamic Calendar algorithm (Julian Day Number)
  - Calendar grid now shows real Hijri day numbers per cell
  - Month navigation updates both Arabic and English Hijri month names
  - `HIJRI_MONTHS_EN` array added: Muharram → Dhul-Hijjah
  - `fetchRamadanTimes()` calls aladhan.com API, populates prayer times hero + 10-row timetable
  - Today's Hijri hero block uses IDs `hijri-date-main` and `hijri-date-sub`

- **search.html** — Fixed broken deep links
  - Quran results: `?id=` → `?surah=` (matches `quran-surah.html` param)
  - Hadith results: `?book=book_id&hadith=N` (uses `book_id` from API, not broken slug)

- **backend/api/search.php** — Added `h.book_id` to hadith SELECT so links work

- **hadith.html** — Two fixes:
  - CSS bug: `body.light .pg-n` was getting light styles globally — fixed to `body.light .pg-n`
  - Deep-link from search: `?hadith=N` param now scrolls to and opens that hadith card

- **duas.html** — Removed developer seed instructions exposed to users:
  - "Import backend/seeds/duas.sql to see transliteration" → "Transliteration not available for this dua"
  - Empty/error states now show user-friendly messages

- **sw.js** — Bumped to `qw-v5`, added `search.html`, `journey-detail.html`, `hadith.html` to shell cache

- **profile.html** — Wired localStorage to DOM:
  - All 6 stat cards now show real data (Noor Points, Day Streak, Questions, Bookmarks, Badges, Ayahs)
  - Level badge/name/progress bar updates dynamically based on actual points
  - Bookmarks tab renders real saved ayahs as `surah:ayah` links
  - "Export My Data" button now downloads a JSON file

---

## 🐛 Known Remaining Issues (Not Yet Fixed)

### P1 — User-Facing Bugs
1. **quran-surah.html** — Dev error message still shown to users: `"Database not yet connected — please import data first."` Should be a generic user-friendly message.
2. **⭐ Hardcoded 240 نور badge** on `index.html`, `quran.html`, `learn.html`, `journey.html`, `calendar.html` — only `profile.html` was fixed. Should read from `qw_points` localStorage.

### P2 — Missing/Broken Features
3. **quran.html** — Language switcher button (`🌐 EN`) has no onclick handler
4. **quran.html** — "By Hizb" / "By Topic" filter tabs are empty (no data tagged with these properties in DB)
5. **quran.html** — Quran section on index.html has 4 hardcoded surahs; should fetch `/api/quran.php?action=surahs`
6. **index.html** — Quran tabs (By Juz, By Hizb, etc.) have no onclick handlers
7. **dhikr.html** — Custom dhikr tab is a non-functional placeholder; `msgs` array is dead code
8. **chat.html** — History sidebar is display-only; clicking past conversation does NOT restore it; `conversationHistory` array not persisted to localStorage

### P3 — Technical Debt
9. **noor.php + hadith.php** — `ALTER TABLE` DDL runs on every API request (should be one-time migration)
10. **Gamification not writing** — `qw_points`, `qw_streak`, `qw_chat_count` never written to localStorage by any page; system is UI-only

### Phase 2 (Future)
- Quran DB seeding (`surahs` and `ayahs` tables are empty)
- Full account/auth system (login, sync across devices)
- Points/streak actually written during user interactions

---

## 🆕 New Mac Setup Checklist

Before you can code and deploy from a new machine:

1. **Clone the repo:**
   ```bash
   git clone <repo-url> /Users/<newuser>/Documents/askdeen
   cd /Users/<newuser>/Documents/askdeen
   ```

2. **Create SSH key for deploy:**
   ```bash
   ssh-keygen -t ed25519 -f ~/.ssh/quranwise_deploy -C "quranwise-deploy"
   ```
   Then add the public key to Hostinger's SSH Keys section for user `u102340773`.

3. **Upload config.php to server (first time only):**
   Create `backend/api/config.php` locally with:
   ```php
   <?php
   define('DB_HOST', 'localhost');
   define('DB_NAME', 'u102340773_quranwise');
   define('DB_USER', 'u102340773_qw');
   define('DB_PASS', 'Cynaris@2026');
   define('GROQ_API_KEY_1', '<key1>');
   define('GROQ_API_KEY_2', '<key2>');
   define('GROQ_API_KEY_3', '<key3>');
   define('GEMINI_API_KEY', '<key>');
   define('FREEPIK_API_KEY', '<key>');
   ```
   Then upload:
   ```bash
   scp -i ~/.ssh/quranwise_deploy -P 65002 backend/api/config.php u102340773@185.232.14.29:~/domains/quranwise.in/public_html/api/config.php
   ```
   **Then immediately delete the local copy** (or ensure it's in `.gitignore`).

4. **Verify deploy works:**
   ```bash
   bash deploy.sh
   ```

5. **Verify git commit method works** (see Critical Rules section above — `git commit` hangs, must use `write-tree` method).

---

## 🧠 Key Algorithms

### Arabic Transliteration (`transliterateArabic()`)
In `frontend/index.html` (Hadith of the Day section). Maps Arabic Unicode chars + diacritics (harakat) to Latin with long vowels (ā/ī/ū), shadda doubling, tanwin. Works well when hadiths have full diacritical marks.

### Gregorian → Hijri Conversion (`gregToHijri()`)
In `frontend/calendar.html`. Uses Tabular Islamic Calendar with Julian Day Number. Returns `{y, m, d}` where `m` is 1-indexed.

### Prayer Times
`fetchRamadanTimes()` in `calendar.html` calls:
```
https://api.aladhan.com/v1/timingsByCity/{date}?city=X&country=Y&method=1
```
No API key needed. Populates hero cards (Fajr→Sehri, Maghrib→Iftar) and a 10-row daily timetable.

---

## 📡 API Endpoints

All at `https://quranwise.in/api/`

| Endpoint | Action/Params | Returns |
|---|---|---|
| `quran.php?action=surahs` | — | All 114 surahs (empty — Phase 2) |
| `quran.php?action=ayahs&surah=N` | surah number | Ayahs for surah (empty — Phase 2) |
| `hadith.php?action=books` | — | All hadith books |
| `hadith.php?action=hadiths&book_id=N&page=N` | book, page | Paginated hadiths |
| `hadith.php?action=daily` | — | Hadith of the Day |
| `noor.php?action=daily` | — | Noor of the Day |
| `duas.php?action=categories` | — | Dua categories |
| `duas.php?action=duas&category=X` | category | Duas for category |
| `search.php?q=term` | search term | Mixed Quran + Hadith results |
| `chat.php` | POST JSON body | Groq AI response (streaming) |

---

## 🔒 Security Notes

- `config.php` is excluded from git via `.gitignore` and from rsync via `deploy.sh --exclude`
- No user auth system yet — everything is anonymous with localStorage for state
- Groq API keys rotate via round-robin logic in `chat.php`

---

## 🌐 Live URLs

- **App:** https://quranwise.in
- **Hadith:** https://quranwise.in/hadith.html
- **Search:** https://quranwise.in/search.html?q=test
- **Calendar:** https://quranwise.in/calendar.html
- **Profile:** https://quranwise.in/profile.html
