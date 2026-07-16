-- ─────────────────────────────────────────────────────────────────
-- QuranWise: Duas Table Migration + Full Seed
-- Run via phpMyAdmin or: mysql -u user -p db < duas.sql
-- ─────────────────────────────────────────────────────────────────

SET NAMES utf8mb4;

-- Add new columns if not already present
ALTER TABLE duas ADD COLUMN IF NOT EXISTS title VARCHAR(200) DEFAULT NULL AFTER id;
ALTER TABLE duas ADD COLUMN IF NOT EXISTS title_ar VARCHAR(200) DEFAULT NULL AFTER title;
ALTER TABLE duas ADD COLUMN IF NOT EXISTS category_name_ar VARCHAR(100) DEFAULT NULL AFTER category_name;
ALTER TABLE duas ADD COLUMN IF NOT EXISTS tags VARCHAR(300) DEFAULT NULL;
ALTER TABLE duas ADD COLUMN IF NOT EXISTS origin TEXT DEFAULT NULL;
ALTER TABLE duas ADD COLUMN IF NOT EXISTS benefits TEXT DEFAULT NULL;

-- Rebuild FULLTEXT index to include title
ALTER TABLE duas DROP INDEX IF EXISTS ft_duas;
ALTER TABLE duas ADD FULLTEXT INDEX ft_duas (title, arabic, english, transliteration, tags);

-- Re-seed
TRUNCATE TABLE duas;

INSERT INTO duas (title, title_ar, category, category_name, category_name_ar, arabic, transliteration, english, source, source_ref, occasion, tags, origin, benefits) VALUES

-- ══════════════════════════════════════
-- MORNING & EVENING
-- ══════════════════════════════════════
(
  'Upon Waking Up', 'عند الاستيقاظ من النوم',
  'morning-evening', 'Morning & Evening', 'أذكار الصباح والمساء',
  'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ',
  'Alhamdu lillahil-ladhi ahyana ba''da ma amatana wa ilayhin-nushur',
  'All praise is for Allah who gave us life after causing us to die, and to Him is the resurrection.',
  'Hadith', 'Bukhari 6312', 'Immediately upon waking from sleep',
  'morning,wake,adhkar,gratitude,life',
  'The Prophet ﷺ recited this dua every single morning upon waking. Islam views sleep as a minor death — the soul partially departs and returns with waking. This dua was the Prophet''s first act upon returning to consciousness, setting the tone of gratitude and awareness of Allah for the entire day.',
  'Starting each day with this dua places the morning under Allah''s blessing. It reminds the believer that life itself — every breath — is a gift. The Prophet ﷺ consistently practiced this, making it an established Sunnah. Scholars note that one who begins the day grateful is more likely to end it in obedience.'
),
(
  'Master of Seeking Forgiveness — Sayyid al-Istighfar', 'سيد الاستغفار',
  'morning-evening', 'Morning & Evening', 'أذكار الصباح والمساء',
  'اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ خَلَقْتَنِي وَأَنَا عَبْدُكَ وَأَنَا عَلَى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ وَأَبُوءُ بِذَنْبِي فَاغْفِرْ لِي فَإِنَّهُ لَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ',
  'Allahumma anta rabbi la ilaha illa anta, khalaqtani wa ana ''abduk, wa ana ''ala ''ahdika wa wa''dika mastata''tu, a''udhu bika min sharri ma sana''tu, abu''u laka bini''matika ''alayya, wa abu''u bidhanbî, faghfir li, fa innahu la yaghfirudh-dhunuba illa ant',
  'O Allah, You are my Lord, there is no god but You. You created me and I am Your servant, bound to Your covenant and promise as best I can. I seek refuge in You from the evil I have done. I acknowledge Your blessings upon me and I confess my sins, so forgive me, for none forgives sins except You.',
  'Hadith', 'Bukhari 6306', 'Morning and evening — recite once with full certainty',
  'morning,evening,istighfar,forgiveness,sayyid',
  'The Prophet ﷺ taught this dua to Shaddad ibn Aws (RA) and explicitly named it "Sayyid al-Istighfar" — the Master of All Supplications for Forgiveness. It is unparalleled in how it combines acknowledgement of Allah''s lordship, confession of one''s own weakness, recognition of His blessings, and a heartfelt plea for forgiveness — all in a single breath.',
  'The Prophet ﷺ said: "Whoever recites this with certainty in the morning and dies before evening will be among the people of Paradise. And whoever recites it with certainty in the evening and dies before morning will be among the people of Paradise." (Bukhari 6306) — This is one of the most powerful promises attached to any dua in the Sunnah.'
),
(
  'Evening Remembrance', 'أذكار المساء',
  'morning-evening', 'Morning & Evening', 'أذكار الصباح والمساء',
  'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ وَالْحَمْدُ لِلَّهِ لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ',
  'Amsayna wa amsal-mulku lillah, walhamdu lillah, la ilaha illallahu wahdahu la sharika lah, lahul-mulku wa lahul-hamd, wa huwa ''ala kulli shay''in qadir',
  'We have reached the evening and the dominion belongs to Allah. Praise be to Allah. There is no god but Allah alone, without partners. To Him belongs the dominion, to Him belongs all praise, and He has power over all things.',
  'Hadith', 'Abu Dawud 5077', 'Every evening at sunset',
  'evening,adhkar,dhikr,tawhid',
  'This is the evening counterpart to the morning remembrance. The Prophet ﷺ would say this version in the evening and a morning version at dawn. The phrase "the dominion belongs to Allah" reaffirms total surrender — regardless of what happened during the day, the ultimate authority belongs to Allah alone.',
  'Reciting this in the evening closes the day with tawhid and gratitude. It is part of the comprehensive evening adhkar that protect and purify one''s day. The scholars note that consistently completing both morning and evening adhkar is a sign of a balanced, spiritually healthy heart.'
),
(
  'Morning Protection Supplication', 'دعاء الصباح للحماية',
  'morning-evening', 'Morning & Evening', 'أذكار الصباح والمساء',
  'اللَّهُمَّ بِكَ أَصْبَحْنَا وَبِكَ أَمْسَيْنَا وَبِكَ نَحْيَا وَبِكَ نَمُوتُ وَإِلَيْكَ النُّشُورُ',
  'Allahumma bika asbahna, wa bika amsayna, wa bika nahya, wa bika namutu, wa ilaykan-nushur',
  'O Allah, by You we enter the morning, and by You we enter the evening. By You we live and by You we die, and to You is the resurrection.',
  'Hadith', 'Tirmidhi 3391', 'In the morning (and in the evening say: wa bika amsayna)',
  'morning,evening,protection,tawakkul,adhkar',
  'This dua was taught by the Prophet ﷺ as the morning opening supplication. It encapsulates complete dependence on Allah — attributing everything from morning to evening, life to death, to His will. The morning and evening versions differ only in one phrase, reflecting the transition of the day.',
  'By connecting one''s existence — morning, evening, life, and death — entirely to Allah, this dua builds the mindset of complete tawakkul (reliance on Allah). Tirmidhi graded it as sound. It is recommended to say this immediately after waking and the bismillah upon standing.'
),
(
  'Dua for Blessings in Morning', 'دعاء بركة الصباح',
  'morning-evening', 'Morning & Evening', 'أذكار الصباح والمساء',
  'اللَّهُمَّ مَا أَصْبَحَ بِي مِنْ نِعْمَةٍ أَوْ بِأَحَدٍ مِنْ خَلْقِكَ فَمِنْكَ وَحْدَكَ لَا شَرِيكَ لَكَ فَلَكَ الْحَمْدُ وَلَكَ الشُّكْرُ',
  'Allahumma ma asbaha bi min ni''matin aw bi-ahadin min khalqika, faminaka wahdaka la sharika lak, falakal-hamdu wa lakash-shukr',
  'O Allah, whatever blessing I or any of Your creation have this morning is from You alone, without partner. So to You belongs all praise and to You belongs all thanks.',
  'Hadith', 'Abu Dawud 5073', 'Every morning — also recite in the evening with "amsā" instead of "asbaha"',
  'morning,gratitude,blessings,ni''mah,adhkar',
  'The Prophet ﷺ said that whoever says this dua in the morning has fulfilled the gratitude due for that day. This reflects the Islamic principle that acknowledging blessings as being from Allah — not from one''s own effort — is itself an act of worship. The dua covers ALL blessings — those one is aware of and those one isn''t.',
  'The Prophet ﷺ said: "Whoever says this in the morning has given thanks for his day, and whoever says it in the evening has given thanks for his night." (Abu Dawud 5073). This dua is considered sufficient gratitude for the entire day''s blessings — a profound shortcut to a grateful heart.'
),
(
  'Before Sleeping', 'دعاء النوم',
  'morning-evening', 'Morning & Evening', 'أذكار الصباح والمساء',
  'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا',
  'Bismika Allahumma amutu wa ahya',
  'In Your name, O Allah, I die and I live.',
  'Hadith', 'Bukhari 6324', 'Just before falling asleep, recited lying on the right side',
  'sleep,bedtime,death,tawakkul,adhkar',
  'The Prophet ﷺ specifically taught this as the last words before sleep, instructing that one lie on the right side and place the right hand under one''s cheek. Sleep in Islam is understood as the "minor death" — the soul is taken and returned at Allah''s will. Surrendering sleep to Allah''s name is thus a profound act of trust.',
  'Sleeping with dhikr on one''s lips purifies the sleep and protects against evil dreams. The Prophet ﷺ also recommended reciting Ayat al-Kursi (2:255) before sleep and blowing into cupped hands after reciting Al-Ikhlas, Al-Falaq, and An-Nas. Sleeping with wudu adds further protection.'
),

