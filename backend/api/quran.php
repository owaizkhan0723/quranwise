<?php
require_once __DIR__ . '/config.php';

$action = $_GET['action'] ?? 'surahs';

switch ($action) {

    case 'surahs':
        $rows = db()->query("SELECT * FROM surahs ORDER BY id")->fetchAll();
        json_out(['surahs' => $rows]);

    case 'surah':
        $id = (int)($_GET['id'] ?? 1);
        $surah = db()->prepare("SELECT * FROM surahs WHERE id = ?");
        $surah->execute([$id]);
        $surah = $surah->fetch();
        if (!$surah) json_out(['error' => 'Not found'], 404);

        $ayahs = db()->prepare("SELECT * FROM ayahs WHERE surah_id = ? ORDER BY ayah_number");
        $ayahs->execute([$id]);
        json_out(['surah' => $surah, 'ayahs' => $ayahs->fetchAll()]);

    case 'ayah':
        $surah_id = (int)($_GET['surah'] ?? 1);
        $ayah_num = (int)($_GET['ayah'] ?? 1);
        $stmt = db()->prepare("SELECT a.*, s.name_arabic, s.name_english FROM ayahs a JOIN surahs s ON s.id = a.surah_id WHERE a.surah_id = ? AND a.ayah_number = ?");
        $stmt->execute([$surah_id, $ayah_num]);
        $row = $stmt->fetch();
        if (!$row) json_out(['error' => 'Not found'], 404);
        json_out(['ayah' => $row]);

    case 'search':
        $q = trim($_GET['q'] ?? '');
        if (strlen($q) < 2) json_out(['results' => []]);
        $stmt = db()->prepare("SELECT a.surah_id, a.ayah_number, a.arabic, a.english, a.transliteration, s.name_english FROM ayahs a JOIN surahs s ON s.id = a.surah_id WHERE MATCH(a.arabic, a.english, a.transliteration) AGAINST(? IN BOOLEAN MODE) LIMIT 20");
        $stmt->execute([$q . '*']);
        json_out(['results' => $stmt->fetchAll()]);

    case 'random':
        $row = db()->query("SELECT a.*, s.name_arabic, s.name_english FROM ayahs a JOIN surahs s ON s.id = a.surah_id ORDER BY RAND() LIMIT 1")->fetch();
        json_out(['ayah' => $row]);

    default:
        json_out(['error' => 'Unknown action'], 400);
}
