<?php
require_once __DIR__ . '/config.php';

// Return today's Noor — cache in DB, refresh daily
$today = date('Y-m-d');
$stmt  = db()->prepare("SELECT * FROM noor_of_day WHERE date = ?");
$stmt->execute([$today]);
$noor  = $stmt->fetch();

if (!$noor) {
    // Pick a random ayah as today's Noor
    $ayah = db()->query("SELECT a.*, s.name_arabic, s.name_english FROM ayahs a JOIN surahs s ON s.id = a.surah_id ORDER BY RAND() LIMIT 1")->fetch();
    $reference = $ayah['name_english'] . ' ' . $ayah['surah_id'] . ':' . $ayah['ayah_number'];
    db()->prepare("INSERT INTO noor_of_day (date, arabic, english, reference) VALUES (?,?,?,?) ON DUPLICATE KEY UPDATE arabic=VALUES(arabic), english=VALUES(english), reference=VALUES(reference)")
        ->execute([$today, $ayah['arabic'], $ayah['english'], $reference]);
    $noor = ['date' => $today, 'arabic' => $ayah['arabic'], 'english' => $ayah['english'], 'reference' => $reference];
}

json_out(['noor' => $noor]);