-- ══════════════════════════════════════
-- QURANIC DUAS
-- ══════════════════════════════════════
(
  'Dua for Mercy and Guidance', 'دعاء الرحمة والهداية',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'رَبَّنَا آتِنَا مِن لَّدُنكَ رَحْمَةً وَهَيِّئْ لَنَا مِنْ أَمْرِنَا رَشَدًا',
  'Rabbana atina min ladunka rahmatan wa hayyi'' lana min amrina rashada',
  'Our Lord, grant us from Yourself mercy and prepare for us from our affair right guidance.',
  'Quran', 'Al-Kahf 18:10', 'Seeking mercy and right direction from Allah — especially in times of uncertainty and trial',
  'quran,mercy,guidance,rabbana,kahf,youth',
  'This is the dua of the Companions of the Cave (Ashaab al-Kahf) — a group of young believers who fled a tyrannical king to preserve their faith. As they took refuge in a cave, they turned to Allah with this prayer. Allah caused them to sleep for 309 years and made their story an eternal lesson in faith, courage, and divine protection.',
  'Allah answered this dua by keeping the young men safe for over 300 years and turning their story into a chapter of the Quran recited by billions. It is recommended to read Surah Al-Kahf every Friday — beginning with this dua. It is a powerful supplication for anyone navigating difficult decisions, persecution, or uncertainty about the right path.'
),
(
  'Dua to Keep the Heart Firm on Faith', 'دعاء تثبيت القلب على الإيمان',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'رَبَّنَا لَا تُزِغْ قُلُوبَنَا بَعْدَ إِذْ هَدَيْتَنَا وَهَبْ لَنَا مِن لَّدُنكَ رَحْمَةً إِنَّكَ أَنتَ الْوَهَّابُ',
  'Rabbana la tuzigh qulubana ba''da idh hadaytana wa hab lana min ladunka rahmah, innaka antal-wahhab',
  'Our Lord, do not let our hearts deviate after You have guided us, and grant us from Yourself mercy. Indeed, You are the Bestower.',
  'Quran', 'Aal Imran 3:8', 'Asking Allah to keep one steadfast on faith — especially in times of doubt or temptation',
  'quran,heart,guidance,iman,steadfastness,rabbana',
  'This dua appears in Surah Aal Imran, attributed to those of firm knowledge and deep faith who acknowledge that hidayah (guidance) is entirely in Allah''s hands. The Prophet ﷺ himself feared for his heart and frequently asked Allah for steadfastness. He is reported to have said: "The heart (qalb) is named so because it is constantly turning (yataqallab). Allah holds the hearts of the believers between His two fingers."',
  'The Prophet ﷺ used to say frequently: "O Turner of hearts, keep my heart firm upon Your religion" (Tirmidhi 2140). This Quranic dua is its counterpart. Reciting it regularly is a protection against the fitnah (tribulation) of the modern age — doubt, desires, and deviations that can slowly shift the heart. Scholars recommend reciting it 3 times morning and evening.'
),
(
  'Good in This World and the Next', 'دعاء خير الدنيا والآخرة',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ',
  'Rabbana atina fid-dunya hasanatan wa fil-akhirati hasanatan wa qina ''adhaaban-nar',
  'Our Lord, give us good in this world and good in the Hereafter, and protect us from the torment of the Fire.',
  'Quran', 'Al-Baqarah 2:201', 'The most comprehensive dua — for all goodness in both worlds',
  'quran,dunya,akhira,protection,rabbana,comprehensive,fire',
  'This dua is described by Anas ibn Malik (RA) as the most frequently recited supplication of the Prophet ﷺ. It appears in Surah Al-Baqarah right after Allah describes two types of people: those who only ask for worldly things, and the believers who ask for good in both worlds. The Prophet ﷺ praised this dua for its all-encompassing nature — "hasanah" in this world includes health, wealth, knowledge, a righteous spouse, and all goodness; "hasanah" in the next includes paradise and Allah''s pleasure.',
  'Anas ibn Malik (RA) said: "Most of what the Prophet ﷺ used to supplicate was: Rabbana atina fid-dunya hasanatan wa fil-akhirati hasanatan wa qina ''adhaban-nar." (Muslim 2690). This single dua encompasses every wish — making it the ideal comprehensive prayer. Scholars say that if Allah grants you the good of this world and the next, you have received everything.'
),
(
  'Dua of Prophet Yunus in the Whale', 'دعاء يونس في بطن الحوت',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'لَّا إِلَٰهَ إِلَّا أَنتَ سُبْحَانَكَ إِنِّي كُنتُ مِنَ الظَّالِمِينَ',
  'La ilaha illa anta subhanaka inni kuntu minaz-zalimin',
  'There is no deity except You; exalted are You. Indeed, I have been of the wrongdoers.',
  'Quran', 'Al-Anbiya 21:87', 'In times of distress, darkness, and hopelessness — especially when one feels trapped with no way out',
  'quran,distress,yunus,whale,forgiveness,darkness,trial',
  'Prophet Yunus (عليه السلام) left his people without Allah''s permission and boarded a ship. The ship was overloaded and a lot was cast to determine who would be thrown into the sea — it fell upon Yunus three times. He was swallowed by a whale and found himself in three layers of darkness: the darkness of the belly, the darkness of the deep sea, and the darkness of the night. In that ultimate isolation, he cried out this prayer — with no pride, only complete acknowledgement of his own fault and of Allah''s majesty.',
  'The Prophet ﷺ said: "No Muslim ever calls upon Allah with these words in times of trial but Allah will answer his prayer." (Tirmidhi 3505 — Sahih). This dua was answered: Allah commanded the whale to release Yunus onto the shore, and He nurtured him back to health with a gourd plant. It is one of the most powerful duas for breaking through seemingly impossible hardship.'
),
(
  'Dua for Righteous Offspring', 'دعاء الذرية الصالحة',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'رَبِّ هَبْ لِي مِن لَّدُنكَ ذُرِّيَّةً طَيِّبَةً إِنَّكَ سَمِيعُ الدُّعَاءِ',
  'Rabbi hab li min ladunka dhurriyyatan tayyibah, innaka sami''ud-du''a',
  'My Lord, grant me from Yourself good offspring. Indeed, You are the Hearer of supplication.',
  'Quran', 'Aal Imran 3:38', 'Praying for righteous children, or for Allah to bless one with children',
  'quran,children,offspring,family,zakariyyah,dua',
  'This is the dua of Prophet Zakariyyah (عليه السلام), an elderly man who had no children and whose wife was barren. Despite his advanced age, he did not despair of Allah''s mercy and called upon Him privately with sincere longing. Allah answered him with the miraculous birth of Prophet Yahya (John the Baptist عليه السلام) — a prophet of righteousness and purity.',
  'Allah answered Zakariyyah''s dua when he was very old and his wife barren — demonstrating that there is no such thing as "too late" with Allah. This dua is particularly recommended for couples seeking children, for those wanting their children to be righteous, and for parents raising children who desire Allah''s guidance upon them. Scholars recommend combining it with regular recitation of Surah Maryam.'
),
(
  'Dua for Ease After Hardship', 'دعاء الفرج بعد الشدة',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'فَإِنَّ مَعَ الْعُسْرِ يُسْرًا إِنَّ مَعَ الْعُسْرِ يُسْرًا',
  'Fa inna ma''al-''usri yusra, inna ma''al-''usri yusra',
  'For indeed, with hardship will be ease. Indeed, with hardship will be ease.',
  'Quran', 'Ash-Sharh 94:5-6', 'Recite when experiencing hardship — as a reminder and as dhikr',
  'quran,hardship,ease,comfort,consolation,patience',
  'Surah Ash-Sharh (The Opening of the Chest) was revealed as divine consolation to the Prophet ﷺ at a time of great difficulty in Mecca. The repetition of this promise is deliberate — Islamic scholars explain that in Arabic grammar, "hardship" (al-''usr) uses the definite article (making it one specific hardship), while "ease" (yusra) is indefinite — meaning one hardship may bring multiple forms of ease.',
  'The Prophet ﷺ said: "Know that victory comes with patience, ease comes with hardship, and with difficulty comes relief." (Tirmidhi). These verses are not just a dua but a promise from Allah — reciting them in difficulty is an act of trust in that divine promise. Reciting Surah Ash-Sharh in full is recommended when feeling burdened, exhausted, or overwhelmed.'
),
(
  'Dua for Parents', 'دعاء الوالدين',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'رَّبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا',
  'Rabbir-hamhuma kama rabbayanee sagheera',
  'My Lord, have mercy upon them as they raised me when I was small.',
  'Quran', 'Al-Isra 17:24', 'For one''s living or deceased parents — one of the greatest acts of filial piety',
  'quran,parents,family,mercy,birrul-walidayn',
  'This dua appears in Surah Al-Isra immediately after Allah commands believers to be dutiful to parents. The Quran describes parents'' sacrifice with the Arabic word "rabbayanee" — from the same root as "Rabbi" (Lord) — implying the nurturing care parents give, which mirrors Allah''s own nurturing of creation. The dua connects that care to Allah''s mercy in a beautiful circle.',
  'Ibn Abbas (RA) said this is among the most beloved duas to Allah for children to make for their parents. The Prophet ﷺ said: "A man''s status may be raised after his death and he will ask: O Lord, how? And it will be said: Your righteous child is praying for you." (Ibn Majah 3660). This dua for one''s parents thus benefits both the child (in this life) and the parent (after death).'
),
(
  'Dua to Increase in Knowledge', 'دعاء زيادة العلم',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'رَّبِّ زِدْنِي عِلْمًا',
  'Rabbi zidni ilma',
  'My Lord, increase me in knowledge.',
  'Quran', 'Ta-Ha 20:114', 'Before studying, attending a class, or seeking any form of beneficial knowledge',
  'quran,knowledge,learning,increase,ilm',
  'This is the only place in the Quran where Allah commands the Prophet ﷺ to ask for increase in something — and that something is knowledge (''ilm). This elevates knowledge to a uniquely sacred status. The verse was revealed while the Prophet ﷺ was eagerly waiting for Jibril to bring him new revelation, showing his perpetual thirst for divine knowledge.',
  'The fact that Allah commanded His own Prophet ﷺ to keep asking for more knowledge shows that no one ever has "enough" — learning is a lifelong obligation. The Prophet ﷺ said: "Seeking knowledge is an obligation upon every Muslim." (Ibn Majah 224). This short but powerful dua should be on every student''s lips, especially before studying Quran, Islamic sciences, or any beneficial field.'
),
(
  'Dua for Mercy and Forgiveness', 'دعاء الرحمة والمغفرة',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'رَبِّ اغْفِرْ وَارْحَمْ وَأَنتَ خَيْرُ الرَّاحِمِينَ',
  'Rabbighfir warham wa anta khayrur-rahimin',
  'My Lord, forgive and have mercy, and You are the best of the merciful.',
  'Quran', 'Al-Mu''minun 23:118', 'Asking Allah for forgiveness and mercy — anytime, but especially after a sin',
  'quran,forgiveness,mercy,maghfirah,rabbana',
  'This brief but profound dua closes Surah Al-Mu''minun — a surah that paints the qualities of successful believers from beginning to end. After describing the complete journey of a believer from creation to resurrection, the surah concludes with the believers turning to Allah with this humble supplication. It is a dua of both mercy and forgiveness combined in one breath.',
  'The beauty of this dua lies in its acknowledgement that Allah is "the best of the merciful" — recognizing that His mercy surpasses all other mercy. Islamic tradition holds that Allah''s mercy is 100 parts, of which only one part was distributed in this world (shared by all creatures, including the mercy a mother feels for her child). The remaining 99 parts are reserved for the believers on the Day of Judgment.'
),
(
  'Dua for Good Character and Ease', 'دعاء انشراح الصدر وحسن الكلام',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'رَبِّ اشْرَحْ لِي صَدْرِي وَيَسِّرْ لِي أَمْرِي وَاحْلُلْ عُقْدَةً مِّن لِّسَانِي يَفْقَهُوا قَوْلِي',
  'Rabbish-rah li sadri, wa yassir li amri, wahlul ''uqdatan min lisani, yafqahu qawli',
  'My Lord, expand for me my chest, and ease for me my task, and untie the knot from my tongue that they may understand my speech.',
  'Quran', 'Ta-Ha 20:25-28', 'Before giving a speech, lecture, khutbah, difficult conversation, or any task requiring clarity and confidence',
  'quran,ease,speech,clarity,chest,musa,task',
  'This is the dua of Prophet Musa (عليه السلام) when Allah commanded him to go to Pharaoh — one of the most daunting missions imaginable. Musa had a slight speech impediment and faced an arrogant king who controlled the most powerful empire of the time. Rather than complaining, he turned to Allah and asked for inner expansion (the "sharh of the chest") and ease in the task itself — placing full reliance on Allah.',
  'Allah granted Musa''s dua completely — He expanded his chest (gave him confidence and composure), eased his mission (by sending Harun as support), and made his speech clear and powerful enough to challenge Pharaoh''s court. This dua is universally recommended for anyone facing a public speaking engagement, difficult conversation, job interview, or any task that feels overwhelming. Many scholars recite it before every class or lecture.'
),
(
  'Dua of Ibrahim — Establishing Prayer in Progeny', 'دعاء إبراهيم في الذرية',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'رَبِّ اجْعَلْنِي مُقِيمَ الصَّلَاةِ وَمِن ذُرِّيَّتِي رَبَّنَا وَتَقَبَّلْ دُعَاءِ',
  'Rabbij-''alni muqimas-salati wa min dhurriyyati rabbana wa taqabbal du''a',
  'My Lord, make me an establisher of prayer, and from my descendants. Our Lord, and accept my supplication.',
  'Quran', 'Ibrahim 14:40', 'Praying for oneself and one''s children to be consistent in prayer',
  'quran,prayer,salah,children,ibrahim,family',
  'Prophet Ibrahim (عليه السلام) — who built the Kaaba, the house of prayer — made this dua after his monumental construction was complete. Having given everything to establish the worship of Allah, his deepest prayer was not for wealth or power but for prayer itself to continue in his offspring. The fact that today over 1.8 billion Muslims pray toward the Qibla is a direct answer to this dua.',
  'Ibrahim''s dua shows that a parent''s greatest legacy is not wealth but prayer. Allah responded to this dua across millennia — both Prophet Ismail and Prophet Muhammad ﷺ (from Ibrahim''s lineage) were the greatest establishers of salah in history. Reciting this dua is especially powerful for parents who wish their children to grow up with a love for salah.'
),

