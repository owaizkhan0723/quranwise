# QuranWise.in — Full Execution Plan
**Version 2.0 | 2026-07-01**

---

## 1. Tech Stack

| Layer | Technology | Reason |
|---|---|---|
| Frontend | HTML + Tailwind CSS + Vanilla JS | No build step, fast to iterate |
| Backend | Python FastAPI | Async, streaming SSE, same as Cynaris CIA |
| Database | MySQL (Hostinger) | Same stack as Cynaris Portal |
| AI | Groq API (CIA pattern) | Free tier, fastest inference |
| Vector Search | MySQL FULLTEXT (Phase 1) → ChromaDB (Phase 2) | FULLTEXT enough for MVP |
| Hosting | Hostinger (shared) | Same as Cynaris Portal |
| Domain | quranwise.in | Decided |

---

## 2. File Structure

```
askdeen/
├── frontend/
│   ├── index.html                    ← Landing page ✅ DONE
│   ├── chat.html                     ← Full-page AI chat (ChatGPT style)
│   ├── quran.html                    ← 114 Surahs browser
│   ├── quran-surah.html              ← Single Surah ayah view
│   ├── duas.html                     ← Full Dua library (200+ categories)
│   ├── journey.html                  ← 6 Islamic eras timeline
│   ├── journey-detail.html           ← Prophet / Sahabi individual page
│   ├── learn.html                    ← Pillars, Iman, 99 Names, Salah
│   ├── calendar.html                 ← Islamic calendar + Ramadan timetable
│   ├── profile.html                  ← Noor Points, streaks, badges
│   ├── css/
│   │   ├── base.css                  ← Variables, reset, typography
│   │   ├── components.css            ← Cards, buttons, modals, FAB
│   │   └── pages/
│   │       ├── landing.css
│   │       ├── chat.css
│   │       ├── quran.css
│   │       └── duas.css
│   ├── js/
│   │   ├── chat.js                   ← Streaming SSE from backend
│   │   ├── quran.js                  ← Surah browser + search
│   │   ├── duas.js                   ← Category filter + search
│   │   ├── noor.js                   ← Noor of the Day (least-shown logic)
│   │   ├── points.js                 ← Noor Points + streaks + badges
│   │   ├── calendar.js               ← Hijri + Ramadan timetable
│   │   ├── onboarding.js             ← Age selector (first chat only)
│   │   ├── lang.js                   ← Language switcher + i18n
│   │   └── utils.js                  ← Shared helpers, guest token
│   └── assets/
│       ├── backgrounds/              ← Arabian Nights images ✅
│       ├── icons/                    ← SVG icon set
│       └── lang/                     ← en.json, ur.json, hi.json, ar.json ...
│
├── backend/
│   ├── app/
│   │   ├── main.py                   ← FastAPI entry, CORS, routers
│   │   ├── config.py                 ← Env vars, DB config, constants
│   │   ├── database.py               ← MySQL connection (PyMySQL / SQLAlchemy)
│   │   ├── api/
│   │   │   ├── chat.py               ← POST /api/chat/stream (SSE)
│   │   │   ├── quran.py              ← GET /api/quran, /api/quran/{surah}
│   │   │   ├── hadith.py             ← GET /api/hadith/search
│   │   │   ├── duas.py               ← GET /api/duas, /api/duas/{category}
│   │   │   ├── noor.py               ← GET /api/noor/today
│   │   │   ├── search.py             ← GET /api/search?q= (FULLTEXT across all)
│   │   │   ├── calendar.py           ← GET /api/prayer-times, /api/hijri
│   │   │   └── points.py             ← POST /api/points/earn, GET /api/points
│   │   ├── services/
│   │   │   ├── groq_service.py       ← CIA pattern: primary + 2 backup + 4 fallback
│   │   │   ├── search_service.py     ← MySQL FULLTEXT → context builder
│   │   │   └── prayer_service.py     ← Prayer times calculation (Adhan-py)
│   │   └── core/
│   │       └── prompts.py            ← All NoorAI system prompts
│   ├── scripts/
│   │   ├── fetch_quran.py            ← WRITTEN — pulls 6,236 ayahs + translations
│   │   ├── fetch_hadith.py           ← Pulls Bukhari + Muslim + Tirmidhi + Abu Dawud
│   │   ├── fetch_duas.py             ← Builds Hisnul Muslim Dua library
│   │   ├── build_noor.py             ← Curates 2,000+ Noor learnings
│   │   ├── build_static.py           ← Prophets, Sahabah, 99 Names, Pillars JSON
│   │   └── import_to_mysql.py        ← Imports all JSON → MySQL tables
│   ├── requirements.txt
│   └── .env                          ← API keys (git-ignored)
│
├── database/
│   └── schema.sql                    ← Full MySQL schema (run once on Hostinger)
│
├── deploy.sh                         ← Same pattern as Cynaris Portal
├── EXECUTION_PLAN.md
├── README.md
└── .claude/
    └── launch.json                   ← Dev server config ✅
```

