<?php
require_once __DIR__ . '/config.php';

$action = $_GET['action'] ?? 'categories';

switch ($action) {

    case 'categories':
        $rows = db()->query("SELECT DISTINCT category, category_name FROM duas ORDER BY category_name")->fetchAll();
        json_out(['categories' => $rows]);

    case 'list':
        $cat = $_GET['category'] ?? '';
        if ($cat) {
            $stmt = db()->prepare("SELECT * FROM duas WHERE category = ? ORDER BY id");
            $stmt->execute([$cat]);
        } else {
            $stmt = db()->query("SELECT * FROM duas ORDER BY category, id");
        }
        json_out(['duas' => $stmt->fetchAll()]);

    case 'dua':
        $id = $_GET['id'] ?? '';
        $stmt = db()->prepare("SELECT * FROM duas WHERE id = ?");
        $stmt->execute([$id]);
        $row = $stmt->fetch();
        if (!$row) json_out(['error' => 'Not found'], 404);
        json_out(['dua' => $row]);

    case 'random':
        $row = db()->query("SELECT * FROM duas ORDER BY RAND() LIMIT 1")->fetch();
        json_out(['dua' => $row]);

    default:
        json_out(['error' => 'Unknown action'], 400);
}