-- ══════════════════════════════════════
-- PROTECTION & SAFETY
-- ══════════════════════════════════════
(
  'Seeking Refuge from Evil', 'التعوذ من شر ما خلق',
  'protection', 'Protection & Safety', 'الحماية والأمان',
  'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ',
  'A''udhu bikalimatillahit-tammati min sharri ma khalaq',
  'I seek refuge in the perfect words of Allah from the evil of what He has created.',
  'Hadith', 'Muslim 2708', 'When arriving at any place — home, hotel, city, country. Recite 3 times.',
  'protection,evil,refuge,travel,place,harm',
  'The Prophet ﷺ said this dua protects whoever recites it from any harm in that location until they depart. The phrase "perfect words of Allah" refers to the Quran and all divine speech — using them as a shield. The Prophet ﷺ specifically instructed travelers to recite this upon arrival at any new location.',
  'The Prophet ﷺ said: "Whoever alights somewhere and says [this dua] three times will not be harmed by anything until he leaves that place." (Muslim 2708). This is one of the most practically useful duas — suitable for any new environment. It also appears in the hadith of the Prophet ﷺ prescribing it for snakebites and scorpion stings when recited over the bite with spittle.'
),
(
  'Protection from Anxiety and Grief', 'التعوذ من الهم والحزن',
  'protection', 'Protection & Safety', 'الحماية والأمان',
  'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ وَالْحَزَنِ وَالْعَجْزِ وَالْكَسَلِ وَالْبُخْلِ وَالْجُبْنِ وَضَلَعِ الدَّيْنِ وَغَلَبَةِ الرِّجَالِ',
  'Allahumma inni a''udhu bika minal-hammi wal-hazan, wal-''ajzi wal-kasal, wal-bukhli wal-jubn, wa dhala''id-dayni wa ghalabatir-rijal',
  'O Allah, I seek refuge in You from anxiety and grief, from weakness and laziness, from miserliness and cowardice, from being overwhelmed by debt, and from being overpowered by men.',
  'Hadith', 'Bukhari 6369', 'When feeling anxious, worried, overwhelmed, or burdened by debt',
  'protection,anxiety,grief,weakness,debt,courage,mental-health',
  'This comprehensive dua was regularly recited by the Prophet ﷺ to seek protection from eight major spiritual and worldly ailments that can devastate a person''s life: anxiety (hamm — future-oriented worry), grief (hazan — past-oriented sorrow), weakness, laziness, miserliness, cowardice, the crushing weight of debt, and being subdued by other people. The Prophet ﷺ knew that these eight forces are the greatest threats to human flourishing.',
  'One companion, Abu Umamah (RA), said he frequently saw the Prophet ﷺ reciting this dua, and when asked why, the Prophet ﷺ taught it to him. The companion later reported: "I was not burdened by these things before I learned this dua, but after learning it, I used it often and found relief." It is strongly recommended for those dealing with depression, financial hardship, or social pressure.'
),
(
  'Comprehensive Morning Protection', 'الحماية الشاملة في الصباح',
  'protection', 'Protection & Safety', 'الحماية والأمان',
  'اللَّهُمَّ إِنِّي أَسْأَلُكَ الْعَفْوَ وَالْعَافِيَةَ فِي الدُّنْيَا وَالْآخِرَةِ اللَّهُمَّ إِنِّي أَسْأَلُكَ الْعَفْوَ وَالْعَافِيَةَ فِي دِينِي وَدُنْيَايَ وَأَهْلِي وَمَالِي',
  'Allahumma inni as''alukal-''afwa wal-''afiyata fid-dunya wal-akhirah. Allahumma inni as''alukal-''afwa wal-''afiyata fi dini wa dunya-ya wa ahli wa mali',
  'O Allah, I ask You for pardon and well-being in this world and the next. O Allah, I ask You for pardon and well-being in my religion, my worldly affairs, my family, and my wealth.',
  'Hadith', 'Abu Dawud 5074', 'Morning and evening — one of the most beloved duas to the Prophet ﷺ',
  'protection,aafiyah,morning,family,wealth,religion,comprehensive',
  'When a companion asked the Prophet ﷺ what was the best dua to teach him, the Prophet ﷺ replied with this supplication. The word "''afiyah" encompasses everything — physical health, mental peace, safety from trials, social well-being, and protection in the afterlife. The Prophet ﷺ placed such emphasis on this that it became one of his own regular morning supplications.',
  'Abbas ibn Abd al-Muttalib (RA) asked the Prophet ﷺ to teach him something to supplicate with. The Prophet ﷺ said: "O Abbas, ask Allah for ''afiyah — well-being in this world and the next." (Tirmidhi 3514). The Prophet ﷺ also said: "No one has been given anything better than ''afiyah after certainty of faith (yaqin)." (Ibn Majah 3849 — Sahih). This makes ''afiyah one of the most valuable gifts to pray for.'
),
(
  'Seeking Allah''s Help Against Evil Eye', 'الاستعاذة من العين',
  'protection', 'Protection & Safety', 'الحماية والأمان',
  'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّةِ مِنْ كُلِّ شَيْطَانٍ وَهَامَّةٍ وَمِنْ كُلِّ عَيْنٍ لَامَّةٍ',
  'A''udhu bikalimatillahit-tammati min kulli shaytanin wa hammah, wa min kulli ''aynin lammah',
  'I seek refuge in the perfect words of Allah from every devil and every harmful creature, and from every evil eye.',
  'Hadith', 'Bukhari 3371', 'For children and loved ones — recite and blow over them',
  'protection,evil-eye,children,shaytan,ruqyah',
  'The Prophet ﷺ used this dua specifically for Hasan and Husayn (RA), his beloved grandsons, blowing it over them as a ruqyah (spiritual healing). He then said: "Your forefather Ibrahim used to seek protection for Ismail and Ishaq with these words." Connecting this practice to Prophet Ibrahim makes it a generational Sunnah spanning thousands of years.',
  'The Prophet ﷺ used to seek refuge for al-Hasan and al-Husayn using these words, and would say: "Your father (Ibrahim) used to seek refuge for Ismail and Ishaq with them." (Bukhari 3371). This is one of the established duas for ruqyah (Islamic healing through recitation) and is especially recommended for parents reading over their children, particularly when the evil eye is feared.'
),
(
  'Protection from Four Things', 'الاستعاذة من أربع',
  'protection', 'Protection & Safety', 'الحماية والأمان',
  'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْفَقْرِ وَالْقِلَّةِ وَالذِّلَّةِ وَأَعُوذُ بِكَ مِنْ أَنْ أَظْلِمَ أَوْ أُظْلَمَ',
  'Allahumma inni a''udhu bika minal-faqri wal-qillati wadh-dhillati wa a''udhu bika min an azlima aw uzlam',
  'O Allah, I seek refuge in You from poverty, scarcity, and humiliation. And I seek refuge in You from wronging others or being wronged.',
  'Hadith', 'Abu Dawud 1544', 'Seeking protection from poverty, humiliation, and injustice — for oneself and others',
  'protection,poverty,injustice,dignity,financial,oppression',
  'This dua addresses two fundamental human fears: material poverty/humiliation and moral injustice. The Prophet ﷺ combined them in a single prayer because they are often linked — poverty can lead to humiliation, and injustice can lead to poverty. He sought refuge from both giving and receiving injustice, showing his concern for being a just person as much as being a protected one.',
  'This dua is especially relevant in challenging financial times or when one feels their dignity is being threatened. The pairing of "azlima" (wronging others) and "uzlam" (being wronged) shows the Prophet''s ﷺ balanced concern — not just for his own protection but for the rights of others. It is recommended to recite this dua frequently when facing financial difficulties or social injustice.'
),

