<?php
require_once __DIR__ . '/config.php';

$action = $_GET['action'] ?? 'books';

switch ($action) {

    case 'books':
        $rows = db()->query("SELECT * FROM hadith_books ORDER BY name")->fetchAll();
        json_out(['books' => $rows]);

    case 'book':
        $id   = $_GET['id'] ?? '';
        $page = max(1, (int)($_GET['page'] ?? 1));
        $per  = 20;
        $off  = ($page - 1) * $per;

        $book = db()->prepare("SELECT * FROM hadith_books WHERE id = ?");
        $book->execute([$id]);
        $book = $book->fetch();
        if (!$book) json_out(['error' => 'Not found'], 404);

        $total = db()->prepare("SELECT COUNT(*) FROM hadiths WHERE book_id = ?");
        $total->execute([$id]);
        $count = (int)$total->fetchColumn();

        $stmt = db()->prepare("SELECT * FROM hadiths WHERE book_id = ? ORDER BY CAST(hadith_number AS UNSIGNED) LIMIT ? OFFSET ?");
        $stmt->execute([$id, $per, $off]);
        json_out([
            'book'     => $book,
            'hadiths'  => $stmt->fetchAll(),
            'total'    => $count,
            'page'     => $page,
            'pages'    => ceil($count / $per),
        ]);

    case 'hadith':
        $book_id = $_GET['book'] ?? '';
        $num     = $_GET['num'] ?? '';
        $stmt = db()->prepare("SELECT h.*, b.name as book_name FROM hadiths h JOIN hadith_books b ON b.id = h.book_id WHERE h.book_id = ? AND h.hadith_number = ?");
        $stmt->execute([$book_id, $num]);
        $row = $stmt->fetch();
        if (!$row) json_out(['error' => 'Not found'], 404);
        json_out(['hadith' => $row]);

    case 'search':
        $q = trim($_GET['q'] ?? '');
        if (strlen($q) < 2) json_out(['results' => []]);
        $stmt = db()->prepare("SELECT h.book_id, h.hadith_number, h.english, h.grade, b.name as book_name FROM hadiths h JOIN hadith_books b ON b.id = h.book_id WHERE MATCH(h.arabic, h.english) AGAINST(? IN BOOLEAN MODE) LIMIT 20");
        $stmt->execute([$q . '*']);
        json_out(['results' => $stmt->fetchAll()]);

    case 'random':
        $row = db()->query("SELECT h.*, b.name as book_name FROM hadiths h JOIN hadith_books b ON b.id = h.book_id ORDER BY RAND() LIMIT 1")->fetch();
        json_out(['hadith' => $row]);

    case 'daily':
        db()->exec("CREATE TABLE IF NOT EXISTS hadith_of_day (
            date DATE PRIMARY KEY,
            book_id VARCHAR(50) NOT NULL,
            hadith_number VARCHAR(20) NOT NULL
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");

        $today = date('Y-m-d');
        $stmt  = db()->prepare("SELECT * FROM hadith_of_day WHERE date = ?");
        $stmt->execute([$today]);
        $cached = $stmt->fetch();

        if (!$cached) {
            $pick = db()->query(
                "SELECT book_id, hadith_number FROM hadiths
                 WHERE grade LIKE '%ahih%' ORDER BY RAND() LIMIT 1"
            )->fetch();
            if (!$pick) {
                $pick = db()->query(
                    "SELECT book_id, hadith_number FROM hadiths ORDER BY RAND() LIMIT 1"
                )->fetch();
            }
            db()->prepare(
                "INSERT INTO hadith_of_day (date, book_id, hadith_number) VALUES (?,?,?)
                 ON DUPLICATE KEY UPDATE book_id=VALUES(book_id), hadith_number=VALUES(hadith_number)"
            )->execute([$today, $pick['book_id'], $pick['hadith_number']]);
            $cached = $pick;
        }

        $stmt = db()->prepare(
            "SELECT h.*, b.name as book_name FROM hadiths h
             JOIN hadith_books b ON b.id = h.book_id
             WHERE h.book_id = ? AND h.hadith_number = ?"
        );
        $stmt->execute([$cached['book_id'], $cached['hadith_number']]);
        $row = $stmt->fetch();
        if (!$row) json_out(['error' => 'Hadith not found'], 404);
        json_out(['hadith' => $row]);

    default:
        json_out(['error' => 'Unknown action'], 400);
}