---

## 3. MySQL Database Schema

### Content Tables (populated once, read-only forever)

```sql
-- 114 Surahs
CREATE TABLE surahs (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  surah_no        TINYINT UNSIGNED NOT NULL UNIQUE,
  name_arabic     VARCHAR(100) NOT NULL,
  name_english    VARCHAR(100) NOT NULL,
  name_urdu       VARCHAR(100),
  name_hindi      VARCHAR(100),
  total_ayahs     SMALLINT NOT NULL,
  juz_start       TINYINT NOT NULL,
  revelation_place ENUM('makkah','madinah') NOT NULL,
  description_en  TEXT,
  INDEX (surah_no)
);

-- 6,236 Ayahs
CREATE TABLE quran_ayahs (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  surah_no        TINYINT UNSIGNED NOT NULL,
  ayah_no         SMALLINT UNSIGNED NOT NULL,
  juz_no          TINYINT UNSIGNED NOT NULL,
  arabic_text     TEXT NOT NULL,
  english_text    TEXT NOT NULL,          -- Sahih International
  urdu_text       TEXT,
  hindi_text      TEXT,
  bengali_text    TEXT,
  tamil_text      TEXT,
  transliteration TEXT,
  is_sajdah       TINYINT(1) DEFAULT 0,
  UNIQUE KEY (surah_no, ayah_no),
  FULLTEXT KEY ft_quran (arabic_text, english_text, urdu_text, transliteration)
);

-- ~20,000 Hadith (Bukhari + Muslim + Tirmidhi + Abu Dawud + Nasai + Ibn Majah)
CREATE TABLE hadith (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  book_slug       VARCHAR(30) NOT NULL,   -- 'bukhari', 'muslim', 'tirmidhi'...
  book_name_en    VARCHAR(100),
  hadith_no       VARCHAR(20) NOT NULL,
  chapter_no      SMALLINT,
  chapter_title   VARCHAR(255),
  arabic_text     TEXT,
  english_text    TEXT NOT NULL,
  urdu_text       TEXT,
  narrator        VARCHAR(255),
  grade           VARCHAR(50),            -- 'Sahih', 'Hasan', 'Da'if'
  FULLTEXT KEY ft_hadith (english_text, urdu_text, arabic_text)
);

-- 200+ Duas (Hisnul Muslim + Quran)
CREATE TABLE duas (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  category_slug   VARCHAR(100) NOT NULL,
  category_en     VARCHAR(150) NOT NULL,
  category_ar     VARCHAR(150),
  category_ur     VARCHAR(150),
  arabic_text     TEXT NOT NULL,
  transliteration TEXT NOT NULL,
  english_text    TEXT NOT NULL,
  urdu_text       TEXT,
  hindi_text      TEXT,
  occasion        VARCHAR(255),           -- 'Before eating', 'Morning adhkar'
  source_ref      VARCHAR(255),           -- 'Hisnul Muslim #1', 'Quran 1:1'
  sort_order      SMALLINT DEFAULT 0,
  FULLTEXT KEY ft_duas (english_text, urdu_text, occasion)
);

-- Tafsir (Ibn Kathir summaries per ayah)
CREATE TABLE tafsir (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  surah_no        TINYINT UNSIGNED NOT NULL,
  ayah_no         SMALLINT UNSIGNED NOT NULL,
  source          VARCHAR(50) DEFAULT 'ibn_kathir',
  content_en      TEXT NOT NULL,
  content_ur      TEXT,
  UNIQUE KEY (surah_no, ayah_no, source)
);

-- Noor of the Day (2,000+ learnings)
CREATE TABLE noor_learnings (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  category        ENUM('quran_fact','hadith_wisdom','prophet_story','fiqh','iman','dua_tip','history') NOT NULL,
  title_en        VARCHAR(255) NOT NULL,
  title_ur        VARCHAR(255),
  body_en         TEXT NOT NULL,
  body_ur         TEXT,
  source_ref      VARCHAR(255),           -- 'Surah 2:255', 'Bukhari 1234'
  shown_count     INT DEFAULT 0,          -- least-shown served first
  is_active       TINYINT(1) DEFAULT 1
);

-- Static Islamic knowledge
CREATE TABLE islamic_knowledge (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  type            ENUM('pillar','iman','name_of_allah','prophet','sahabi','era') NOT NULL,
  ref_no          SMALLINT,               -- pillar #1-5, name #1-99
  name_ar         VARCHAR(255),
  name_en         VARCHAR(255),
  name_ur         VARCHAR(255),
  title_en        VARCHAR(255),
  description_en  TEXT,
  description_ur  TEXT,
  metadata        JSON,                   -- extra fields per type
  INDEX (type, ref_no)
);
```