-- ══════════════════════════════════════
-- FORGIVENESS & REPENTANCE
-- ══════════════════════════════════════
(
  'Complete Repentance', 'التوبة الكاملة',
  'forgiveness', 'Forgiveness & Repentance', 'الاستغفار والتوبة',
  'أَسْتَغْفِرُ اللَّهَ الْعَظِيمَ الَّذِي لَا إِلَهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ وَأَتُوبُ إِلَيْهِ',
  'Astaghfirullahil-''azimil-ladhi la ilaha illa huwal-hayyul-qayyumu wa atubu ilayh',
  'I seek forgiveness from Allah the Magnificent, besides Whom there is no god, the Ever-Living, the Self-Sustaining, and I turn to Him in repentance.',
  'Hadith', 'Tirmidhi 3577', 'When seeking forgiveness for any sin — even one who fled from battle (mentioned in hadith)',
  'forgiveness,tawbah,istighfar,repentance,sins',
  'This dua combines the greatest name of Allah (Al-Hayy Al-Qayyum — the Ever-Living, the Self-Sustaining, which appears in Ayat al-Kursi and is considered among the supreme names of Allah) with a comprehensive seeking of forgiveness. The Prophet ﷺ specifically mentioned its power in a context of severe sin — a man who fled from battle — making it a dua even for those who feel their sin is too great to be forgiven.',
  'The Prophet ﷺ said: "Whoever says [this dua] will be forgiven by Allah, even if he has fled from battle." (Tirmidhi 3577). This demonstrates the extraordinary mercy of Allah — that even a major sin like fleeing from jihad is forgiven through sincere tawbah with this formula. The inclusion of the divine attributes Al-Hayy Al-Qayyum is believed by scholars to invoke a particularly powerful divine response.'
),
(
  'Forgiveness for All Sins', 'الاستغفار من جميع الذنوب',
  'forgiveness', 'Forgiveness & Repentance', 'الاستغفار والتوبة',
  'اللَّهُمَّ اغْفِرْ لِي ذَنْبِي كُلَّهُ دِقَّهُ وَجِلَّهُ وَأَوَّلَهُ وَآخِرَهُ وَعَلَانِيَتَهُ وَسِرَّهُ',
  'Allahummaghfir li dhanbiy kullahu, diqqahu wa jillahu, wa awwalahu wa akhirahu, wa ''alaniyatahu wa sirrahu',
  'O Allah, forgive me all my sins — the small and the great, the first and the last, the public and the secret.',
  'Hadith', 'Muslim 483', 'In sujood (prostration) and anytime seeking comprehensive forgiveness',
  'forgiveness,sins,sujood,prostration,comprehensive,secret',
  'The Prophet ﷺ recited this dua during his prostrations in prayer. He designed it to be exhaustive — covering every possible category of sin: small (diqqahu) and great (jillahu), early (awwalahu) and recent (akhirahu), open (''alaniyatahu) and hidden (sirrahu). No sin falls outside these six categories, making this a truly comprehensive plea for divine forgiveness.',
  'Recited in sujood — the position of ultimate humility where the seven parts of the body touch the ground simultaneously — this dua carries special power. The Prophet ﷺ said: "The closest a servant is to his Lord is while he is in prostration, so make many supplications in it." (Muslim 482). Scholars recommend memorizing this dua specifically for use in the final sujood before taslim in every prayer.'
),
(
  'Forgiveness Between Prostrations', 'دعاء الجلسة بين السجدتين',
  'forgiveness', 'Forgiveness & Repentance', 'الاستغفار والتوبة',
  'رَبِّ اغْفِرْ لِي رَبِّ اغْفِرْ لِي',
  'Rabbighfir li, rabbighfir li',
  'My Lord, forgive me. My Lord, forgive me.',
  'Hadith', 'Ibn Majah 897', 'Between the two prostrations in every rak''ah of salah',
  'forgiveness,prayer,salah,prostration,sujood',
  'This short, powerful dua is to be recited while sitting between the two sajdahs (prostrations) in every rak''ah of salah. Despite its brevity, it carries tremendous weight — the repetition emphasizes urgency and sincerity, and its placement in the salah (the most intimate connection between slave and Lord) makes it especially potent.',
  'The sitting position between two prostrations is called "jalsa" — a moment of transition that the Prophet ﷺ filled with prayer. Even in a short salah, this dua is repeated multiple times across all rak''ahs, accumulating into a powerful, continuous plea for forgiveness throughout the prayer. Scholars encourage prolonging this sitting slightly and repeating the dua mindfully.'
),
(
  'Dua of Adam and Hawwa — Seeking Forgiveness', 'دعاء آدم وحواء عليهما السلام',
  'forgiveness', 'Forgiveness & Repentance', 'الاستغفار والتوبة',
  'رَبَّنَا ظَلَمْنَا أَنفُسَنَا وَإِن لَّمْ تَغْفِرْ لَنَا وَتَرْحَمْنَا لَنَكُونَنَّ مِنَ الْخَاسِرِينَ',
  'Rabbana zalamna anfusana wa in lam taghfir lana wa tarhamna lanakuunan-na minal-khasirin',
  'Our Lord, we have wronged ourselves. If You do not forgive us and have mercy upon us, we will surely be among the losers.',
  'Quran', 'Al-A''raf 7:23', 'After committing a sin — to express remorse and seek forgiveness as Adam and Hawwa did',
  'quran,forgiveness,adam,hawwa,repentance,tawbah,sin',
  'When Prophet Adam and his wife Hawwa (Eve) عليهما السلام ate from the forbidden tree in Paradise, this is the dua they recited in repentance. It is remarkable in its complete absence of excuses — no blaming the Shaytan, no justification. They simply said: we wronged ourselves. This complete ownership of the mistake, combined with genuine dependence on Allah''s mercy, is the model of perfect tawbah.',
  'Allah accepted Adam and Hawwa''s repentance, and Allah says in the Quran that He then "chose him [Adam] and guided him and accepted his repentance." (Ta-Ha 20:122). This dua shows that the path back to Allah after any sin is open — through honesty, humility, and sincere dependence on His mercy. It is the dua of the first human, making it fitting for every human moment of failure.'
),

