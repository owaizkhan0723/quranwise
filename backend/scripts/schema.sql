-- QuranWise.in Database Schema
-- MySQL 8.0+

CREATE DATABASE IF NOT EXISTS quranwise CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE quranwise;

-- ── QURAN ───────────────────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS surahs (
    id              INT PRIMARY KEY,
    name_arabic     VARCHAR(100) NOT NULL,
    name_english    VARCHAR(100) NOT NULL,
    name_translation VARCHAR(200) NOT NULL,
    revelation_type ENUM('Meccan','Medinan') NOT NULL,
    ayah_count      INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS ayahs (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    surah_id        INT NOT NULL,
    ayah_number     INT NOT NULL,
    ayah_global     INT NOT NULL,
    arabic          TEXT NOT NULL,
    english         TEXT,
    transliteration TEXT,
    juz             INT,
    page            INT,
    hizb            INT,
    sajda           BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (surah_id) REFERENCES surahs(id),
    UNIQUE KEY (surah_id, ayah_number),
    FULLTEXT KEY ft_ayah_search (arabic, english, transliteration)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ── HADITH ──────────────────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS hadith_books (
    id              VARCHAR(50) PRIMARY KEY,
    name            VARCHAR(200) NOT NULL,
    short_name      VARCHAR(50) NOT NULL,
    total_hadiths   INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS hadiths (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    book_id         VARCHAR(50) NOT NULL,
    hadith_number   VARCHAR(20) NOT NULL,
    chapter         TEXT,
    chapter_number  VARCHAR(20),
    arabic          TEXT,
    english         TEXT NOT NULL,
    grade           VARCHAR(100),
    reference       VARCHAR(100),
    FOREIGN KEY (book_id) REFERENCES hadith_books(id),
    FULLTEXT KEY ft_hadith_search (arabic, english)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ── DUAS ────────────────────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS duas (
    id              VARCHAR(50) PRIMARY KEY,
    category        VARCHAR(50) NOT NULL,
    category_name   VARCHAR(100) NOT NULL,
    sub_category    VARCHAR(100),
    arabic          TEXT NOT NULL,
    transliteration TEXT NOT NULL,
    english         TEXT NOT NULL,
    source          VARCHAR(100),
    source_ref      VARCHAR(100),
    occasion        TEXT,
    repeat_count    INT DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ── USERS & GAMIFICATION ────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS users (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    email           VARCHAR(255) UNIQUE,
    name            VARCHAR(200),
    age_mode        ENUM('kid','teen','adult','scholar') DEFAULT 'adult',
    language        VARCHAR(10) DEFAULT 'en',
    country         VARCHAR(50) DEFAULT 'IN',
    noor_points     INT DEFAULT 0,
    noor_level      INT DEFAULT 1,
    streak_days     INT DEFAULT 0,
    last_active     DATE,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS bookmarks (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    user_id         INT NOT NULL,
    type            ENUM('ayah','hadith','dua') NOT NULL,
    ref_id          VARCHAR(100) NOT NULL,
    note            TEXT,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ── NOOR OF THE DAY ─────────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS noor_of_day (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    date            DATE UNIQUE,
    type            ENUM('ayah','hadith','wisdom') DEFAULT 'ayah',
    arabic          TEXT NOT NULL,
    english         TEXT NOT NULL,
    reference       VARCHAR(200),
    reflection      TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