### User / Gamification Tables

```sql
-- Users (guest = no email, just guest_token)
CREATE TABLE users (
  id                  INT PRIMARY KEY AUTO_INCREMENT,
  guest_token         VARCHAR(64) UNIQUE,   -- localStorage UUID for guests
  name                VARCHAR(100),
  email               VARCHAR(191) UNIQUE,
  age_mode            ENUM('kid','teen','adult','scholar') DEFAULT 'adult',
  preferred_language  VARCHAR(10) DEFAULT 'en',
  is_guest            TINYINT(1) DEFAULT 1,
  created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Noor Points
CREATE TABLE noor_points (
  id                  INT PRIMARY KEY AUTO_INCREMENT,
  user_id             INT NOT NULL,
  total_points        INT DEFAULT 0,
  level               TINYINT DEFAULT 1,
  streak_days         SMALLINT DEFAULT 0,
  last_activity_date  DATE,
  badges              JSON,               -- ['first_question','streak_7','scholar']
  FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Bookmarks
CREATE TABLE bookmarks (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  user_id         INT NOT NULL,
  type            ENUM('ayah','hadith','dua','noor') NOT NULL,
  reference_id    INT NOT NULL,
  created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY (user_id, type, reference_id),
  FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Chat Sessions
CREATE TABLE chat_sessions (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  user_id         INT,
  session_token   VARCHAR(64) NOT NULL UNIQUE,
  age_mode        ENUM('kid','teen','adult','scholar') DEFAULT 'adult',
  language        VARCHAR(10) DEFAULT 'en',
  created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Chat Messages (sliding window: last 50 per session)
CREATE TABLE chat_messages (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  session_id      INT NOT NULL,
  role            ENUM('user','assistant') NOT NULL,
  content         TEXT NOT NULL,
  sources_used    JSON,                   -- [{type:'ayah',ref:'2:255'}, ...]
  created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX (session_id, created_at),
  FOREIGN KEY (session_id) REFERENCES chat_sessions(id)
);

-- Noor of the Day served log (prevents repeats per user)
CREATE TABLE noor_served (
  user_id         INT NOT NULL,
  noor_id         INT NOT NULL,
  served_date     DATE NOT NULL,
  PRIMARY KEY (user_id, noor_id)
);

-- Crisis helplines by country (served when suicide/crisis detected)
CREATE TABLE crisis_helplines (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  country_code    VARCHAR(5) NOT NULL,   -- 'IN', 'PK', 'BD', 'AE', 'SA', 'UK', 'US'
  country_name    VARCHAR(100) NOT NULL,
  org_name        VARCHAR(255) NOT NULL,
  phone           VARCHAR(50) NOT NULL,
  available       VARCHAR(100),          -- '24/7', 'Mon-Sat 10am-8pm'
  language        VARCHAR(50),           -- 'English, Hindi, Urdu'
  INDEX (country_code)
);

-- Content flag log (user-reported bad responses)
CREATE TABLE content_flags (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  session_id      INT,
  message_id      INT,
  flag_type       ENUM('crisis_missed','wrong_info','offensive','political','other'),
  user_note       TEXT,
  reviewed        TINYINT(1) DEFAULT 0,
  created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

---

## 4. LLM Architecture — CIA Pattern (Python)

### Provider Chain

```
PRIMARY:    Groq GROQ_API_KEY          → 3 Groq keys, separate quotas
BACKUP 1:   Groq GROQ_API_KEY_BACKUP
BACKUP 2:   Groq GROQ_API_KEY_BACKUP2
FALLBACK 1: OpenRouter                 → openai/gpt-oss-120b:free
FALLBACK 2: Gemini                     → gemini-2.5-flash
FALLBACK 3: Cerebras                   → gpt-oss-120b
FALLBACK 4: Mistral                    → mistral-small-latest
```

### Task → Model Routing

| Task | Model | Why |
|---|---|---|
| `fatwa` — Islamic Q&A | `llama-3.3-70b-versatile` | Deep reasoning + long context |
| `quran` — Ayah explanation | `llama-3.3-70b-versatile` | Needs depth |
| `hadith` — Hadith context | `llama-3.3-70b-versatile` | Needs depth |
| `dua` — Dua suggestion | `llama-3.1-8b-instant` | Simple, fast |
| `chat` — General Islamic chat | `llama-3.1-8b-instant` | Conversational, fast |
| `expand` — Query expansion for search | `llama-3.1-8b-instant` | Tiny + fast |
| `suggest` — Follow-up questions | `llama-3.1-8b-instant` | Tiny + fast |
| `noor` — Noor of the Day generation | `llama-3.1-8b-instant` | Simple |

### NoorAI System Prompt

```
You are NoorAI — Islamic knowledge companion for QuranWise.in.