-- ══════════════════════════════════════
-- DISTRESS & HARDSHIP
-- ══════════════════════════════════════
(
  'Dua of Extreme Distress — Dua al-Karb', 'دعاء الكرب',
  'distress', 'Distress & Hardship', 'الكرب والشدة',
  'لَا إِلَهَ إِلَّا اللَّهُ الْعَظِيمُ الْحَلِيمُ لَا إِلَهَ إِلَّا اللَّهُ رَبُّ الْعَرْشِ الْعَظِيمِ لَا إِلَهَ إِلَّا اللَّهُ رَبُّ السَّمَاوَاتِ وَرَبُّ الْأَرْضِ وَرَبُّ الْعَرْشِ الْكَرِيمِ',
  'La ilaha illallahul-''azimul-halim, la ilaha illallahu rabbul-''arshil-''azim, la ilaha illallahu rabbus-samawati wa rabbul-ardi wa rabbul-''arshil-karim',
  'There is no god but Allah, the Magnificent, the Forbearing. There is no god but Allah, Lord of the Magnificent Throne. There is no god but Allah, Lord of the heavens and Lord of the earth and Lord of the Noble Throne.',
  'Hadith', 'Bukhari 6346', 'When facing extreme calamity, severe hardship, or a crisis that feels beyond one''s ability to handle',
  'distress,hardship,grief,crisis,throne,calamity,karb',
  'The Prophet ﷺ named this "the dua of extreme distress (karb)" and taught it specifically for moments of crisis. It consists of three powerful affirmations of tawhid, each paired with one of Allah''s supreme attributes — His magnificence (''Azim), His forbearance (Halim), and the nobility of His Throne (Karim). In the darkest moments, returning to the most fundamental truth — that Allah alone is God — is the most powerful spiritual act.',
  'Ibn Abbas (RA) reported that the Prophet ﷺ used to say this dua in times of distress. (Bukhari 6346). The scholars of hadith note that this dua has a particular quality — it redirects the mind from the crisis to the recognition of Allah''s absolute authority and His care (Halim — forbearing, not punishing immediately). It has been reported as an effective ruqyah and spiritual remedy for overwhelming grief.'
),
(
  'Ya Hayyu Ya Qayyum — The Living, The Sustaining', 'يا حي يا قيوم',
  'distress', 'Distress & Hardship', 'الكرب والشدة',
  'يَا حَيُّ يَا قَيُّومُ بِرَحْمَتِكَ أَسْتَغِيثُ أَصْلِحْ لِي شَأْنِي كُلَّهُ وَلَا تَكِلْنِي إِلَى نَفْسِي طَرْفَةَ عَيْنٍ',
  'Ya Hayyu Ya Qayyumu birahmatika astaghith, aslih li sha''ni kullahu wa la takilni ila nafsi tarfata ''ayn',
  'O Ever-Living, O Self-Sustaining, in Your mercy I seek relief. Rectify all my affairs and do not leave me to myself for even the blink of an eye.',
  'Hadith', 'Hakim 1/545', 'In times of sadness, anxiety, illness, or profound difficulty',
  'distress,hardship,mercy,anxiety,hayy,qayyum,sadness',
  'Fatimah (RA), the beloved daughter of the Prophet ﷺ, came to her father complaining of the hardship of her work. The Prophet ﷺ could not give her a servant at that time, but instead taught her this dua — telling her it was better than what she had asked for. The invocation of Al-Hayy Al-Qayyum — the two divine names considered most supreme — is the key to unlocking mercy when one''s own strength is depleted.',
  'Al-Hayy (the Ever-Living) and Al-Qayyum (the Self-Sustaining) are considered among the greatest names of Allah. The Prophet ﷺ said: "The greatest name of Allah, if called upon by which He will respond, is in three surahs: Al-Baqarah, Aal Imran, and Ta-Ha." (Ibn Majah 3856). All three contain Ya Hayy Ya Qayyum in some form. This dua is especially powerful for sadness, depression, and situations where one feels utterly helpless.'
),
(
  'Inna Lillahi — After a Loss or Calamity', 'إنا لله وإنا إليه راجعون',
  'distress', 'Distress & Hardship', 'الكرب والشدة',
  'إِنَّا لِلَّهِ وَإِنَّا إِلَيْهِ رَاجِعُونَ اللَّهُمَّ أْجُرْنِي فِي مُصِيبَتِي وَأَخْلِفْ لِي خَيْرًا مِنْهَا',
  'Inna lillahi wa inna ilayhi raji''un. Allahumma''jurni fi musibati wa akhlif li khayran minha',
  'Indeed, to Allah we belong and to Him we shall return. O Allah, reward me in my calamity and replace it for me with something better.',
  'Hadith', 'Muslim 918', 'Upon any loss — death of a loved one, loss of property, or any calamity',
  'distress,loss,death,grief,patience,calamity,musibah',
  'This dua comes from Surah Al-Baqarah (2:156), where Allah describes the patient believers: "those who, when afflicted with calamity, say: Indeed, to Allah we belong and to Allah we shall return." Umm Salamah (RA) reported that when her husband Abu Salamah died, the Prophet ﷺ taught her to add the second part (Allahumma''jurni...) and promised her that Allah would give her something better in his place. She later married the Prophet ﷺ himself.',
  'The Prophet ﷺ said: "There is no Muslim who suffers an affliction and says [this dua] except that Allah will reward him in his calamity and replace it with something better." (Muslim 918). Umm Salamah (RA) said: "When Abu Salamah died, I said: What Muslim can be better than Abu Salamah? — yet Allah replaced him with the Messenger of Allah ﷺ himself." This dua is one of the greatest spiritual tools for navigating grief.'
),
(
  'Dua for Relief from Oppression', 'دعاء رفع الظلم',
  'distress', 'Distress & Hardship', 'الكرب والشدة',
  'حَسْبُنَا اللَّهُ وَنِعْمَ الْوَكِيلُ',
  'Hasbunallahu wa ni''mal-wakil',
  'Allah is sufficient for us, and He is the best Disposer of affairs.',
  'Quran', 'Aal Imran 3:173', 'When feeling overwhelmed, facing threats, or when people seem to have power against you',
  'quran,tawakkul,trust,reliance,sufficiency,oppression,power',
  'This phrase appears in the Quran in a profound context: after the Battle of Uhud, when the companions were exhausted and injured, people came to warn the Prophet ﷺ that a large army was gathering against them. Rather than fear, the companions responded: "Hasbunallah wa ni''mal-wakil." Allah says this increased their faith, not their fear. The Prophet Ibrahim (عليه السلام) also said these words when he was thrown into fire — and Allah made the fire cool and safe for him.',
  'The Prophet ﷺ said: "How sufficient is Allah for me — Ibrahim said it when he was thrown into the fire, and Muhammad said it when people said to them: The people have gathered against you, so fear them. It only increased them in faith and they said: Hasbunallah wa ni''mal-wakil." (Ibn Hibban). This dua is the ultimate statement of tawakkul — complete reliance on Allah in the face of apparent powerlessness.'
),
(
  'Dua for Patience in Hardship', 'دعاء الصبر على المصيبة',
  'distress', 'Distress & Hardship', 'الكرب والشدة',
  'اللَّهُمَّ إِنِّي أَسْأَلُكَ الصَّبْرَ عَلَى الْمُصِيبَةِ وَحُسْنَ الْعَاقِبَةِ',
  'Allahumma inni as''alukass-sabra ''alal-musibah wa husnal-''aqibah',
  'O Allah, I ask You for patience in this calamity and for a good outcome.',
  'Hadith', 'Tabarani', 'When facing any prolonged hardship or painful situation',
  'distress,patience,sabr,outcome,hardship,musibah',
  'Patience (sabr) in Islam is not passive resignation but active endurance with full trust in Allah. This dua asks for both: the strength to endure (sabr) and the assurance of a good end (husn al-''aqibah). The promise of "good outcome" is rooted in the Quranic verse: "And the good end is for the righteous." (Al-A''raf 7:128). Combining both asks in one prayer reflects Islamic wisdom — endure now and trust in what comes.',
  'Allah says in the Quran: "And give good tidings to the patient — those who, when afflicted with calamity, say: Indeed, to Allah we belong and to Him we shall return. Those are the ones upon whom are blessings from their Lord and mercy. And it is those who are rightly guided." (2:155-157). Combining this dua with inna lillahi after any hardship provides a complete spiritual toolkit for navigating trials.'
),

