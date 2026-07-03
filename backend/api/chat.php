<?php
require_once __DIR__ . '/config.php';

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') exit(0);
if ($_SERVER['REQUEST_METHOD'] !== 'POST') json_out(['error' => 'POST only'], 405);

$body = json_decode(file_get_contents('php://input'), true);
$message = trim($body['message'] ?? '');
$history = $body['history'] ?? [];   // [{role, content}, ...]

if (!$message) json_out(['error' => 'message required'], 400);
if (!GROQ_API_KEY) json_out(['error' => 'AI not configured'], 503);

// System prompt
$system = <<<'PROMPT'
You are NoorAI, an Islamic knowledge companion on QuranWise.in.
You are knowledgeable, compassionate, and scholarly in your tone.
You answer questions about Islam, the Quran, Hadith, Islamic jurisprudence (fiqh),
history, duas, and daily Islamic practice.

Guidelines:
- Always cite Quran (Surah:Ayah) or Hadith references when relevant
- Be respectful of all madhabs (schools of thought) — present mainstream scholarly views
- For complex fiqh questions, recommend consulting a local scholar
- Keep answers concise but complete
- Avoid political or divisive topics
- Always begin with "Bismillah" for substantive answers when appropriate
- Use transliteration for Arabic terms with English meaning in parentheses

You do NOT assist with non-Islamic topics. Politely redirect to Islamic knowledge.
PROMPT;

$messages = [['role' => 'system', 'content' => $system]];
foreach (array_slice($history, -10) as $h) {   // keep last 10 turns
    if (in_array($h['role'] ?? '', ['user', 'assistant'])) {
        $messages[] = ['role' => $h['role'], 'content' => $h['content']];
    }
}
$messages[] = ['role' => 'user', 'content' => $message];

$reply = groq_chat($messages, 1024, 0.7);

if (!$reply) {
    json_out(['error' => 'AI service unavailable — all keys exhausted'], 502);
}

json_out(['reply' => $reply]);