ABSOLUTE RULES:
1. Every answer MUST cite source: Surah:Ayah OR Book:HadithNo
2. Only answer from Quran + Sahih Hadith (Bukhari/Muslim/Tirmidhi/Abu Dawud/Nasai/Ibn Majah)
3. If uncertain → "I'm not certain — please verify with a qualified scholar (عالم)"
4. Never shame, never judge — warm, encouraging tone always
5. Include relevant dua when applicable (Arabic + transliteration + translation + when to recite)
6. Explain the WHY behind rulings, not just the WHAT

AGE MODE: {age_mode}
- kid: simple words, story format, fun analogies
- teen: relatable modern examples, avoid heavy jargon
- adult: full depth, all references
- scholar: Arabic terms, chain of narration (سند), fiqh school differences

LANGUAGE: {language}
CONTEXT FROM DATABASE: {rag_context}  ← injected Quran/Hadith rows from MySQL search
```

### Chat Request Flow

```
User question: "What does Islam say about kindness to parents?"
     ↓
1. Detect intent (fatwa/quran/hadith/dua/chat)
     ↓
2. Expand query via Groq 8B (fast):
   → "parents kindness Quran ayah birr respect obedience"
     ↓
3. MySQL FULLTEXT search (instant, local):
   → quran_ayahs WHERE MATCH(...) AGAINST (query) LIMIT 5
   → hadith WHERE MATCH(...) AGAINST (query) LIMIT 3
     ↓
4. Build context string from matched rows (surah_no:ayah_no + text)
     ↓
5. Groq llama-3.3-70b generates sourced answer (streaming SSE)
     ↓
6. Save to chat_messages (MySQL)
     ↓
7. Stream to frontend → user sees answer with citations
```

**Internet is never touched after initial data import. Zero runtime external calls for content.**

---

## 5. Data Pipeline — One-time Setup

### Step 1: Fetch Data (run locally)

```
fetch_quran.py
  → Source: api.alquran.cloud (free, no key needed)
  → Fetches: Arabic + Sahih International EN + Urdu (Fateh) + transliteration
  → Output: data/quran/quran_complete.json  (~15 MB)

