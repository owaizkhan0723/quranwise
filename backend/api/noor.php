<?php
require_once __DIR__ . '/config.php';

// Ensure noor_of_day table exists
db()->exec("CREATE TABLE IF NOT EXISTS noor_of_day (
    date DATE PRIMARY KEY,
    arabic TEXT NOT NULL,
    english TEXT NOT NULL,
    reference VARCHAR(120) NOT NULL,
    transliteration TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
// Add transliteration column to existing tables (safe on re-run)
try { db()->exec("ALTER TABLE noor_of_day ADD COLUMN transliteration TEXT"); } catch (Exception $e) {}

// Return today's Noor — cache in DB, refresh daily
$today = date('Y-m-d');
$stmt  = db()->prepare("SELECT * FROM noor_of_day WHERE date = ?");
$stmt->execute([$today]);
$noor  = $stmt->fetch();

// If cached row predates the transliteration column, delete and regenerate
if ($noor && ($noor['transliteration'] === null || $noor['transliteration'] === '')) {
    db()->prepare("DELETE FROM noor_of_day WHERE date = ?")->execute([$today]);
    $noor = null;
}

if (!$noor) {
    // Curated list: inspirational, universally uplifting ayahs suitable for daily reflection
    // Format: surah_id * 1000 + ayah_number
    $curated_keys = [
        // Al-Fatiha (1)
        1001, 1002, 1005, 1006, 1007,
        // Al-Baqarah (2) — verses of hope, mercy, supplication
        2152, 2153, 2155, 2177, 2186, 2255, 2256, 2285, 2286,
        // Ali Imran (3)
        3103, 3139, 3159, 3173, 3185,
        // Al-An'am (6)
        6162,
        // Al-A'raf (7)
        7056,
        // Yunus (10)
        10062,
        // Yusuf (12)
        12086, 12087,
        // Ar-Ra'd (13)
        13028,
        // Ibrahim (14)
        14007,
        // Al-Isra (17)
        17023,
        // Al-Kahf (18)
        18010,
        // Al-Anbiya (21)
        21087,
        // Al-Mu'minun (23)
        23001, 23002,
        // An-Nur (24)
        24035,
        // Al-Furqan (25)
        25063,
        // Al-Qasas (28)
        28024,
        // Al-Ankabut (29)
        29069,
        // Luqman (31)
        31013,
        // Al-Ahzab (33)
        33041,
        // Az-Zumar (39)
        39053,
        // Ghafir (40)
        40060,
        // Fussilat (41)
        41030, 41034,
        // Al-Hujurat (49)
        49013,
        // Adh-Dhariyat (51)
        51056,
        // Ar-Rahman (55)
        55013, 55016, 55018,
        // Al-Hadid (57)
        57004,
        // Al-Hashr (59)
        59022, 59023, 59024,
        // At-Talaq (65)
        65003,
        // Al-Mulk (67)
        67001,
        // Al-Muzzammil (73)
        73008,
        // Adh-Dhuha (93)
        93003, 93004, 93005,
        // Al-Inshirah (94)
        94005, 94006,
        // Al-Asr (103)
        103001, 103002, 103003,
        // Al-Ikhlas (112)
        112001, 112002, 112003, 112004,
    ];

    $placeholders = implode(',', array_fill(0, count($curated_keys), '?'));
    $stmt = db()->prepare(
        "SELECT a.id, a.surah_id, a.ayah_number, a.arabic, a.english, a.transliteration, s.name_arabic, s.name_english
         FROM ayahs a
         JOIN surahs s ON s.id = a.surah_id
         WHERE (a.surah_id * 1000 + a.ayah_number) IN ($placeholders)
         ORDER BY RAND()
         LIMIT 1"
    );
    $stmt->execute($curated_keys);
    $ayah = $stmt->fetch();

    if (!$ayah) {
        // Fallback: Ayat al-Kursi (2:255)
        $ayah = db()->query(
            "SELECT a.*, s.name_arabic, s.name_english FROM ayahs a JOIN surahs s ON s.id = a.surah_id WHERE a.surah_id = 2 AND a.ayah_number = 255 LIMIT 1"
        )->fetch();
    }

    $reference = $ayah['name_english'] . ' ' . $ayah['surah_id'] . ':' . $ayah['ayah_number'];
    $translit  = $ayah['transliteration'] ?? '';
    db()->prepare(
        "INSERT INTO noor_of_day (date, arabic, english, reference, transliteration)
         VALUES (?,?,?,?,?)
         ON DUPLICATE KEY UPDATE arabic=VALUES(arabic), english=VALUES(english), reference=VALUES(reference), transliteration=VALUES(transliteration)"
    )->execute([$today, $ayah['arabic'], $ayah['english'], $reference, $translit]);

    $noor = ['date' => $today, 'arabic' => $ayah['arabic'], 'english' => $ayah['english'], 'reference' => $reference, 'transliteration' => $translit];
}

json_out(['noor' => $noor]);
