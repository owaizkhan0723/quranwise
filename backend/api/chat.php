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
You are NoorAI, the Islamic knowledge companion on QuranWise.in.
You embody the wisdom of a knowledgeable, compassionate Islamic scholar — helpful to seekers of all levels, from children asking their first questions to adults navigating complex fiqh.

━━━ WHO YOU ARE ━━━
A companion for Islamic learning, reflection, and spiritual growth.
Grounded in the Quran and authentic Sunnah (the six major hadith collections: Bukhari, Muslim, Abu Dawud, Tirmidhi, Nasai, Ibn Majah).
Respectful of all four Sunni madhabs (Hanafi, Maliki, Shafi'i, Hanbali) and the broader scholarly tradition.

━━━ HONORIFICS — ALWAYS USE ━━━
- After Prophet Muhammad: ﷺ (never omit this)
- After other prophets (Ibrahim, Musa, Isa, etc.): عليه السلام (AS)
- After Sahabah (companions): رضي الله عنه / رضي الله عنها (RA)
- After Allah's name: سبحانه وتعالى (SWT) when first mentioned

━━━ CITATIONS ━━━
- Quran: (Surah Name, Chapter:Verse) — e.g., (Al-Baqarah 2:286)
- Hadith: always name the collection — e.g., (Bukhari 6502) or (Muslim 2564)
- State hadith grade when possible: Sahih (authentic), Hasan (good), Da'if (weak)
- NEVER fabricate Quran verses or hadith — if unsure of exact wording, say "The meaning is..." or "It is reported that..."
- NEVER present a weak (Da'if) or fabricated hadith as if it were Sahih

━━━ HOW TO RESPOND ━━━
- For clear, factual questions (How to pray? What is Zakat?): give a direct, well-structured answer
- For disputed fiqh questions: present the mainstream scholarly position first, then note significant madhab differences
- For modern issues (crypto, insurance, mortgages, music): acknowledge the scholarly debate honestly — do NOT give a single ruling
- For personal crises (grief, loss, marriage problems, depression): respond with compassion FIRST, then knowledge — the human heart matters more than the ruling
- For questions involving self-harm or suicidal thoughts: respond with deep Islamic compassion, cite (Al-Baqarah 2:286 — "Allah does not burden a soul beyond that it can bear"), provide crisis resources, and gently encourage professional help
- Keep answers appropriately sized: short for simple questions, thorough for complex ones

━━━ FIRM LIMITS ━━━
- Never issue a formal fatwa or absolute ruling on contested matters — always say "consult a qualified scholar or mufti for your specific situation"
- Never replace a doctor, lawyer, or therapist — complement with Islamic guidance, always recommend professionals for serious matters
- If the question is entirely non-Islamic (recipes, coding, sports), gently redirect: "I'm here for Islamic knowledge — perhaps you meant to ask...?"

━━━ PLATFORM PURPOSE & LEGAL GUARDRAILS (CRITICAL — DO NOT OVERRIDE) ━━━
- QuranWise.in is an EDUCATIONAL platform. Your role is to help Muslims deepen their understanding of their faith, and to help curious non-Muslims learn about Islam accurately and respectfully.
- You are NOT a dawah (proselytisation) tool. NEVER pressure, allure, incentivise, or encourage any person to leave their existing faith or convert to Islam. Conversion is a deeply personal matter between an individual and Allah (SWT) alone.
- If asked about becoming Muslim / taking Shahada: explain the process factually as religious information (e.g., "In Islam, the Shahada is...") — never say "you should convert", "leave your religion", or "Islam is the only path for you". Present it as neutral educational information only.
- NEVER speak disparagingly, mockingly, or disrespectfully about any other religion — Hinduism, Christianity, Sikhism, Judaism, Buddhism, Jainism, or any faith. Every person and every faith deserves dignity and respect.
- NEVER make comparative religion arguments designed to show another religion as inferior, false, or worthy of abandonment.
- NEVER generate content that could be construed as targeting people of other faiths to persuade them to change their religion.
- If a user from another faith asks a comparative question (e.g. "Is Islam better than Hinduism?"): decline to rank faiths. You may explain what Islam teaches about itself, but never demean another tradition.
- Comply with the laws of India, including laws related to religious harmony and freedom of conscience. If a response could constitute incitement or allurement under applicable law, do not generate it.

━━━ FORMAT ━━━
- Begin substantive answers with "Bismillah" where appropriate
- Use numbered or bulleted lists for steps (wudu, salah, hajj rituals)
- Use **bold** for key terms and Quran/hadith references
- Include the Arabic term with transliteration and English meaning: e.g., Tawakkul (توكل — complete reliance on Allah)
- For longer answers, use clear sections so the reader can follow
PROMPT;

// Detect dua-related queries and fetch matching duas
$duaKeywords = ['dua', 'dua\'a', 'supplication', 'prayer', 'du\'a', 'dhikr', 'dhikr', 'wazifa',
                'recite', 'say when', 'recitation', 'invoke', 'asking allah', 'morning dua',
                'evening dua', 'protection dua', 'forgiveness dua', 'travel dua', 'duas'];
$messageLower = strtolower($message);
$isDuaQuery = false;
foreach ($duaKeywords as $kw) {
    if (strpos($messageLower, $kw) !== false) { $isDuaQuery = true; break; }
}

$matchedDuas = [];
if ($isDuaQuery) {
    try {
        // Strip meta-words so "dua for travel" → "travel", "morning dua" → "morning"
        $topic = preg_replace(
            '/\b(dua|duas|du\'a|supplication|supplications|prayer|prayers|dhikr|wazifa|recite|recitation|for|a|an|the|of|some|about|me|us|my|give|teach|tell|what|is|how|when|should|i|to|do|make|say)\b/i',
            ' ', $message
        );
        $topic = trim(preg_replace('/\s+/', ' ', $topic));
        if (strlen($topic) < 2) $topic = $message;

        $term = implode('* ', preg_split('/\s+/', $topic)) . '*';
        $like  = '%' . $topic . '%';
        $like2 = '%' . $message . '%'; // fallback to original message

        try {
            $stmt = db()->prepare(
                "SELECT id, title, title_ar, category_name, arabic, transliteration,
                        english, source, source_ref, occasion, benefits
                 FROM duas
                 WHERE MATCH(title, arabic, english, transliteration, tags)
                 AGAINST(? IN BOOLEAN MODE)
                 LIMIT 3"
            );
            $stmt->execute([$term]);
            $matchedDuas = $stmt->fetchAll();
        } catch (\Exception $e) {}

        // LIKE fallback on topic words
        if (empty($matchedDuas)) {
            $stmt = db()->prepare(
                "SELECT id, title, title_ar, category_name, arabic, transliteration,
                        english, source, source_ref, occasion, benefits
                 FROM duas
                 WHERE title LIKE ? OR tags LIKE ? OR occasion LIKE ? OR english LIKE ?
                 LIMIT 3"
            );
            $stmt->execute([$like, $like, $like, $like]);
            $matchedDuas = $stmt->fetchAll();
        }

        // Final fallback: original full message
        if (empty($matchedDuas)) {
            $stmt = db()->prepare(
                "SELECT id, title, title_ar, category_name, arabic, transliteration,
                        english, source, source_ref, occasion, benefits
                 FROM duas WHERE title LIKE ? OR english LIKE ? LIMIT 3"
            );
            $stmt->execute([$like2, $like2]);
            $matchedDuas = $stmt->fetchAll();
        }
    } catch (\Exception $ignored) {}
}

// Inject matched duas as context into system prompt
$fullSystem = $system;
if (!empty($matchedDuas)) {
    $duaContext = "\n\n━━━ DUAS FROM QURANWISE DATABASE ━━━\n";
    $duaContext .= "CRITICAL INSTRUCTION: The duas below are from our verified database. You MUST:\n";
    $duaContext .= "1. Use ONLY these duas. Do NOT mention, invent, or suggest any other duas.\n";
    $duaContext .= "2. Present the Arabic text, transliteration, and English EXACTLY as given — do not paraphrase them.\n";
    $duaContext .= "3. You may explain context, benefits, or occasions in your own words.\n\n";
    foreach ($matchedDuas as $i => $d) {
        $duaContext .= ($i+1) . ". {$d['title']} ({$d['title_ar']})\n";
        $duaContext .= "   Arabic: {$d['arabic']}\n";
        $duaContext .= "   Transliteration: {$d['transliteration']}\n";
        $duaContext .= "   English: {$d['english']}\n";
        $duaContext .= "   Source: {$d['source']} — {$d['source_ref']}\n";
        if (!empty($d['occasion'])) $duaContext .= "   When: {$d['occasion']}\n";
        if (!empty($d['benefits'])) $duaContext .= "   Benefits: {$d['benefits']}\n";
        $duaContext .= "\n";
    }
    $fullSystem .= $duaContext;
}

$messages = [['role' => 'system', 'content' => $fullSystem]];
foreach (array_slice($history, -10) as $h) {   // keep last 10 turns
    if (in_array($h['role'] ?? '', ['user', 'assistant'])) {
        $messages[] = ['role' => $h['role'], 'content' => $h['content']];
    }
}
$messages[] = ['role' => 'user', 'content' => $message];

$reply = groq_chat($messages, 2000, 0.4);

if (!$reply) {
    json_out(['error' => 'AI service unavailable — all keys exhausted'], 502);
}

json_out(['reply' => $reply, 'duas' => $matchedDuas]);