-- ══════════════════════════════════════
-- PRAYER & SALAH
-- ══════════════════════════════════════
(
  'Dua After Every Prayer', 'دعاء بعد كل صلاة',
  'prayer', 'Prayer & Salah', 'الصلاة والعبادة',
  'اللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
  'Allahumma antas-salam wa minkas-salam, tabarakta ya dhal-jalali wal-ikram',
  'O Allah, You are As-Salam (Peace), and from You is peace. Blessed are You, O Possessor of majesty and honor.',
  'Hadith', 'Muslim 591', 'Immediately after taslim (saying salam) at the end of every obligatory prayer',
  'prayer,salah,after-prayer,salam,peace,taslim',
  'The Prophet ﷺ made it his practice to say this immediately after taslim (the ending salam). Al-Salam is one of Allah''s 99 names, meaning the Perfect Peace — free of all deficiencies. By addressing Allah as As-Salam and recognizing that all peace flows from Him, the believer transitions from the intimate private connection of salah back into the world while still under the umbrella of divine peace.',
  'Thawban (RA) narrated: "When the Messenger of Allah ﷺ had finished his prayer he would seek forgiveness three times and say: Allahumma antas-salam..." (Muslim 591). Scholars recommend continuing with the three tasbih (33x subhanallah, 33x alhamdulillah, 33x allahu akbar) immediately after. Together these form the post-prayer adhkar that the Prophet ﷺ said erase sins "even if they were like the foam of the sea."'
),
(
  'Protection in Prayer — After Tashahud', 'التعوذ بعد التشهد',
  'prayer', 'Prayer & Salah', 'الصلاة والعبادة',
  'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنْ عَذَابِ الْقَبْرِ وَمِنْ عَذَابِ النَّارِ وَمِنْ فِتْنَةِ الْمَحْيَا وَالْمَمَاتِ وَمِنْ شَرِّ فِتْنَةِ الْمَسِيحِ الدَّجَّالِ',
  'Allahumma inni a''udhu bika min ''adhabill-qabr, wa min ''adhabin-nar, wa min fitnatil-mahya wal-mamat, wa min sharri fitnatil-masihid-dajjal',
  'O Allah, I seek refuge in You from the punishment of the grave, from the punishment of Hellfire, from the trials of life and death, and from the evil of the trial of the false messiah.',
  'Hadith', 'Muslim 588', 'After the final tashahud and before taslim in every prayer — the Prophet ﷺ commanded this',
  'prayer,salah,grave,protection,dajjal,trials,tashahud',
  'The Prophet ﷺ commanded the companions to seek refuge from four great trials in every prayer: the punishment of the grave (which begins immediately after death), the punishment of Hellfire (the greatest fear), the trials of life and death (fitnahs of this dunya), and the Dajjal (the greatest fitna in human history). The Prophet ﷺ warned repeatedly about the Dajjal — placing his trial in the same prayer as the grave and hellfire elevated its seriousness.',
  'Abu Hurairah (RA) narrated that the Prophet ﷺ said: "When any one of you has finished the last tashahud, he should seek refuge with Allah from four things: from the punishment of Hellfire, from the punishment of the grave, from the trials of life and death, and from the evil of the false messiah." (Muslim 588). This is wajib (necessary) according to some scholars, as the Prophet ﷺ used the command form "let him seek refuge."'
),
(
  'Entering the Masjid', 'دعاء دخول المسجد',
  'prayer', 'Prayer & Salah', 'الصلاة والعبادة',
  'اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ',
  'Allahumma aftah li abwaba rahmatik',
  'O Allah, open for me the gates of Your mercy.',
  'Hadith', 'Muslim 713', 'Upon entering the mosque — step in with the right foot first',
  'prayer,masjid,mosque,mercy,entering,adhkar',
  'The Prophet ﷺ prescribed specific adhkar for entering and leaving the mosque, making the act of visiting the house of Allah a worship in itself. "Opening the gates of mercy" is a beautiful metaphor — the mosque is the earthly gate to Allah''s mercy, and this supplication asks that the spiritual gates be opened along with the physical ones. Step in with the right foot as Sunnah.',
  'This dua transforms every visit to the mosque into a conscious act of seeking Allah''s mercy. The Prophet ﷺ said about mosques: "The parts of land most beloved to Allah are the mosques." (Muslim 671). When leaving the mosque, the Sunnah is to say: "Allahumma inni as''aluka min fadlik" — asking for Allah''s bounty when re-entering the world, carrying the mosque''s blessing outward.'
),
(
  'After Wudu — Shahada with Istighfar', 'دعاء بعد الوضوء',
  'prayer', 'Prayer & Salah', 'الصلاة والعبادة',
  'أَشْهَدُ أَنْ لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ اللَّهُمَّ اجْعَلْنِي مِنَ التَّوَّابِينَ وَاجْعَلْنِي مِنَ الْمُتَطَهِّرِينَ',
  'Ashhadu an la ilaha illallahu wahdahu la sharika lahu, wa ashhadu anna Muhammadan ''abduhu wa rasuluh. Allahumma ja''alni minat-tawwabina waj''alni minal-mutatahhirin',
  'I testify that there is no god but Allah alone, without partner, and I testify that Muhammad is His servant and messenger. O Allah, make me of those who repent and make me of those who purify themselves.',
  'Hadith', 'Tirmidhi 55', 'Immediately after completing wudu (ablution)',
  'prayer,wudu,purification,shahada,tawbah,purity',
  'The Prophet ﷺ linked the completion of wudu — the physical purification — directly to the spiritual purification of the shahada and tawbah. This shows the inseparability of outer and inner purity in Islam. Wudu is not merely hygienic; it is a spiritual preparation for standing before Allah. The dua asks to be counted among the true repentant (tawwabun) and the truly pure (mutatahhirun).',
  'The Prophet ﷺ said: "Whoever performs wudu and does it well, then says [this dua], the eight gates of Paradise will be opened for him and he may enter through whichever gate he wishes." (Muslim 234, Tirmidhi 55). This is one of the most remarkable rewards for any single act of worship — eight gates of Paradise for wudu plus this dua. Scholars recommend memorizing this and saying it every time.'
),

-- ══════════════════════════════════════
-- FOOD & DRINK
-- ══════════════════════════════════════
(
  'Before Eating', 'قبل الطعام',
  'food-drink', 'Food & Drink', 'الطعام والشراب',
  'بِسْمِ اللَّهِ',
  'Bismillah',
  'In the name of Allah.',
  'Hadith', 'Bukhari 5376', 'Before starting to eat any food or drink — also say: Bismillah wa ''ala barakatillah (with Allah''s blessing)',
  'food,eating,bismillah,meal,drink',
  'The Prophet ﷺ instructed: "Mention Allah''s name, eat with your right hand, and eat from what is nearest to you." (Bukhari 5376). Saying bismillah before eating acknowledges that food is a gift from Allah, sanctifies the act of eating, and drives away the shaytan who otherwise partakes in the meal. The Prophet ﷺ taught that when one forgets to say it at the start, they should say "Bismillahi awwalahu wa akhirah" upon remembering.',
  'The shaytan is expelled from the meal when bismillah is said. The Prophet ﷺ said: "When a man enters his house and mentions Allah upon entering and upon eating, the shaytan says: You have no lodging tonight and no supper." (Muslim 2018). This simple act transforms eating from a mundane activity into worship. The Prophet ﷺ also recommended eating with the right hand and eating from what is directly in front of you — both are Sunnah.'
),
(
  'After Eating', 'بعد الطعام',
  'food-drink', 'Food & Drink', 'الطعام والشراب',
  'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنِي هَذَا وَرَزَقَنِيهِ مِنْ غَيْرِ حَوْلٍ مِنِّي وَلَا قُوَّةٍ',
  'Alhamdu lillahil-ladhi at''amani hadha wa razaqanihi min ghayri hawlin minni wa la quwwah',
  'Praise be to Allah who fed me this and provided it to me without any power or strength on my part.',
  'Hadith', 'Tirmidhi 3458', 'Upon finishing a meal — before rising from the table',
  'food,eating,gratitude,after-meal,rizq,provision',
  'After eating, Islam emphasizes hamd (praise) — recognizing that food is not a product of one''s own effort but a provision from Allah. The phrase "without any power or strength on my part" is a profound reminder that while humans work to earn a living, the actual sustenance is from Allah. Rain, soil, farmers, supply chains — all are under Allah''s command. This acknowledgement is the key to never taking food for granted.',
  'The Prophet ﷺ said: "Whoever eats food and then says [this dua], his previous sins will be forgiven." (Tirmidhi 3458). This places the act of gratitude for food on par with acts of worship — sins are forgiven through a heartfelt acknowledgement of Allah''s provision. It reflects the Quranic principle: "If you are grateful, I will certainly give you more." (Ibrahim 14:7).'
),
(
  'When Forgot to Say Bismillah at the Start', 'إذا نسي التسمية على الطعام',
  'food-drink', 'Food & Drink', 'الطعام والشراب',
  'بِسْمِ اللَّهِ أَوَّلَهُ وَآخِرَهُ',
  'Bismillahi awwalahu wa akhirah',
  'In the name of Allah at its beginning and its end.',
  'Hadith', 'Abu Dawud 3767', 'When you remember mid-meal that you forgot to say Bismillah before starting',
  'food,eating,bismillah,forgetfulness,meal',
  'Ayisha (RA) narrated that the Prophet ﷺ was eating with six companions when a Bedouin came and ate in two bites (i.e., very quickly and without bismillah). The Prophet ﷺ said: "The shaytan has been sharing his food because he did not say Allah''s name over it." He then taught this formula — that saying bismillah even mid-meal retroactively sanctifies the food and expels the shaytan.',
  'This dua demonstrates Allah''s mercy — even forgetfulness does not disqualify one from the blessings of bismillah entirely. The shaytan''s share is taken away upon remembrance. The Prophet ﷺ said: "Shaytan considers lawful any food over which Allah''s name was not mentioned." (Abu Dawud 3766). This dua restores the blessing and protection of the name of Allah over the meal.'
),