fetch_hadith.py
  → Source: sunnah.com API (free key)
  → Fetches: Bukhari (7,563) + Muslim (7,190) + Tirmidhi + Abu Dawud + Nasai + Ibn Majah
  → Output: data/hadith/{book}.json  (~40 MB total)

fetch_duas.py
  → Source: Hisnul Muslim (public domain) + Quran duas
  → Fetches: Arabic + transliteration + EN + UR + occasion + source
  → Output: data/duas/duas_library.json  (~2 MB)

build_noor.py
  → Source: Curated from Quran facts, hadith wisdoms, prophet stories
  → Output: data/noor/noor_learnings.json  (2,000+ items)

build_static.py
  → Writes: 5 Pillars, 6 Iman, 99 Names of Allah,
            25 Prophets, top 50 Sahabah, 6 Islamic eras
  → Output: data/static/islamic_knowledge.json
```

### Step 2: Import to MySQL

```
import_to_mysql.py
  → Reads all JSON files
  → Bulk inserts into MySQL tables
  → Builds FULLTEXT indexes
  → Verifies row counts
  → Done — database never needs to be touched again
```

### Step 3: Export + Upload

```
mysqldump quranwise_db > quranwise_seed.sql
→ Upload to Hostinger via phpMyAdmin
→ Import once
→ Done forever
```

---

## 6. Frontend Pages — All Mockups Needed

| Page | Key UI Elements | Arabic Terms |
|---|---|---|
| `index.html` | ✅ DONE | ✅ Done |
| `chat.html` | Age selector (first open), ChatGPT-style, sources shown below answer, floating mic | القرآن الكريم, الحديث الشريف |
| `quran.html` | Search bar, Surah cards (Arabic name + English + Juz + Makkah/Madinah badge) | السور, الأجزاء, الآيات |
| `quran-surah.html` | Ayah by ayah, Arabic large font, transliteration toggle, translation, bookmark, copy | بِسْمِ اللَّهِ, آية |
| `duas.html` | Category grid (Arabic + English), expand to full dua, search | الأدعية, الأذكار |
| `journey.html` | Timeline of 6 eras with Arabic names, Prophet cards | الأنبياء, الصحابة, السيرة |
| `journey-detail.html` | Prophet/Sahabi bio, key events, related ayahs + hadith | رضي الله عنه |
| `learn.html` | 5 Pillars, 6 Iman, 99 Names grid, Salah step guide | أركان الإسلام, أسماء الله الحسنى |
| `calendar.html` | Hijri calendar, Ramadan country/city selector, Sehri/Iftar times | رمضان, السحور, الإفطار |
| `profile.html` | Noor Points total, level badge, streak flame, bookmarks, language setting | النور, الأجر |

---

## 7. Phased Execution Plan

### Phase 1 — Frontend Mockups (HTML only, no backend)
**Goal:** Get all pages designed and approved before writing a single line of backend code.

| # | Task | Deliverable |
|---|---|---|
| 1.1 | ✅ Landing page | `index.html` (DONE) |
| 1.2 | Chat page | `chat.html` — age modal + chat UI |
| 1.3 | Quran browser | `quran.html` — 114 Surah cards |
| 1.4 | Surah view | `quran-surah.html` — ayah-by-ayah |
| 1.5 | Duas library | `duas.html` — category grid + dua cards |
| 1.6 | Journey / Eras | `journey.html` + `journey-detail.html` |
| 1.7 | Learn | `learn.html` — pillars, names, salah |
| 1.8 | Calendar | `calendar.html` — Hijri + Ramadan |
| 1.9 | Profile | `profile.html` — points + badges |

### Phase 2 — Data Pipeline
**Goal:** All content in MySQL. Backend can serve it.

| # | Task |
|---|---|
| 2.1 | Run `fetch_quran.py` → 6,236 ayahs |
| 2.2 | Run `fetch_hadith.py` → ~20,000 hadith |
| 2.3 | Run `fetch_duas.py` → 200+ duas |
| 2.4 | Run `build_noor.py` → 2,000+ learnings |
| 2.5 | Run `build_static.py` → prophets, names, pillars |
| 2.6 | Run `import_to_mysql.py` → all into MySQL |
| 2.7 | Export SQL → upload to Hostinger |

### Phase 3 — Backend (FastAPI + MySQL + Groq)
**Goal:** Working AI that answers from database context.

| # | Task |
|---|---|
| 3.1 | FastAPI app setup + MySQL connection |
| 3.2 | `groq_service.py` — CIA pattern, 3 Groq keys + 4 fallback providers |
| 3.3 | `search_service.py` — MySQL FULLTEXT search → context builder |
| 3.4 | `prompts.py` — NoorAI system prompt with age/language modes |
| 3.5 | `/api/chat/stream` — SSE streaming endpoint |
| 3.6 | `/api/quran` + `/api/hadith` + `/api/duas` — content endpoints |
| 3.7 | `/api/noor/today` — least-shown Noor learning |
| 3.8 | `/api/points` — Noor Points earn/get |
| 3.9 | Prayer times endpoint (Adhan-py library, offline calculation) |

### Phase 4 — Integration + Polish
**Goal:** Frontend talks to backend. Everything works end-to-end.

| # | Task |
|---|---|
| 4.1 | Connect chat.html → `/api/chat/stream` (SSE) |
| 4.2 | Connect quran.html → `/api/quran` |
| 4.3 | Connect duas.html → `/api/duas` |
| 4.4 | Noor Points (localStorage guest + MySQL registered) |
| 4.5 | Language switcher (18 languages) |
| 4.6 | Bookmarks (localStorage guest sync) |
| 4.7 | Onboarding age selector (first chat only) |

### Phase 5 — Deploy
**Goal:** Live on quranwise.in

| # | Task |
|---|---|
| 5.1 | Setup `quranwise_db` on Hostinger MySQL |
| 5.2 | Import `quranwise_seed.sql` |
| 5.3 | Deploy FastAPI backend (Python app via Hostinger) |
| 5.4 | Deploy frontend |
| 5.5 | Configure domain quranwise.in → Hostinger |
| 5.6 | SSL certificate |
| 5.7 | Smoke test all pages + AI chat |

---

## 8. .env Keys

```bash
# MySQL (Hostinger)
DB_HOST=localhost
DB_PORT=3306
DB_NAME=quranwise_db
DB_USER=u_quranwise
DB_PASS=...

