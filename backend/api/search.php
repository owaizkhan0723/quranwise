<?php
require_once __DIR__ . '/config.php';

$q = trim($_GET['q'] ?? '');
if (strlen($q) < 2) json_out(['results' => ['quran'=>[],'hadith'=>[],'duas'=>[]], 'query' => $q]);

$term = $q . '*';
$results = ['quran' => [], 'hadith' => [], 'duas' => []];

// Quran — table may not be seeded yet
try {
    $stmt = db()->prepare(
        "SELECT 'quran' as type,
                CONCAT(surah_id,':',ayah_number) as ref,
                a.english as text,
                s.name_english as title
         FROM ayahs a JOIN surahs s ON s.id = a.surah_id
         WHERE MATCH(a.arabic, a.english, a.transliteration) AGAINST(? IN BOOLEAN MODE)
         LIMIT 10"
    );
    $stmt->execute([$term]);
    $results['quran'] = $stmt->fetchAll();
} catch (\Exception $e) {
    $results['quran'] = [];
}

// Hadith
try {
    $stmt = db()->prepare(
        "SELECT 'hadith' as type,
                CONCAT(b.name,' #',h.hadith_number) as ref,
                h.english as text,
                b.name as title,
                h.book_id
         FROM hadiths h JOIN hadith_books b ON b.id = h.book_id
         WHERE MATCH(h.arabic, h.english) AGAINST(? IN BOOLEAN MODE)
         LIMIT 10"
    );
    $stmt->execute([$term]);
    $results['hadith'] = $stmt->fetchAll();
} catch (\Exception $e) {
    $results['hadith'] = [];
}

// Duas
try {
    $stmt = db()->prepare(
        "SELECT 'dua' as type, id as ref, english as text, category_name as title
         FROM duas WHERE MATCH(arabic, english, transliteration) AGAINST(? IN BOOLEAN MODE)
         LIMIT 10"
    );
    $stmt->execute([$term]);
    $results['duas'] = $stmt->fetchAll();
} catch (\Exception $e) {
    // FULLTEXT may be missing — LIKE fallback
    try {
        $like = '%' . $q . '%';
        $stmt = db()->prepare(
            "SELECT 'dua' as type, id as ref, english as text, category_name as title
             FROM duas WHERE english LIKE ? OR arabic LIKE ? LIMIT 10"
        );
        $stmt->execute([$like, $like]);
        $results['duas'] = $stmt->fetchAll();
    } catch (\Exception $e2) {
        $results['duas'] = [];
    }
}

json_out(['query' => $q, 'results' => $results]);