-- ══════════════════════════════════════
-- TRAVEL & JOURNEY
-- ══════════════════════════════════════
(
  'Dua When Boarding a Vehicle or Starting a Journey', 'دعاء ركوب السيارة والسفر',
  'travel', 'Travel & Journey', 'السفر والتنقل',
  'سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ وَإِنَّا إِلَى رَبِّنَا لَمُنقَلِبُونَ',
  'Subhanal-ladhi sakhkhara lana hadha wa ma kunna lahu muqrinin, wa inna ila rabbina lamunqalibun',
  'Glory be to the One who has subjected this to us, and we could not have achieved this ourselves. And indeed to our Lord we shall surely return.',
  'Quran', 'Az-Zukhruf 43:13-14', 'When boarding any vehicle — car, plane, boat, train — or beginning any journey',
  'quran,travel,vehicle,journey,tawakkul,gratitude',
  'This dua appears in the Quran in the context of Allah subduing (tashkhir) transportation for humanity. The Quran originally referenced camels and animals; the scholars unanimously agree it extends to all forms of transportation in every era — cars, planes, ships, trains, and beyond. The phrase "we could not have achieved this ourselves" acknowledges the miracle of technological subjugation — we did not create the laws of physics, fuel, or engineering principles that make transportation possible.',
  'The Prophet ﷺ used to recite this when mounting his camel for travel. (Tirmidhi 3446). The profound ending — "to our Lord we shall return" — turns every journey into a reminder of the ultimate journey: return to Allah. Scholars say this dua has a remarkable ability to instill calm and tawakkul in the traveler, countering the anxiety that often accompanies journeys, especially by air.'
),
(
  'Supplication for a Blessed Journey', 'دعاء الخروج للسفر',
  'travel', 'Travel & Journey', 'السفر والتنقل',
  'اللَّهُمَّ إِنَّا نَسْأَلُكَ فِي سَفَرِنَا هَذَا الْبِرَّ وَالتَّقْوَى وَمِنَ الْعَمَلِ مَا تَرْضَى اللَّهُمَّ هَوِّنْ عَلَيْنَا سَفَرَنَا هَذَا وَاطْوِ عَنَّا بُعْدَهُ',
  'Allahumma inna nas''aluka fi safarina hadhal-birra wat-taqwa, wa minal-''amali ma tarda. Allahumma hawwin ''alayna safarana hadha watwi ''anna bu''dahu',
  'O Allah, we ask You in this journey for righteousness, piety, and deeds that please You. O Allah, make this journey easy for us and fold up for us its distance.',
  'Hadith', 'Muslim 1342', 'Before departing on any journey — the Prophet ﷺ said this when setting out',
  'travel,journey,piety,ease,distance,safety',
  'The Prophet ﷺ said this dua when departing on journeys, and it captures the Islamic spirit of travel — not merely physical movement but a continuation of one''s spiritual life. "Fold up the distance" is a beautiful metaphor asking Allah to make the journey feel shorter and easier than its physical length suggests — a recognition that perception of time and distance is itself in Allah''s hands.',
  'Muslim (1342) recorded that when the Prophet ﷺ departed on a journey he would say this dua. The combining of "birr" (righteousness) and "taqwa" (God-consciousness) as journey requests shows that Islamic travel is purposeful — even when traveling for leisure, the Muslim asks to remain on the path of virtue. This dua protects the traveler spiritually as well as physically.'
),
(
  'Returning from a Journey', 'دعاء العودة من السفر',
  'travel', 'Travel & Journey', 'السفر والتنقل',
  'آيِبُونَ تَائِبُونَ عَابِدُونَ لِرَبِّنَا حَامِدُونَ',
  'Ayibuna, ta''ibuna, ''abiduna, lirabbina hamidun',
  'We are returning, repenting, worshipping, and praising our Lord.',
  'Hadith', 'Bukhari 1797', 'Said by the Prophet ﷺ when returning from any journey',
  'travel,return,journey,praise,tawbah,worship',
  'When returning from any journey — including Hajj, Umrah, or any travel — the Prophet ﷺ would say these four descriptive words. The journey itself becomes a spiritual act: returning (ayibun) — physically returning home, but also returning to Allah; repenting (ta''ibun) — the journey provided time for reflection and any mistakes are repented; worshipping (''abidun) — the state of worship continues; praising (hamidun) — gratitude for a safe return.',
  'Anas ibn Malik (RA) reported that when the Prophet ﷺ returned from a journey, he would say this dua as he came near to Medina. (Bukhari 1797). After saying it, he would go to the mosque and perform two rak''ahs of prayer as thanks for safe return — a Sunnah prayer called "salat al-qudum" (prayer of arrival). The believer closes the journey as they began it — in gratitude and worship.'
),

-- ══════════════════════════════════════
-- KNOWLEDGE & WISDOM
-- ══════════════════════════════════════
(
  'Dua for Beneficial Knowledge', 'دعاء العلم النافع',
  'knowledge', 'Knowledge & Wisdom', 'العلم والحكمة',
  'اللَّهُمَّ انْفَعْنِي بِمَا عَلَّمْتَنِي وَعَلِّمْنِي مَا يَنْفَعُنِي وَزِدْنِي عِلْمًا',
  'Allahumman-fa''ni bima ''allamtani, wa ''allimni ma yanfa''uni, wa zidni ''ilma',
  'O Allah, make beneficial what You have taught me, teach me that which will benefit me, and increase me in knowledge.',
  'Hadith', 'Tirmidhi 3599', 'After every prayer, and before beginning any study session or class',
  'knowledge,learning,beneficial,ilm,increase,study',
  'This dua addresses three distinct aspects of knowledge: making existing knowledge beneficial, acquiring new beneficial knowledge, and increasing in knowledge overall. The key word is "naf'' " — benefit. Not all knowledge is beneficial; some knowledge puffs up pride without producing righteous action. The Prophet ﷺ specifically sought refuge from "knowledge that does not benefit" (Muslim 2722), showing that quality of knowledge matters more than quantity.',
  'The Prophet ﷺ used to say this after Fajr prayer. (Tirmidhi 3599 — Hasan). It is strongly recommended for students of every field — Islamic sciences, medicine, engineering, or any beneficial discipline. The Prophet ﷺ also said: "Seeking beneficial knowledge is an obligation upon every Muslim." (Ibn Majah 224). This dua ensures that the knowledge one seeks serves its highest purpose.'
),
(
  'Dua for a Good Provision and Accepted Deeds', 'دعاء الرزق الطيب والعمل المتقبل',
  'knowledge', 'Knowledge & Wisdom', 'العلم والحكمة',
  'اللَّهُمَّ إِنِّي أَسْأَلُكَ عِلْمًا نَافِعًا وَرِزْقًا طَيِّبًا وَعَمَلًا مُتَقَبَّلًا',
  'Allahumma inni as''aluka ''ilman nafi''an wa rizqan tayyiban wa ''amalan mutaqabbala',
  'O Allah, I ask You for beneficial knowledge, good provision, and accepted deeds.',
  'Hadith', 'Ibn Majah 925', 'After Fajr prayer — before speaking to anyone',
  'knowledge,rizq,provision,deeds,accepted,morning,fajr',
  'The Prophet ﷺ taught this dua specifically for after Fajr prayer, before speaking to anyone. The three requests form a perfect Islamic triad: knowledge (the foundation of right action), rizq tayyib (wholesome provision — pure in acquisition and use), and accepted deeds (''amal mutaqabbal — the hardest to achieve, as acceptance is only from Allah). Together they represent the Islamic ideal of a complete, spiritually grounded life.',
  'This is considered one of the most comprehensive short duas after Fajr. Ibn Majah (925) records it as a morning supplication. Scholars explain that "tayyib" rizq goes beyond halal — it means provision that is not only legally permissible but spiritually wholesome, free from doubtful sources and used in righteous ways. Starting the morning with these three prayers sets the spiritual intention for the entire day.'
),
(
  'Seeking Refuge from Useless Knowledge', 'الاستعاذة من العلم الذي لا ينفع',
  'knowledge', 'Knowledge & Wisdom', 'العلم والحكمة',
  'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنْ عِلْمٍ لَا يَنْفَعُ وَمِنْ قَلْبٍ لَا يَخْشَعُ وَمِنْ نَفْسٍ لَا تَشْبَعُ وَمِنْ دَعْوَةٍ لَا يُسْتَجَابُ لَهَا',
  'Allahumma inni a''udhu bika min ''ilmin la yanfa'', wa min qalbin la yakhsha'', wa min nafsin la tashba'', wa min da''watin la yustajabu laha',
  'O Allah, I seek refuge in You from knowledge that does not benefit, from a heart that does not feel awe, from a soul that is never satisfied, and from a supplication that is not answered.',
  'Hadith', 'Muslim 2722', 'After every prayer — especially for students and scholars',
  'knowledge,heart,soul,supplication,benefit,awe,khushoo',
  'This dua identifies four spiritual diseases: knowledge without benefit (often manifesting as arrogance or mere academic exercise), a hard heart without khushoo'' (awe, humility before Allah), a soul enslaved by desires that are never satisfied (nafs ammara), and duas that are not answered (due to heedlessness, haram income, or lack of sincerity). The Prophet ﷺ sought refuge from all four simultaneously.',
  'The Prophet ﷺ used to say this regularly after prayer. (Muslim 2722). Scholars consider this dua essential for seekers of knowledge because the greatest danger in religious study is accumulating knowledge without it touching the heart or improving character. "''Ilm la yanfa''" can lead to kibr (arrogance) — the deadliest spiritual disease. This dua is the antidote, asking Allah to keep knowledge transformative rather than merely informational.'
),