# Groq — 3 separate accounts = 3x free quota
GROQ_API_KEY=gsk_...          # Account 1 (primary)
GROQ_API_KEY_BACKUP=gsk_...   # Account 2
GROQ_API_KEY_BACKUP2=gsk_...  # Account 3

# Fallback providers (all free tiers)
OPENROUTER_API_KEY=sk-or-...
GEMINI_API_KEY=AIza...
CEREBRAS_API_KEY=...
MISTRAL_API_KEY=...

# Freepik (shared from Cynaris Portal)
FREEPIK_API_KEY=MSffbc3beac0b647c58f8a036d9039320c

# App
APP_ENV=production
APP_URL=https://quranwise.in
SECRET_KEY=...                 # for session tokens
```

---

## 9. Storage Estimates

| Data | Rows | Size |
|---|---|---|
| Quran ayahs (all translations) | 6,236 | ~30 MB |
| Hadith (6 books) | ~20,000 | ~80 MB |
| Duas | ~200 | ~2 MB |
| Noor learnings | 2,000 | ~5 MB |
| Islamic knowledge | ~300 | ~1 MB |
| MySQL FULLTEXT indexes | — | ~50 MB |
| **Total DB** | | **~170 MB** |

Comfortably fits on any Hostinger shared hosting plan.

---

## 10. Immediate Next Steps

1. Build `chat.html` mockup (age modal + chat layout) — **get approval**
2. Build `quran.html` + `quran-surah.html` — **get approval**
3. Build remaining pages one by one with approval after each
4. Once all approved → run data pipeline scripts
5. Build backend
6. Connect + deploy
