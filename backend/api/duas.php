<?php
require_once __DIR__ . '/config.php';

$action = $_GET['action'] ?? 'categories';

switch ($action) {

    case 'categories':
        try {
            $rows = db()->query(
                "SELECT DISTINCT category, category_name,
                 COALESCE(category_name_ar, category_name) AS category_name_ar,
                 COUNT(*) AS count
                 FROM duas GROUP BY category, category_name, category_name_ar
                 ORDER BY FIELD(category,
                   'morning-evening','quran-duas','protection','forgiveness',
                   'distress','prayer','food-drink','travel','knowledge','family',
                   'health','general','sleep','wudu','home','marriage','rizq'
                 ), category_name"
            )->fetchAll();
        } catch (\Exception $e) {
            // Fallback: category_name_ar column may not exist yet (pre-migration)
            $rows = db()->query(
                "SELECT DISTINCT category, category_name,
                 category_name AS category_name_ar,
                 COUNT(*) AS count
                 FROM duas GROUP BY category, category_name
                 ORDER BY category_name"
            )->fetchAll();
        }
        json_out(['categories' => $rows]);
        break;

    case 'list':
        $cat = $_GET['category'] ?? '';
        if ($cat) {
            $stmt = db()->prepare("SELECT * FROM duas WHERE category = ? ORDER BY id");
            $stmt->execute([$cat]);
        } else {
            $stmt = db()->query("SELECT * FROM duas ORDER BY category, id");
        }
        json_out(['duas' => $stmt->fetchAll()]);
        break;

    case 'dua':
        $id = (int)($_GET['id'] ?? 0);
        $stmt = db()->prepare("SELECT * FROM duas WHERE id = ?");
        $stmt->execute([$id]);
        $row = $stmt->fetch();
        if (!$row) json_out(['error' => 'Not found'], 404);
        json_out(['dua' => $row]);
        break;

    case 'random':
        $row = db()->query("SELECT * FROM duas ORDER BY RAND() LIMIT 1")->fetch();
        json_out(['dua' => $row]);
        break;

    case 'search':
        $q = trim($_GET['q'] ?? '');
        if (strlen($q) < 2) { json_out(['duas' => []]); break; }
        $term = implode('* ', preg_split('/\s+/', $q)) . '*';
        $like = '%' . $q . '%';
        try {
            $stmt = db()->prepare(
                "SELECT * FROM duas
                 WHERE MATCH(title, arabic, english, transliteration, tags)
                 AGAINST(? IN BOOLEAN MODE)
                 LIMIT 20"
            );
            $stmt->execute([$term]);
            $rows = $stmt->fetchAll();
            // If fulltext returns nothing, try LIKE fallback
            if (!$rows) {
                $stmt = db()->prepare("SELECT * FROM duas WHERE title LIKE ? OR english LIKE ? OR transliteration LIKE ? LIMIT 20");
                $stmt->execute([$like, $like, $like]);
                $rows = $stmt->fetchAll();
            }
        } catch (\Exception $e) {
            // FULLTEXT index missing — use LIKE
            try {
                $stmt = db()->prepare("SELECT * FROM duas WHERE title LIKE ? OR english LIKE ? OR transliteration LIKE ? LIMIT 20");
                $stmt->execute([$like, $like, $like]);
                $rows = $stmt->fetchAll();
            } catch (\Exception $e2) {
                // title column missing — search only on arabic/english
                $stmt = db()->prepare("SELECT * FROM duas WHERE arabic LIKE ? OR english LIKE ? LIMIT 20");
                $stmt->execute([$like, $like]);
                $rows = $stmt->fetchAll();
            }
        }
        json_out(['duas' => $rows]);
        break;

    case 'by_query':
        // Used by chatbot to find relevant duas for a user message
        $q = trim($_GET['q'] ?? '');
        if (strlen($q) < 2) { json_out(['duas' => []]); break; }
        $term = implode('* ', preg_split('/\s+/', $q)) . '*';
        try {
            $stmt = db()->prepare(
                "SELECT id, title, title_ar, category_name, arabic, transliteration,
                        english, source, source_ref, occasion, benefits
                 FROM duas
                 WHERE MATCH(title, arabic, english, transliteration, tags, occasion)
                 AGAINST(? IN BOOLEAN MODE)
                 LIMIT 3"
            );
            $stmt->execute([$term]);
            $rows = $stmt->fetchAll();
        } catch (\Exception $e) {
            $like = '%' . $q . '%';
            $stmt = db()->prepare(
                "SELECT id, title, title_ar, category_name, arabic, transliteration,
                        english, source, source_ref, occasion, benefits
                 FROM duas WHERE title LIKE ? OR english LIKE ? LIMIT 3"
            );
            $stmt->execute([$like, $like]);
            $rows = $stmt->fetchAll();
        }
        json_out(['duas' => $rows]);
        break;

    default:
        json_out(['error' => 'Unknown action'], 400);
}