-- ══════════════════════════════════════
-- FAMILY & PARENTS
-- ══════════════════════════════════════
(
  'Dua for a Righteous Family', 'دعاء الذرية الصالحة من القرآن',
  'family', 'Family & Parents', 'الأسرة والوالدين',
  'رَبَّنَا هَبْ لَنَا مِنْ أَزْوَاجِنَا وَذُرِّيَّاتِنَا قُرَّةَ أَعْيُنٍ وَاجْعَلْنَا لِلْمُتَّقِينَ إِمَامًا',
  'Rabbana hab lana min azwajina wa dhurriyyatina qurrata a''yun waj''alna lil-muttaqina imama',
  'Our Lord, grant us from our spouses and offspring comfort of our eyes, and make us a leader for the righteous.',
  'Quran', 'Al-Furqan 25:74', 'For a blessed family life, righteous spouse, and children who are a source of joy',
  'quran,family,spouse,children,righteous,leader,qurrah,joy',
  'This dua is attributed in the Quran to the "Ibad ar-Rahman" — the servants of the Most Merciful, described across 15 verses of Surah Al-Furqan. These are the elite believers whose qualities Allah praises in the highest terms — and this is their family prayer. "Qurrat a''yun" (comfort/joy of the eyes) is one of the most beautiful phrases in Arabic for describing children and family who bring peace and happiness rather than worry and shame.',
  'Allah describes the people of jannah (paradise) as those who would say this dua. The request "make us a leader for the righteous" shows that the Islamic family ideal is not just personal happiness but communal impact — raising children who become righteous leaders in their communities. This dua is especially recommended for couples seeking a righteous marriage, those wanting to improve family dynamics, and parents wanting their children to lead good lives.'
),
(
  'Dua for Deceased Parents', 'دعاء المغفرة للوالدين المتوفين',
  'family', 'Family & Parents', 'الأسرة والوالدين',
  'رَبِّ اغْفِرْ لِي وَلِوَالِدَيَّ وَلِمَن دَخَلَ بَيْتِيَ مُؤْمِنًا وَلِلْمُؤْمِنِينَ وَالْمُؤْمِنَاتِ',
  'Rabbighfir li wa liwalidayya wa liman dakhala bayti mu''minan wa lil-mu''minina wal-mu''minat',
  'My Lord, forgive me and my parents and whoever enters my house as a believer, and forgive the believing men and believing women.',
  'Quran', 'Nuh 71:28', 'Praying for one''s parents (living or deceased) and all believers',
  'quran,parents,forgiveness,family,nuh,believers,deceased',
  'This is the dua of Prophet Nuh (Noah عليه السلام), who spent 950 years calling his people to Islam. Despite his extraordinary patience and dedication, his own son refused to believe and drowned in the flood. Yet Nuh''s prayer extends beyond his family to all believers who entered his house — a model of inclusive spiritual concern. This dua teaches that a parent''s prayer for their child should be nested within a prayer for all of humanity.',
  'The Prophet ﷺ said: "When a person dies, their deeds come to an end except for three: ongoing charity (sadaqah jariyah), knowledge that is benefited from, and a righteous child who prays for them." (Muslim 1631). Reciting this dua for one''s deceased parents is among the highest forms of filial piety (birrul-walidayn) and is believed to continue reaching them in the grave. It should be recited especially on Fridays.'
),
(
  'Dua for Gratitude to Parents', 'دعاء شكر الوالدين والعمل الصالح',
  'family', 'Family & Parents', 'الأسرة والوالدين',
  'رَبِّ أَوْزِعْنِي أَنْ أَشْكُرَ نِعْمَتَكَ الَّتِي أَنْعَمْتَ عَلَيَّ وَعَلَى وَالِدَيَّ وَأَنْ أَعْمَلَ صَالِحًا تَرْضَاهُ وَأَصْلِحْ لِي فِي ذُرِّيَّتِي إِنِّي تُبْتُ إِلَيْكَ وَإِنِّي مِنَ الْمُسْلِمِينَ',
  'Rabbi awzi''ni an ashkura ni''matakal-lati an''amta ''alayya wa ''ala walidayya wa an a''mala salihan tardahu wa aslih li fi dhurriyyati, inni tubtu ilayka wa inni minal-muslimin',
  'My Lord, enable me to be grateful for Your favor which You have bestowed upon me and upon my parents, and to do righteousness of which You will approve, and make righteous for me my offspring. Indeed, I have repented to You, and indeed, I am of the Muslims.',
  'Quran', 'Al-Ahqaf 46:15', 'Upon reaching 40 years of age — specifically mentioned in Quran at the age of maturity',
  'quran,gratitude,parents,children,offspring,maturity,40,tawbah',
  'This Quranic dua is specifically placed in the context of a person reaching the age of 40 — the age of full maturity described in the Quran as when "human strength reaches its peak." At 40, one is naturally positioned between their aging parents (whose sacrifices can now be fully appreciated) and their own growing children (whose future is a concern). This dua beautifully bridges both relationships with gratitude and prayer.',
  'Many scholars recommend making this dua a priority at the age of 40 and beyond. Abu Bakr as-Siddiq (RA) reportedly wept when this verse was revealed, recognizing its depth. The combination of gratitude for past blessings, prayer for present righteousness, and concern for future generations makes it a complete life-review prayer. It is also a dua of renewal and tawbah — ending with "I am of the Muslims" as a reaffirmation of commitment.'
),
(
  'Dua for Family and Offspring — Ismail''s Prayer', 'دعاء الذرية من دعاء إسماعيل',
  'family', 'Family & Parents', 'الأسرة والوالدين',
  'رَبِّ اجْعَلْنِي مُقِيمَ الصَّلَاةِ وَمِن ذُرِّيَّتِي رَبَّنَا وَتَقَبَّلْ دُعَاءِ رَبَّنَا اغْفِرْ لِي وَلِوَالِدَيَّ وَلِلْمُؤْمِنِينَ يَوْمَ يَقُومُ الْحِسَابُ',
  'Rabbij-''alni muqimas-salati wa min dhurriyyati rabbana wa taqabbal du''a. Rabbanaghfir li wa liwalidayya wa lil-mu''minina yawma yaqumul-hisab',
  'My Lord, make me an establisher of prayer and from my descendants. Our Lord, accept my supplication. Our Lord, forgive me and my parents and the believers on the Day when the account is established.',
  'Quran', 'Ibrahim 14:40-41', 'For establishing prayer in one''s family and seeking forgiveness on Judgment Day',
  'quran,prayer,parents,children,forgiveness,ibrahim,judgment',
  'Prophet Ibrahim (عليه السلام) made this comprehensive family dua at the end of a long supplication after building the Kaaba. It spans three generations: himself (establishing salah), his offspring (praying the same for them), and his parents (seeking their forgiveness on the Day of Judgment). This is one of the most cited duas about the legacy of prayer — Ibrahim''s prayer for his descendants is answered in every Muslim who prays today.',
  'This dua is especially recommended for parents who feel concerned about their children''s relationship with salah. Pairing it with regular prayers for children and setting an example of consistency in one''s own salah is the most complete application. The scholars note that Ibrahim''s request for his own salah before his children''s shows the Islamic principle: "Be the change you want to see in your family" — one cannot pray for righteous children while neglecting one''s own practice.');
