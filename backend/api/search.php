<?php
require_once __DIR__ . '/config.php';

$q = trim($_GET['q'] ?? '');
if (strlen($q) < 2) json_out(['results' => [], 'query' => $q]);

$term = $q . '*';
$results = [];

// Quran
$stmt = db()->prepare("SELECT 'quran' as type, CONCAT(surah_id,':',ayah_number) as ref, a.english as text, s.name_english as title FROM ayahs a JOIN surahs s ON s.id = a.surah_id WHERE MATCH(a.arabic, a.english, a.transliteration) AGAINST(? IN BOOLEAN MODE) LIMIT 10");
$stmt->execute([$term]);
$results['quran'] = $stmt->fetchAll();

// Hadith
$stmt = db()->prepare("SELECT 'hadith' as type, CONCAT(b.name,' #',h.hadith_number) as ref, h.english as text, b.name as title FROM hadiths h JOIN hadith_books b ON b.id = h.book_id WHERE MATCH(h.arabic, h.english) AGAINST(? IN BOOLEAN MODE) LIMIT 10");
$stmt->execute([$term]);
$results['hadith'] = $stmt->fetchAll();

// Duas
$stmt = db()->prepare("SELECT 'dua' as type, id as ref, english as text, category_name as title FROM duas WHERE MATCH(arabic, english, transliteration) AGAINST(? IN BOOLEAN MODE) LIMIT 10");
$stmt->execute([$term]);
$results['duas'] = $stmt->fetchAll();

json_out(['query' => $q, 'results' => $results]);
