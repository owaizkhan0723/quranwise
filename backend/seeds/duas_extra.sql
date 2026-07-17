-- ─────────────────────────────────────────────────────────────────
-- QuranWise: Additional Duas — import AFTER duas.sql
-- Adds 55 more duas to reach 100+ total
-- ─────────────────────────────────────────────────────────────────

SET NAMES utf8mb4;

INSERT INTO duas (title, title_ar, category, category_name, category_name_ar, arabic, transliteration, english, source, source_ref, occasion, tags, origin, benefits) VALUES

-- ══════════════════════════════════════
-- MORNING & EVENING (4 new)
-- ══════════════════════════════════════
(
  'Protection from Harm — Bismillah Formula', 'بسم الله الذي لا يضر',
  'morning-evening', 'Morning & Evening', 'أذكار الصباح والمساء',
  'بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ',
  'Bismillahil-ladhi la yadurru ma''a ismihi shay''un fil-ardi wa la fis-sama''i wa huwas-sami''ul-''alim',
  'In the name of Allah, with whose name nothing in the earth or sky can cause harm, and He is the All-Hearing, the All-Knowing.',
  'Hadith', 'Abu Dawud 5088, Tirmidhi 3388',
  'Morning and evening — recite 3 times for complete protection throughout the day',
  'morning,evening,protection,bismillah,harm,safety,adhkar',
  'Uthman ibn Affan (RA) narrated that the Prophet ﷺ said: "No harm shall befall the servant who says this dua three times in the morning and evening." It was narrated that Uthman himself was once afflicted with something, and he remembered the time he had forgotten this adhkar — it became a lifelong practice for him thereafter.',
  'The Prophet ﷺ gave an absolute guarantee with this dua — it is one of the few adhkar where a specific promise of protection is stated. Scholars say "nothing in earth or sky" covers every possible source of harm: physical illness, evil eye, accidents, disasters, and supernatural harm. Reciting it three times each morning and evening is among the most important daily adhkar.'
),
(
  'Ayat al-Kursi — The Verse of the Throne', 'آية الكرسي',
  'morning-evening', 'Morning & Evening', 'أذكار الصباح والمساء',
  'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ لَهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ مَن ذَا الَّذِي يَشْفَعُ عِندَهُ إِلَّا بِإِذْنِهِ يَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ وَلَا يُحِيطُونَ بِشَيْءٍ مِّنْ عِلْمِهِ إِلَّا بِمَا شَاءَ وَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالْأَرْضَ وَلَا يَئُودُهُ حِفْظُهُمَا وَهُوَ الْعَلِيُّ الْعَظِيمُ',
  'Allahu la ilaha illa Huwal-Hayyul-Qayyum, la ta''khudhuhu sinatun wa la nawm, lahu ma fis-samawati wa ma fil-ard, man dhal-ladhi yashfa''u ''indahu illa bi''idhnih, ya''lamu ma bayna aydihim wa ma khalfahum, wa la yuhituna bishay''in min ''ilmihi illa bima sha'', wasi''a kursiyyuhus-samawati wal-ard, wa la ya''uduhu hifzuhuma, wa Huwal-''Aliyyul-''Azim',
  'Allah — there is no deity except Him, the Ever-Living, the Self-Sustaining. Neither drowsiness overtakes Him nor sleep. To Him belongs whatever is in the heavens and whatever is on the earth. Who is it that can intercede with Him except by His permission? He knows what is before them and what will be after them, and they do not encompass a thing of His knowledge except for what He wills. His Kursi extends over the heavens and the earth, and their preservation tires Him not. And He is the Most High, the Most Great.',
  'Quran', 'Al-Baqarah 2:255',
  'After every obligatory prayer, and before sleeping — recite once',
  'quran,morning,evening,sleep,protection,kursi,throne,adhkar,prayer',
  'The Prophet ﷺ said this is the greatest verse in the Quran. It was revealed in Medina and immediately Satan came to the Prophet ﷺ in the form of a man and tried to steal food — when confronted, he taught the Prophet the power of Ayat al-Kursi as a condition for release. It contains ten divine attributes of Allah, making it the most concentrated theological statement in the Quran.',
  'The Prophet ﷺ said: "Whoever recites Ayat al-Kursi after every obligatory prayer, nothing will prevent him from entering Paradise except death." (Nasai — Sahih). He also said: "Whoever recites it when going to sleep, Allah will appoint a guardian over him and Satan will not come near him until morning." (Bukhari). It is perhaps the single most rewarding verse to memorize and recite daily.'
),
(
  'La Ilaha Illallah — The Morning Tahlil', 'لا إله إلا الله وحده',
  'morning-evening', 'Morning & Evening', 'أذكار الصباح والمساء',
  'لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ',
  'La ilaha illallahu wahdahu la sharika lah, lahul-mulku wa lahul-hamd, wa huwa ''ala kulli shay''in qadir',
  'There is no deity except Allah, alone without partner. To Him belongs the dominion and to Him belongs all praise, and He is over all things competent.',
  'Hadith', 'Bukhari 3293, Muslim 2691',
  'Say 10 times every morning after Fajr, and 10 times every evening after Maghrib',
  'morning,evening,tahlil,tawhid,tasbih,adhkar,dhikr',
  'The Prophet ﷺ said that whoever says this ten times in the morning receives the reward of freeing ten slaves from the lineage of Ismail, has ten good deeds written for him, ten sins erased, and is protected from Satan for that day. The same reward applies in the evening. This single formula combines the testimony of tawhid with three divine attributes in one breath.',
  'The Prophet ﷺ said: "Whoever says this ten times in the morning has the reward equivalent to freeing four slaves, and is given ten good deeds, and ten bad deeds are erased, and he is elevated ten ranks, and is protected from Satan until the evening." (Muslim 2693). Abu Hurairah (RA) used to specifically teach this to his students as the most rewarding short morning dhikr.'
),
(
  'Reciting the Three Quls — Morning and Evening', 'قراءة المعوذتين والإخلاص',
  'morning-evening', 'Morning & Evening', 'أذكار الصباح والمساء',
  'قُلْ هُوَ اللَّهُ أَحَدٌ ۝ اللَّهُ الصَّمَدُ ۝ لَمْ يَلِدْ وَلَمْ يُولَدْ ۝ وَلَمْ يَكُن لَّهُ كُفُوًا أَحَدٌ',
  'Qul Huwallahu Ahad. Allahus-Samad. Lam yalid wa lam yulad. Wa lam yakun lahu kufuwan ahad',
  'Say: He is Allah, the One. Allah, the Eternal. He neither begets nor was born. And there is none comparable to Him. [Followed by Al-Falaq and An-Nas]',
  'Hadith', 'Abu Dawud 5082, Tirmidhi 3575',
  'Recite Surah Al-Ikhlas, Al-Falaq, and An-Nas three times each every morning and evening',
  'morning,evening,three-quls,ikhlas,falaq,nas,protection,ruqyah,adhkar',
  'Uqbah ibn Amir (RA) reported that the Prophet ﷺ said: "Recite the three Quls — they are sufficient for you against everything." He instructed Uqbah to recite these after every prayer. In the morning and evening routine, they are recited three times each, then blown into the palms which are then wiped over the body as a ruqyah. This practice combines divine protection from polytheism (Ikhlas), external evil (Falaq), and internal whispers (Nas).',
  'The Prophet ﷺ told A''isha (RA): "When you lie down for sleep, recite these three surahs, blow into your palms, and wipe your entire body — starting with your head, face, and the front of your body — three times." (Bukhari 5017). Al-Ikhlas equals one-third of the Quran in reward. Together the three surahs are called "the Mu''awwidhat" — the ones that provide refuge — and are among the most powerful daily protection.'
),

-- ══════════════════════════════════════
-- QURANIC DUAS (5 new)
-- ══════════════════════════════════════
(
  'Dua of Prophet Ayyub — Relief from Suffering', 'دعاء أيوب عليه السلام',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'أَنِّي مَسَّنِيَ الضُّرُّ وَأَنتَ أَرْحَمُ الرَّاحِمِينَ',
  'Anni massaniya d-durru wa anta arhamur-rahimin',
  'Indeed, adversity has touched me, and You are the Most Merciful of the merciful.',
  'Quran', 'Al-Anbiya 21:83',
  'When facing prolonged illness, chronic pain, or suffering that seems unending',
  'quran,ayyub,illness,suffering,patience,mercy,hardship',
  'Prophet Ayyub (عليه السلام) was afflicted with severe illness for 18 years — losing his health, wealth, and many of his children. Despite this, he remained patient and grateful. When he finally turned to Allah with this simple, humble plea — not even demanding removal of the affliction, just acknowledging suffering and Allah''s mercy — Allah answered immediately and restored everything.',
  'Allah answered Ayyub''s dua instantly: "So We responded to him and removed what afflicted him of adversity. And We restored his family to him and the like thereof with them as mercy from Us." (Al-Anbiya 21:84). This dua teaches that the most powerful prayer in suffering is not elaborate — it is simply honest acknowledgement of pain and recognition of Allah''s infinite mercy.'
),
(
  'Dua for Patience in Battle — People of Faith', 'دعاء الثبات في مواجهة العدو',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'رَبَّنَا أَفْرِغْ عَلَيْنَا صَبْرًا وَثَبِّتْ أَقْدَامَنَا وَانصُرْنَا عَلَى الْقَوْمِ الْكَافِرِينَ',
  'Rabbana afrigh ''alayna sabran wa thabbit aqdamana wansurna ''alal-qawmil-kafirin',
  'Our Lord, pour upon us patience and plant firmly our feet and give us victory over the disbelieving people.',
  'Quran', 'Al-Baqarah 2:250',
  'When facing any overwhelming challenge, confrontation, or situation requiring courage and steadfastness',
  'quran,patience,steadfastness,victory,courage,battle,rabbana',
  'This dua was said by the companions of Prophet Dawud (David عليه السلام) when they faced Jalut (Goliath) and his vastly superior army. They were a small, poorly-equipped force confronting the greatest military power of their age. Rather than retreat or despair, they turned to Allah with this three-part prayer: patience (sabr), steadfastness of feet, and ultimate victory.',
  'Allah answered their dua — Dawud slew Jalut and his forces were routed, becoming the most famous underdog victory in Quranic history. The three requests in this dua represent the complete spiritual toolkit for any overwhelming challenge: inner endurance (patience), outer resolve (planted feet), and divine assistance (victory). Recite this when facing any situation that feels impossible.'
),
(
  'End of Al-Baqarah — Comprehensive Dua', 'دعاء خاتمة البقرة',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'رَبَّنَا لَا تُؤَاخِذْنَا إِن نَّسِينَا أَوْ أَخْطَأْنَا رَبَّنَا وَلَا تَحْمِلْ عَلَيْنَا إِصْرًا كَمَا حَمَلْتَهُ عَلَى الَّذِينَ مِن قَبْلِنَا رَبَّنَا وَلَا تُحَمِّلْنَا مَا لَا طَاقَةَ لَنَا بِهِ وَاعْفُ عَنَّا وَاغْفِرْ لَنَا وَارْحَمْنَا أَنتَ مَوْلَانَا فَانصُرْنَا عَلَى الْقَوْمِ الْكَافِرِينَ',
  'Rabbana la tu''akhidhna in nasina aw akhta''na, rabbana wa la tahmil ''alayna isran kama hamaltahu ''alal-ladhina min qablina, rabbana wa la tuhammilna ma la taqata lana bih, wa''fu ''anna waghfir lana warhamna, anta mawlana fansurna ''alal-qawmil-kafirin',
  'Our Lord, do not impose blame upon us if we have forgotten or erred. Our Lord, lay not upon us a burden like that which You laid upon those before us. Our Lord, lay not upon us that which we have no ability to bear. Pardon us, forgive us, have mercy upon us. You are our Protector, so give us victory over the disbelieving people.',
  'Quran', 'Al-Baqarah 2:286',
  'Recite nightly — the Prophet ﷺ specifically commanded reciting the last two verses of Baqarah every night',
  'quran,rabbana,forgiveness,mercy,burden,protection,baqarah,night',
  'The Prophet ﷺ said: "Whoever recites the last two verses of Surah Al-Baqarah at night, they will suffice him." (Bukhari 5009). When these verses were revealed, Jibril brought them and the Prophet ﷺ was told: "You have been given two lights that were not given to any prophet before you — the Opening of the Book (Al-Fatihah) and the last verses of Al-Baqarah." Every word of the believer''s prayer was answered with "Amin" by Allah at the moment of revelation.',
  'The Prophet ﷺ guaranteed that these verses "will suffice" the believer who recites them at night — scholars interpret this as protection from harm and sufficiency in one''s needs. This closing dua of the longest surah covers every aspect of the believer''s relationship with Allah: acknowledgement of human fallibility, request for lightened burdens, and asking for pardon, forgiveness, mercy, and support.'
),
(
  'Dua of Prophet Sulayman — Gratitude and Righteous Deeds', 'دعاء سليمان للشكر والعمل الصالح',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'رَبِّ أَوْزِعْنِي أَنْ أَشْكُرَ نِعْمَتَكَ الَّتِي أَنْعَمْتَ عَلَيَّ وَعَلَى وَالِدَيَّ وَأَنْ أَعْمَلَ صَالِحًا تَرْضَاهُ وَأَدْخِلْنِي بِرَحْمَتِكَ فِي عِبَادِكَ الصَّالِحِينَ',
  'Rabbi awzi''ni an ashkura ni''matakal-lati an''amta ''alayya wa ''ala walidayya wa an a''mala salihan tardahu wa adkhilni birahmatika fi ''ibadikash-salihin',
  'My Lord, enable me to be grateful for Your favor which You have bestowed upon me and upon my parents, and to do righteousness of which You approve, and admit me by Your mercy into the ranks of Your righteous servants.',
  'Quran', 'An-Naml 27:19',
  'When receiving a blessing — wealth, success, good news, or any favor — as an act of gratitude',
  'quran,sulayman,gratitude,righteous,mercy,blessings,parents,deeds',
  'Prophet Sulayman (عليه السلام) — who had been blessed with kingship, prophethood, control over jinn and animals, and the ability to understand the speech of birds — made this dua when he heard an ant warn her colony about his approaching army. Despite his extraordinary power and wisdom, his immediate response to this small moment was gratitude to Allah.',
  'Sulayman''s dua beautifully combines three requests: gratitude for past blessings (on himself and his parents), righteous deeds going forward, and ultimately admission into the ranks of Allah''s righteous servants in the akhirah. The combination reflects the complete circle of Islamic purpose — from receiving blessings, to acting on them righteously, to the final goal of being counted among the salihin (righteous).'
),
(
  'Dua of Ibrahim — For a Safe City and Blessed Provision', 'دعاء إبراهيم لبلد الأمين',
  'quran-duas', 'Quranic Duas', 'أدعية القرآن الكريم',
  'رَبِّ اجْعَلْ هَٰذَا بَلَدًا آمِنًا وَارْزُقْ أَهْلَهُ مِنَ الثَّمَرَاتِ مَنْ آمَنَ مِنْهُم بِاللَّهِ وَالْيَوْمِ الْآخِرِ',
  'Rabbij-''al hadha baladan aminan warzuq ahlahu minat-thamarati man amana minhum billahi wal-yawmil-akhir',
  'My Lord, make this a secure city and provide its people with fruits — whoever of them believes in Allah and the Last Day.',
  'Quran', 'Al-Baqarah 2:126',
  'Dua for one''s city, homeland, family, or community — for safety and blessed provision',
  'quran,ibrahim,city,safety,provision,homeland,community,blessings',
  'Prophet Ibrahim (عليه السلام) made this dua after building the Kaaba in Mecca — a barren, waterless valley with no vegetation. He was praying for the impossible: that a city would thrive in this desolate place. Allah answered so completely that Mecca became the most visited, most beloved city on earth, and Zamzam water flowed from beneath the feet of his infant son Ismail.',
  'Ibrahim''s dua is a model for any parent, leader, or believer who cares about their community''s wellbeing. It is especially powerful to recite when praying for one''s neighborhood, city, or country — asking for both spiritual safety (iman) and material provision (thamarah — fruits/sustenance). Scholars recommend this dua for those living in troubled cities or regions.'
),

-- ══════════════════════════════════════
-- PROTECTION & SAFETY (5 new)
-- ══════════════════════════════════════
(
  'When Entering the Home', 'دعاء دخول البيت',
  'protection', 'Protection & Safety', 'الحماية والأمان',
  'اللَّهُمَّ إِنِّي أَسْأَلُكَ خَيْرَ الْمَوْلِجِ وَخَيْرَ الْمَخْرَجِ بِسْمِ اللَّهِ وَلَجْنَا وَبِسْمِ اللَّهِ خَرَجْنَا وَعَلَى اللَّهِ رَبِّنَا تَوَكَّلْنَا',
  'Allahumma inni as''aluka khayral-mawliji wa khayral-makhraji, bismillahi walajnaa wa bismillahi kharajnaa, wa ''alallahi rabbinaa tawakkalna',
  'O Allah, I ask You for the good of this entrance and the good of this exit. In the name of Allah we enter, in the name of Allah we exit, and upon Allah our Lord we rely.',
  'Hadith', 'Abu Dawud 5096',
  'When entering your home — say salam to your family and remember Allah upon crossing the threshold',
  'protection,home,entering,bismillah,tawakkul,family,house',
  'The Prophet ﷺ instructed that upon entering the home one should say salam (greeting of peace) — even if no one is present, as angels respond — and mention Allah''s name. He said: "When a man enters his home and mentions Allah on entering and on eating, the Shaytan says: You have no lodging tonight and no supper here." The home is a sanctuary and this dua seals it with divine protection.',
  'The Prophet ﷺ said that saying bismillah and making dhikr upon entering the home drives away the shaytan and protects the household throughout the night. (Muslim 2018). Scholars note that the home where Allah is remembered becomes a place of peace and barakah (blessing), while the home where Allah is forgotten becomes a place of shaytan''s presence and family discord. This dua begins the home''s day and night in His name.'
),
(
  'When Leaving the Home', 'دعاء الخروج من البيت',
  'protection', 'Protection & Safety', 'الحماية والأمان',
  'بِسْمِ اللَّهِ تَوَكَّلْتُ عَلَى اللَّهِ وَلَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ',
  'Bismillahi, tawakkaltu ''alallahi, wa la hawla wa la quwwata illa billah',
  'In the name of Allah, I rely upon Allah, and there is no power or strength except with Allah.',
  'Hadith', 'Abu Dawud 5095, Tirmidhi 3426',
  'Every time you leave your home — step out with the right foot',
  'protection,leaving-home,bismillah,tawakkul,hawl,house,journey',
  'The Prophet ﷺ said that when one leaves the home saying this, it is said to them: "You have been guided, protected, and taken care of." The shaytan then withdraws from them, and another shaytan says: "How can you get to someone who has been guided, protected, and taken care of?" It is one of the shortest and most complete protective formulas in the Sunnah.',
  'Anas ibn Malik (RA) reported that the Prophet ﷺ said: "When a man goes out of his house and says this, it is said to him: You are guided, defended, and protected. The shaytans move away from him and another shaytan says to the first: What can you do with a man who has been guided, defended, and protected?" (Abu Dawud 5095 — Sahih). Every believer should memorize this short dua.'
),
(
  'Seeking Refuge in Allah''s Words at Every Stop', 'التعوذ عند النزول بمكان',
  'protection', 'Protection & Safety', 'الحماية والأمان',
  'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ',
  'A''udhu bikalimatillahit-tammati min sharri ma khalaq',
  'I seek refuge in the perfect words of Allah from the evil of what He has created.',
  'Hadith', 'Muslim 2708',
  'Say 3 times when stopping or settling in any place — hotel, campsite, rest stop, new city',
  'protection,travel,place,evil,harm,arriving,creatures',
  'This dua is specifically prescribed for arriving at any new location. The Prophet ﷺ said: "Whoever alights at a stopping place and says this three times will not be harmed by anything until he leaves that place." Early scholars of hadith report that companions tested this and found complete protection, including from snakebites and scorpion stings when said directly over the afflicted area.',
  'Muslim (2708) and Tirmidhi both record this with a strong chain. The phrase "perfect words of Allah" refers to His divine speech — the Quran and all divine revelation — which is free of any deficiency and therefore a perfect shield. This dua is especially recommended when traveling to unfamiliar places, camping outdoors, or staying in hotels and lodgings.'
),
(
  'Protection at the Time of Anger', 'التعوذ عند الغضب',
  'protection', 'Protection & Safety', 'الحماية والأمان',
  'أَعُوذُ بِاللَّهِ مِنَ الشَّيْطَانِ الرَّجِيمِ',
  'A''udhu billahi minash-shaytanir-rajim',
  'I seek refuge in Allah from Satan, the accursed.',
  'Hadith', 'Bukhari 3282, Muslim 2610',
  'When feeling angry, or when seeing something that triggers anger — say immediately',
  'protection,anger,shaytan,refuge,ghadab,emotion',
  'When two men quarreled violently in the presence of the Prophet ﷺ, his companions said they had never seen anyone''s face become so red from anger. The Prophet ﷺ said: "I know a word which, if he said it, his anger would leave him. If he said ''I seek refuge in Allah from Satan,'' his anger would subside." This dua is the prescribed antidote for one of the most destructive human states.',
  'The Prophet ﷺ said: "When one of you becomes angry while standing, let him sit down. If the anger goes away, good. If not, let him lie down." And he prescribed this dua as the first and most important step. Abu Dawud records that a man came to the Prophet ﷺ asking for advice — the Prophet ﷺ said three times: "Do not get angry." For those who do become angry, this dua is the first line of defense.'
),
(
  'Protection from the Trial of the False Messiah', 'الاستعاذة من فتنة الدجال',
  'protection', 'Protection & Safety', 'الحماية والأمان',
  'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنْ فِتْنَةِ الْمَسِيحِ الدَّجَّالِ',
  'Allahumma inni a''udhu bika min fitnatil-masihid-dajjal',
  'O Allah, I seek refuge in You from the trial of the False Messiah (al-Dajjal).',
  'Hadith', 'Bukhari 6616, Muslim 588',
  'Recite in the final tashahud of every prayer, and frequently as a general dua',
  'protection,dajjal,trial,prayer,tashahud,fitnah,end-times',
  'The Prophet ﷺ warned about the Dajjal more than any other single threat, saying: "There has not been a prophet between Adam and me except that he warned his people about the one-eyed liar." He described the Dajjal as the greatest fitnah humanity will ever face. He specifically commanded seeking refuge from this trial in every prayer — the only specific threat named in the obligatory tashahud supplication.',
  'The Prophet ﷺ said: "Seek refuge in Allah from the four trials: the punishment of Hellfire, the punishment of the grave, the trials of life and death, and the evil of the trial of the False Messiah." (Muslim 588). Memorizing the first ten verses of Surah Al-Kahf alongside this dua provides the complete Prophetic toolkit for protection from the Dajjal''s fitnah, according to multiple sahih hadith.'
),

-- ══════════════════════════════════════
-- FORGIVENESS & REPENTANCE (4 new)
-- ══════════════════════════════════════
(
  'Simple Istighfar — Seventy Times a Day', 'الاستغفار اليومي',
  'forgiveness', 'Forgiveness & Repentance', 'الاستغفار والتوبة',
  'أَسْتَغْفِرُ اللَّهَ',
  'Astaghfirullah',
  'I seek forgiveness from Allah.',
  'Hadith', 'Bukhari 6307, Muslim 2702',
  'Throughout the day — the Prophet ﷺ said he sought forgiveness 70-100 times daily despite being sinless',
  'forgiveness,istighfar,daily,dhikr,simple,tawbah',
  'The Prophet ﷺ — who was sinless and guaranteed Paradise — said: "By Allah, I seek forgiveness from Allah and turn to Him in repentance more than seventy times each day." (Bukhari 6307). If the sinless Prophet ﷺ sought forgiveness this frequently, it shows that istighfar is not merely about sin — it is about continuous connection to Allah, acknowledging human imperfection, and inviting divine blessings.',
  'Ibn al-Qayyim wrote that istighfar opens doors of rizq (provision), lifts sadness, solves problems, and brings ease in difficulties — citing multiple Quranic verses where Allah promises benefit to those who seek forgiveness. The Prophet ﷺ also said: "Whoever makes istighfar regularly, Allah will make for him a way out of every distress, relief from every difficulty, and will provide for him from where he did not expect." (Abu Dawud 1518 — Sahih).'
),
(
  'Dua for Laylat al-Qadr — Night of Power', 'دعاء ليلة القدر',
  'forgiveness', 'Forgiveness & Repentance', 'الاستغفار والتوبة',
  'اللَّهُمَّ إِنَّكَ عَفُوٌّ تُحِبُّ الْعَفْوَ فَاعْفُ عَنِّي',
  'Allahumma innaka ''afuwwun tuhibbul-''afwa fa''fu ''anni',
  'O Allah, indeed You are Pardoning, You love to pardon, so pardon me.',
  'Hadith', 'Tirmidhi 3513, Ibn Majah 3850',
  'The specific dua for Laylat al-Qadr — recite throughout the last ten nights of Ramadan',
  'forgiveness,laylat-qadr,ramadan,pardoning,afuw,night,tawbah',
  'A''isha (RA) asked the Prophet ﷺ: "If I know which night is Laylat al-Qadr, what should I say?" He responded with this specific dua. The name of Allah used here — Al-''Afuw (the Pardoning) — is distinct from Al-Ghafur (the Forgiving). Al-Ghafur covers and conceals sins; Al-''Afuw completely erases and obliterates them, as though they never occurred. Asking for ''afw on Laylat al-Qadr means asking for complete erasure of all sins.',
  'This is the only specific dua the Prophet ﷺ prescribed for Laylat al-Qadr — the night better than a thousand months (83+ years) of worship. Scholars teach that this dua should be repeated throughout each of the last ten nights of Ramadan, since the night can fall on any of them. Its brevity makes it easy to repeat, and its meaning — complete pardon — makes it the most fitting request on the most powerful night of the year.'
),
(
  'Dua of Prophet Musa — Seeking Forgiveness for Himself', 'دعاء موسى عليه السلام للمغفرة',
  'forgiveness', 'Forgiveness & Repentance', 'الاستغفار والتوبة',
  'رَبِّ إِنِّي ظَلَمْتُ نَفْسِي فَاغْفِرْ لِي',
  'Rabbi inni zalamtu nafsi faghfir li',
  'My Lord, indeed I have wronged myself, so forgive me.',
  'Quran', 'Al-Qasas 28:16',
  'Immediately after any mistake or sin — the shortest and most direct tawbah',
  'quran,forgiveness,musa,tawbah,sin,self,repentance',
  'Prophet Musa (عليه السلام) said this after accidentally striking a man who then died. He was not celebrating wrongdoing — he was expressing genuine remorse and acknowledging personal accountability ("I wronged myself"). The dua is notable for its complete absence of excuses, deflection, or justification. It is pure, direct acknowledgement of fault combined with immediate appeal to Allah''s forgiveness.',
  'Allah responded: "So He forgave him." (Al-Qasas 28:16). This is one of the shortest duas in the Quran yet carries the weight of a complete tawbah — it has the three essential elements: acknowledgement of wrong, attribution to oneself (not blaming others), and seeking forgiveness from Allah directly. Scholars recommend saying this immediately when one realizes one has sinned, before the heart hardens.'
),
(
  'Dua for Forgiveness of All Believers', 'دعاء المغفرة للمؤمنين جميعاً',
  'forgiveness', 'Forgiveness & Repentance', 'الاستغفار والتوبة',
  'رَبَّنَا اغْفِرْ لَنَا وَلِإِخْوَانِنَا الَّذِينَ سَبَقُونَا بِالْإِيمَانِ وَلَا تَجْعَلْ فِي قُلُوبِنَا غِلًّا لِّلَّذِينَ آمَنُوا رَبَّنَا إِنَّكَ رَءُوفٌ رَّحِيمٌ',
  'Rabbana ighfir lana wa li''ikhwaninal-ladhina sabaquna bil-iman wa la taj''al fi qulubina ghillal-lilladhina amanu, rabbana innaka ra''ufur-rahim',
  'Our Lord, forgive us and our brothers who preceded us in faith and put not in our hearts any resentment toward those who have believed. Our Lord, indeed You are Kind and Merciful.',
  'Quran', 'Al-Hashr 59:10',
  'For seeking forgiveness for oneself AND all Muslims — living and deceased',
  'quran,forgiveness,believers,ummah,resentment,brotherhood,rabbana',
  'This Quranic dua is from the third generation described in Surah Al-Hashr who came after the Muhajirun (emigrants) and Ansar (helpers) — later Muslims who recognized the right of their predecessors and prayed for them. It is a dua that transcends time: asking forgiveness for those who came before us in faith, removing any resentment toward fellow believers, and demonstrating that the Islamic community extends across generations.',
  'This dua carries a special bonus: by praying for other Muslims, the angels say "Amin, and for you the same." The Prophet ﷺ said: "No Muslim calls upon Allah for his brother in his absence except that the angel says: And for you the same." (Muslim 2732). Scholars especially recommend this dua on Fridays, when visiting graveyards, and during the last third of the night when duas are most accepted.'
),

-- ══════════════════════════════════════
-- DISTRESS & HARDSHIP (3 new)
-- ══════════════════════════════════════
(
  'La Hawla wa La Quwwata — The Treasure of Paradise', 'لا حول ولا قوة إلا بالله',
  'distress', 'Distress & Hardship', 'الكرب والشدة',
  'لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ',
  'La hawla wa la quwwata illa billah',
  'There is no power and no strength except with Allah.',
  'Hadith', 'Bukhari 4205, Muslim 2704',
  'Whenever feeling powerless, overwhelmed, or unable to face something — say immediately',
  'distress,hardship,power,strength,tawakkul,treasure,paradise',
  'The Prophet ﷺ called this phrase "a treasure from the treasures of Paradise." Abu Musa al-Ash''ari (RA) reported that when the Prophet ﷺ was leading an expedition and they were climbing a valley, the people raised their voices loudly in dhikr. The Prophet ﷺ said: "Be gentle on yourselves — you are not calling on one who is deaf or absent. You are calling on the All-Hearing, the All-Seeing who is closer to you than your camel''s neck." He then taught them this phrase.',
  'The Prophet ﷺ said to Abu Musa (RA): "Shall I not point you to one of the treasures of Paradise? Say: La hawla wa la quwwata illa billah." (Bukhari 4205). This declaration strips away all pretense of self-sufficiency — acknowledging that every capability, movement, and strength humans have is granted by Allah, not self-generated. It is the most concentrated expression of tawakkul (reliance on Allah) possible.'
),
(
  'Salat al-Istikharah — Dua for Seeking Guidance in Decisions', 'دعاء صلاة الاستخارة',
  'distress', 'Distress & Hardship', 'الكرب والشدة',
  'اللَّهُمَّ إِنِّي أَسْتَخِيرُكَ بِعِلْمِكَ وَأَسْتَقْدِرُكَ بِقُدْرَتِكَ وَأَسْأَلُكَ مِنْ فَضْلِكَ الْعَظِيمِ فَإِنَّكَ تَقْدِرُ وَلَا أَقْدِرُ وَتَعْلَمُ وَلَا أَعْلَمُ وَأَنتَ عَلَّامُ الْغُيُوبِ اللَّهُمَّ إِنْ كُنتَ تَعْلَمُ أَنَّ هَذَا الأَمْرَ خَيْرٌ لِي فِي دِينِي وَمَعَاشِي وَعَاقِبَةِ أَمْرِي فَاقْدُرْهُ لِي وَيَسِّرْهُ لِي ثُمَّ بَارِكْ لِي فِيهِ وَإِنْ كُنتَ تَعْلَمُ أَنَّ هَذَا الأَمْرَ شَرٌّ لِي فِي دِينِي وَمَعَاشِي وَعَاقِبَةِ أَمْرِي فَاصْرِفْهُ عَنِّي وَاصْرِفْنِي عَنْهُ وَاقْدُرْ لِي الْخَيْرَ حَيْثُ كَانَ ثُمَّ أَرْضِنِي بِهِ',
  'Allahumma inni astakhiruka bi''ilmika wa astaqdiruka biqudratika wa as''aluka min fadlikal-''azim, fa innaka taqdiru wa la aqdiru wa ta''lamu wa la a''lamu wa anta ''allamul-ghuyub. Allahumma in kunta ta''lamu anna hadhal-amra khayrun li fi dini wa ma''ashi wa ''aqibati amri faqdurhuli wa yassirhu li thumma barik li fih, wa in kunta ta''lamu anna hadhal-amra sharrun li fi dini wa ma''ashi wa ''aqibati amri fasrifhu ''anni wasrifni ''anhu waqdur liyal-khayra haythu kana thumma ardini bih',
  'O Allah, I seek the counsel of Your knowledge, and I seek the help of Your power, and I ask for Your great bounty. You have power, I have none. And You know, I know not. You are the Knower of hidden things. O Allah, if in Your knowledge this matter is good for me in my religion, my livelihood, and my affairs — then ordain it for me, make it easy for me, and bless me in it. And if in Your knowledge this matter is bad for me — then turn it away from me and turn me away from it, and ordain for me good wherever it may be, then make me pleased with it.',
  'Hadith', 'Bukhari 1166',
  'After performing 2 rak''ah prayer (non-obligatory), say this dua mentioning the specific decision in mind',
  'distress,decision,guidance,istikharah,choice,prayer,future',
  'Jabir ibn Abdillah (RA) said: "The Prophet ﷺ used to teach us Al-Istikharah for all matters just as he used to teach us a surah of the Quran." This dua is recited after two rak''ah prayer for any significant decision — job, marriage, travel, business — then the matter is left to Allah. Signs of Allah''s guidance come through facilitation of the path (yusra) or obstacles that prevent it (''usr).',
  'This is one of the most practically useful duas in the Sunnah, addressing one of life''s most universal challenges: making good decisions. The Prophet ﷺ taught it for ALL important matters (kullu amr). Scholars clarify that you don''t need to see a dream — after the istikharah, whichever path Allah makes easy is the answer. The key word is "ardini bih" — then make me pleased with it — teaching that the ultimate goal is to accept Allah''s choice.'
),
(
  'Dua When Startled or Frightened', 'دعاء الخوف والفزع',
  'distress', 'Distress & Hardship', 'الكرب والشدة',
  'لَا إِلَهَ إِلَّا اللَّهُ',
  'La ilaha illallah',
  'There is no deity except Allah.',
  'Hadith', 'Bukhari 3346, Muslim 2071',
  'When suddenly frightened, startled, or experiencing sudden panic or fear',
  'distress,fear,fright,panic,tahlil,tawhid,anxiety',
  'The Prophet ﷺ said: "The best dhikr is la ilaha illallah." When the companions were frightened at night, the Prophet ﷺ calmed them and said this was the most powerful statement of protection. Ibn Umar (RA) reported that the companions used to seek relief from all fear and distress through the tahlil. The reason: fear enters through uncertainty and illusion of control — tahlil re-centers the believer on the only true reality.',
  'In multiple hadith, saying la ilaha illallah in moments of fear or shock is described as the most grounding and calming dhikr available. It instantly reconnects the believer to the fundamental truth — that only Allah has true power over all circumstances — and thus removes the paralysis that fear produces. Scholars also recommend saying Allahu Akbar (Allah is Greatest) when facing fear, as it reminds one that whatever is feared is smaller than Allah.'
),

-- ══════════════════════════════════════
-- PRAYER & SALAH (4 new)
-- ══════════════════════════════════════
(
  'When Leaving the Mosque', 'دعاء الخروج من المسجد',
  'prayer', 'Prayer & Salah', 'الصلاة والعبادة',
  'اللَّهُمَّ إِنِّي أَسْأَلُكَ مِنْ فَضْلِكَ',
  'Allahumma inni as''aluka min fadlik',
  'O Allah, I ask You from Your bounty.',
  'Hadith', 'Muslim 713',
  'Upon leaving the mosque — step out with the left foot first',
  'prayer,masjid,mosque,bounty,leaving,fadl,adhkar',
  'The Prophet ﷺ prescribed a specific dua for leaving the mosque, mirroring the entering dua (asking for mercy). While entering asks for spiritual doors to open (rahma), leaving asks for material provision (fadl — bounty) — reflecting the Islamic worldview that the mosque charges the believer for the world, and the world sustains through Allah''s bounty. The transition from spiritual space to worldly space is marked by this shift in request.',
  'This dua teaches that every movement — entering and leaving sacred spaces — should be accompanied by conscious remembrance of Allah. Ibn Majah records a slightly longer version: "Allahumma inni as''aluka min fadlika." It is Sunnah to step out of the mosque with the left foot (opposite of entry) and then say this dua. Together, the entering and leaving adhkar make the entire mosque visit a continuous act of worship.'
),
(
  'Dua Between Adhan and Iqamah', 'الدعاء بين الأذان والإقامة',
  'prayer', 'Prayer & Salah', 'الصلاة والعبادة',
  'اللَّهُمَّ رَبَّ هَذِهِ الدَّعْوَةِ التَّامَّةِ وَالصَّلَاةِ الْقَائِمَةِ آتِ مُحَمَّدًا الْوَسِيلَةَ وَالْفَضِيلَةَ وَابْعَثْهُ مَقَامًا مَحْمُودًا الَّذِي وَعَدْتَهُ',
  'Allahumma rabba hadhihid-da''watit-tammati was-salatil-qa''imah, ati Muhammadanil-wasilata wal-fadilah, wab''ath-hu maqaman mahmudanil-ladhi wa''adtahu',
  'O Allah, Lord of this perfect call and the prayer to be established, grant Muhammad the wasilah and the honor, and raise him to the praised station that You have promised him.',
  'Hadith', 'Bukhari 614',
  'After the adhan and before the iqamah — also, any personal dua is especially answered in this window',
  'prayer,adhan,iqamah,intercession,prophet,wasilah,answered-dua',
  'The Prophet ﷺ said: "Whoever says this upon hearing the adhan, my intercession will be assured for him on the Day of Resurrection." The "wasilah" is the highest station in Paradise — the Prophet ﷺ said it will belong to one man and he hoped it would be himself. By praying for the Prophet ﷺ to receive it, the believer earns his shafa''ah (intercession) in return.',
  'The Prophet ﷺ also said: "Between the adhan and iqamah there is a window of time in which dua is not rejected — so make dua." (Ahmad, Abu Dawud — Sahih). This makes the interval between adhan and iqamah one of the most powerful windows for personal supplication. Scholars recommend: first say the dua for the Prophet ﷺ above, then make any personal duas before the iqamah is called.'
),
(
  'Dua in the Last Third of the Night — Tahajjud', 'دعاء قيام الليل',
  'prayer', 'Prayer & Salah', 'الصلاة والعبادة',
  'اللَّهُمَّ لَكَ الْحَمْدُ أَنْتَ قَيِّمُ السَّمَوَاتِ وَالْأَرْضِ وَمَنْ فِيهِنَّ وَلَكَ الْحَمْدُ لَكَ مُلْكُ السَّمَوَاتِ وَالْأَرْضِ وَمَنْ فِيهِنَّ أَنْتَ الْحَقُّ وَوَعْدُكَ الْحَقُّ',
  'Allahumma lakal-hamd, anta qayyimus-samawati wal-ardi wa man fihinn, wa lakal-hamd, laka mulkus-samawati wal-ardi wa man fihinn. Antal-haqq, wa wa''dukal-haqq',
  'O Allah, to You belongs all praise. You are the Sustainer of the heavens and earth and all that is in them. To You belongs all praise. Yours is the dominion of the heavens and the earth and all that is in them. You are the Truth, and Your promise is truth.',
  'Hadith', 'Bukhari 1120',
  'At the start of Tahajjud (night prayer) — the Prophet ﷺ began his night prayer with this',
  'prayer,tahajjud,night,qiyam,hamd,praise,truth',
  'Ibn Abbas (RA) narrated that when the Prophet ﷺ got up for Tahajjud in the night, he would say this extended dua (the hadith continues further). The Prophet ﷺ used to stand in night prayer until his feet were swollen, and when asked why he pushed himself so hard given his guaranteed forgiveness, he replied: "Should I not be a grateful servant?" This dua is the Prophet''s opening of the most beloved act of worship.',
  'Allah descends in a manner befitting His majesty to the lowest heaven in the last third of the night and calls: "Is there anyone asking so that I may give them? Is there anyone seeking forgiveness so that I may forgive them?" (Bukhari 1145). The Prophet ﷺ said: "The best prayer after the obligatory ones is the night prayer." (Muslim 1163). Beginning Tahajjud with this dua of praise sets the spiritual tone for this intimate, private connection with Allah.'
),
(
  'Qunoot Dua in Witr Prayer', 'دعاء القنوت في الوتر',
  'prayer', 'Prayer & Salah', 'الصلاة والعبادة',
  'اللَّهُمَّ اهْدِنِي فِيمَنْ هَدَيْتَ وَعَافِنِي فِيمَنْ عَافَيْتَ وَتَوَلَّنِي فِيمَنْ تَوَلَّيْتَ وَبَارِكْ لِي فِيمَا أَعْطَيْتَ وَقِنِي شَرَّ مَا قَضَيْتَ',
  'Allahummahdini fiman hadayt, wa ''afini fiman ''afayt, wa tawallani fiman tawallayt, wa barik li fima a''tayt, wa qini sharra ma qadayt',
  'O Allah, guide me among those You have guided, pardon me among those You have pardoned, befriend me among those You have befriended, bless me in what You have given me, and protect me from the evil of what You have decreed.',
  'Hadith', 'Abu Dawud 1425, Tirmidhi 464',
  'Recited in the Witr prayer (the final prayer of the night, after Isha or Tahajjud)',
  'prayer,witr,qunoot,guidance,protection,blessings,night',
  'The Prophet ﷺ taught this dua specifically to Al-Hasan ibn Ali (RA) for recitation in the Witr prayer''s qunoot. Al-Hasan would teach it to others throughout his life, and it became the standard qunoot of the Witr. The five requests in this dua cover the complete circle of divine guidance, protection, friendship, blessing, and safeguarding from the harm in what is decreed.',
  'Witr is the only prescribed prayer specifically called "watr" (odd-numbered) by the Prophet ﷺ, who said: "Allah is Witr (odd) and loves the odd-numbered." (Muslim 2677). The Prophet ﷺ never missed Witr even when traveling. Combining this qunoot with three rak''ah of Witr at the end of the night makes it the perfect closing prayer. The phrase "protect me from the evil of what you have decreed" is especially powerful — asking Allah to make even His decrees beneficial.'
),

-- ══════════════════════════════════════
-- FOOD & DRINK (5 new)
-- ══════════════════════════════════════
(
  'Breaking the Fast — Iftar Dua', 'دعاء الإفطار',
  'food-drink', 'Food & Drink', 'الطعام والشراب',
  'اللَّهُمَّ لَكَ صُمْتُ وَعَلَى رِزْقِكَ أَفْطَرْتُ',
  'Allahumma laka sumtu wa ''ala rizqika aftartu',
  'O Allah, for You I have fasted and with Your provision I break my fast.',
  'Hadith', 'Abu Dawud 2358',
  'At the moment of breaking fast at sunset — say before taking the first sip or bite',
  'food,fasting,iftar,ramadan,rizq,gratitude',
  'This dua connects the act of breaking fast directly to Allah — acknowledging that the fast was for His sake and that the food used to break it is His provision. The Prophet ﷺ would break his fast with fresh dates and water, saying bismillah, before performing Maghrib prayer. This sequence — dua, dates, water, then prayer — is the established Sunnah of iftar.',
  'Abu Hurairah (RA) narrated that the Prophet ﷺ said: "There are three whose dua is not rejected: the fasting person when breaking fast, the just ruler, and the oppressed." (Tirmidhi 3598 — Hasan). This makes the moment of iftar — the very instant of breaking fast — one of the most guaranteed windows of answered prayer in the entire Islamic calendar. Muslims should make personal duas immediately at this moment before eating.'
),
(
  'After Breaking the Fast — Thirst Quenched', 'دعاء بعد الإفطار',
  'food-drink', 'Food & Drink', 'الطعام والشراب',
  'ذَهَبَ الظَّمَأُ وَابْتَلَّتِ الْعُرُوقُ وَثَبَتَ الْأَجْرُ إِنْ شَاءَ اللَّهُ',
  'Dhahabaz-zama''u wabtallatil-''uruqu wa thabatal-ajru insha''allah',
  'The thirst is gone, the veins are moistened, and the reward is confirmed, if Allah wills.',
  'Hadith', 'Abu Dawud 2357',
  'Said after drinking during iftar — specifically after the first drink of water',
  'food,fasting,iftar,ramadan,gratitude,thirst,reward',
  'Ibn Umar (RA) narrated that when the Prophet ﷺ broke his fast, he would say this after drinking. The three parts of this dua reflect what happens when water touches a fasting body: physical thirst leaves (dhahabaz-zama''), the veins and capillaries are refreshed (wabtallatil-''uruq), and the reward of the fast is confirmed by Allah (wa thabatal-ajr). It transforms a biological necessity into a moment of gratitude.',
  'This dua is one of the few that acknowledges the physical experience of worship — the real sensation of thirst leaving the body — and pairs it with spiritual awareness. The phrase "insha''allah" at the end shows that the reward is from Allah''s generosity, not automatic. Scholars note that this dua, paired with the pre-iftar dua, frames the entire breaking of fast as a conscious act of worship rather than merely eating food.'
),
(
  'Dua When Drinking Milk', 'دعاء شرب اللبن',
  'food-drink', 'Food & Drink', 'الطعام والشراب',
  'اللَّهُمَّ بَارِكْ لَنَا فِيهِ وَزِدْنَا مِنْهُ',
  'Allahumma barik lana fihi wa zidna minhu',
  'O Allah, bless us in it and increase it for us.',
  'Hadith', 'Abu Dawud 3730, Tirmidhi 3455',
  'Specifically when drinking milk — the Prophet ﷺ made a special dua for milk',
  'food,milk,blessing,increase,drink,provision',
  'The Prophet ﷺ specifically prescribed a unique dua for milk that differs from the general food dua — showing that Islam''s relationship with food extends to specific awareness of different types of nourishment. The Prophet ﷺ said: "Nothing substitutes for both food and drink except milk." He considered it so nutritionally and spiritually complete that it deserved its own supplication.',
  'Ibn Abbas (RA) narrated that when the Prophet ﷺ drank milk he would say this dua and add: "There is nothing that substitutes for food and drink except milk." (Abu Dawud 3730). In the Islamic tradition, milk is uniquely blessed — it was the first food offered to the Prophet ﷺ on the night of Isra wal-Mi''raj (when presented a choice between milk and wine), and he chose milk. Jibril told him: "You have chosen the fitrah (natural disposition)."'
),
(
  'Dua When Praying for the Host', 'دعاء الضيف للمضيف',
  'food-drink', 'Food & Drink', 'الطعام والشراب',
  'اللَّهُمَّ بَارِكْ لَهُمْ فِيمَا رَزَقْتَهُمْ وَاغْفِرْ لَهُمْ وَارْحَمْهُمْ',
  'Allahumma barik lahum fima razaqtahum waghfir lahum warhamhum',
  'O Allah, bless them in what You have provided them, forgive them, and have mercy on them.',
  'Hadith', 'Muslim 2042',
  'When eating at someone''s home — a guest prays this for the host at the end of the meal',
  'food,guest,host,blessing,gratitude,hospitality',
  'The Prophet ﷺ taught that a guest should always make dua for their host after eating. This dua asks three things for the host: barakah in their provision (so the wealth used for hospitality is blessed and multiplied), forgiveness, and mercy. It is a gesture of Islamic generosity — paying back a physical meal with the most valuable gift: sincere dua.',
  'The Prophet ﷺ said: "When you are invited and you accept the invitation, you should not bring uninvited guests and the host should be prayed for." Abdullah ibn Bisr (RA) reported that when the Prophet ﷺ was hosted, he always prayed for the host''s provision and family. This dua is both Sunnah courtesy and a genuine spiritual contribution to the household — barakah in food provision is considered one of the most practical blessings a person can receive.'
),
(
  'Dua for Blessing in Food', 'دعاء البركة في الطعام',
  'food-drink', 'Food & Drink', 'الطعام والشراب',
  'اللَّهُمَّ بَارِكْ لَنَا فِيمَا رَزَقْتَنَا وَقِنَا عَذَابَ النَّارِ',
  'Allahumma barik lana fima razaqtana wa qina ''adhaban-nar',
  'O Allah, bless us in what You have provided for us, and protect us from the punishment of the Fire.',
  'Hadith', 'Ibn al-Sunni, recorded by scholars as du''a at meals',
  'When food is laid out or as a blessing over a meal',
  'food,blessing,barakah,fire,protection,rizq,meal',
  'This dua connects the everyday act of eating with both present blessing (barakah in the food) and ultimate protection (from Hellfire) — a beautiful compression of the Islamic worldview that sees no separation between the material and spiritual. It serves as a reminder that food is not merely fuel but a trust from Allah that carries responsibility.',
  'The Prophet ﷺ taught that seeking barakah in provision is one of the most important duas for a family. Barakah in food means it nourishes more than its apparent quantity, provides more energy, and blesses those who eat it with health. Combined with the bismillah at the start and the alhamdulillah at the end, this dua makes every meal an act of worship for the entire household.'
),

-- ══════════════════════════════════════
-- TRAVEL & JOURNEY (5 new)
-- ══════════════════════════════════════
(
  'Dua for Entering a New City or Town', 'دعاء دخول البلد',
  'travel', 'Travel & Journey', 'السفر والتنقل',
  'اللَّهُمَّ رَبَّ السَّمَوَاتِ السَّبْعِ وَمَا أَظْلَلْنَ وَرَبَّ الْأَرَضِينَ السَّبْعِ وَمَا أَقْلَلْنَ وَرَبَّ الشَّيَاطِينِ وَمَا أَضْلَلْنَ وَرَبَّ الرِّيَاحِ وَمَا ذَرَيْنَ أَسْأَلُكَ خَيْرَ هَذِهِ الْقَرْيَةِ وَخَيْرَ أَهْلِهَا وَأَعُوذُ بِكَ مِنْ شَرِّهَا وَشَرِّ أَهْلِهَا وَشَرِّ مَا فِيهَا',
  'Allahumma rabbas-samawatis-sab''i wa ma azlalna, wa rabbal-aradinas-sab''i wa ma aqallna, wa rabash-shayatini wa ma adallna, wa rabbar-riyahi wa ma dharayna, as''aluka khayra hathihil-qaryah wa khayra ahlaha, wa a''udhu bika min sharrihaa wa sharri ahlihaa wa sharri ma fiha',
  'O Allah, Lord of the seven heavens and what they shade, Lord of the seven earths and what they carry, Lord of the devils and those they lead astray, Lord of the winds and what they scatter — I ask You for the good of this town and the good of its people, and I seek refuge in You from its evil and the evil of its people and the evil that is in it.',
  'Hadith', 'Mustadrak al-Hakim 2/100',
  'Upon entering any new city, town, or village — recite before settling in',
  'travel,city,town,protection,evil,good,entering,journey',
  'The Prophet ﷺ taught this comprehensive dua for entering any settlement — covering protection from all spiritual and physical harm that a location might contain. By invoking Allah as Lord over the heavens, earth, winds, and even the forces that lead people astray, it establishes divine authority over every dimension of the new environment. The traveler enters under Allah''s protection.',
  'This dua is particularly recommended for travelers visiting unfamiliar cities, pilgrims arriving at new destinations, expatriates settling in new countries, and anyone entering a place where fitna (trial) is known to be present. The specific mention of "evil of its people" shows that social and interpersonal harm is included in the protection, not just physical dangers. Pair with the 3x "A''udhu bikalimatillah" upon arrival.'
),
(
  'Dua for the Family Left Behind When Traveling', 'دعاء الوداع للسفر',
  'travel', 'Travel & Journey', 'السفر والتنقل',
  'أَسْتَوْدِعُكُمُ اللَّهَ الَّذِي لَا تَضِيعُ وَدَائِعُهُ',
  'Astawdi''ukumullahil-ladhi la tadi''u wada''i''uh',
  'I entrust you to Allah, whose trust is never lost.',
  'Hadith', 'Ibn Majah 2825, Ahmad',
  'Said to family members when departing on a journey — said by the traveler to those staying',
  'travel,family,farewell,trust,protection,journey,departure',
  'The Prophet ﷺ used this specific phrase when parting from companions or family before travel. The phrase "whose trust is never lost" is profoundly reassuring — when you place someone in Allah''s care, He does not lose or neglect what has been entrusted to Him. This dua simultaneously entrusts the family to Allah and reassures them through the theological promise embedded in the words.',
  'Ibn Umar (RA) narrated that the Prophet ﷺ used to say this when bidding farewell to someone departing on a journey. (Ibn Majah 2825). The Islamic tradition of farewell is rich with duas and acts of worship — the traveler also prays two rak''ah before departing, says the vehicle dua, and those staying reply: "Astawdi''ukallah" (I entrust you to Allah). This exchange of entrustment creates a spiritual bond of protection for both parties.'
),
(
  'Dua for Safe Return Home', 'دعاء القدوم من السفر',
  'travel', 'Travel & Journey', 'السفر والتنقل',
  'تَوْبًا تَوْبًا لِرَبِّنَا أَوْبًا لَا يُغَادِرُ حَوْبًا',
  'Tawban tawban lirabbina, awban la yughadiru hawba',
  'Repentance, repentance to our Lord — a return that leaves behind no sin.',
  'Hadith', 'Muslim 1344',
  'When returning from any journey — recite while approaching home',
  'travel,return,repentance,tawbah,journey,home,cleansing',
  'When the Prophet ﷺ returned from a journey, he would say this dua as he came near to Medina and would see its buildings. The phrase "tawban tawban" (repentance, repentance — repeated for emphasis) reflects the Islamic understanding that every journey, however blessed, includes human moments of heedlessness and imperfection that need cleansing before re-entering the sanctuary of home.',
  'The Prophet ﷺ''s return from any journey was marked by a series of actions: this dua near home, then entering the mosque and praying two rak''ah (salat al-qudum), then greeting the family. This sequence transforms homecoming from a mundane event into a spiritual ritual of renewal. Scholars note that a traveler who returns with repentance and two rak''ah of gratitude has completed the journey in the most spiritually complete way.'
),
(
  'Dua When Afraid During a Journey', 'دعاء الخوف في السفر',
  'travel', 'Travel & Journey', 'السفر والتنقل',
  'اللَّهُمَّ إِنَّا نَجْعَلُكَ فِي نُحُورِهِمْ وَنَعُوذُ بِكَ مِنْ شُرُورِهِمْ',
  'Allahumma inna naj''aluka fi nuhurihim wa na''udhu bika min shururihim',
  'O Allah, we place You before them and seek refuge in You from their evil.',
  'Hadith', 'Abu Dawud 1537',
  'When fearing enemies, danger, or hostile people during a journey',
  'travel,fear,enemy,danger,protection,hostile,journey',
  'The Prophet ﷺ prescribed this dua for the specific situation of fearing hostile people during travel. The phrase "naj''aluka fi nuhurihim" — placing Allah "at their throats" or "in front of them" — is a powerful military metaphor: Allah Himself becomes the shield between the believer and the threat. It transforms the power dynamic completely, placing divine might between the believer and any human or natural danger.',
  'Abu Dawud records this dua among the prophetic prescriptions for travelers. The combination of offensive (placing Allah before the threat) and defensive (seeking refuge from their evil) posture in one dua is uniquely complete. Scholars also recommend Ayat al-Kursi and the last two verses of Surah Al-Baqarah for any dangerous situation during travel, as the Prophet ﷺ specifically recommended them for nighttime protection.'
),
(
  'Dua When It Rains', 'دعاء المطر',
  'travel', 'Travel & Journey', 'السفر والتنقل',
  'اللَّهُمَّ صَيِّبًا نَافِعًا',
  'Allahumma sayyiban nafi''a',
  'O Allah, make it a beneficial rain.',
  'Hadith', 'Bukhari 1032',
  'When rain begins to fall — step outside to feel it if possible, as the Prophet ﷺ used to do',
  'travel,rain,blessing,weather,nature,barakah,gratitude',
  'A''isha (RA) reported that when it rained, the Prophet ﷺ would uncover part of his garment so the rain could fall on him, saying: "Because it has recently come from its Lord." He saw rain as freshly descended from Allah''s presence, carrying divine barakah. The dua for rain asks that it be "nafi''a" — specifically beneficial rather than destructive — acknowledging that rain can be mercy or punishment depending on Allah''s decree.',
  'Rain in Islamic tradition is one of the most direct manifestations of divine mercy — the Quran repeatedly mentions rain as a sign of Allah''s Rahma (mercy). The Prophet ﷺ said: "The dua made when rain falls is not rejected." (Abu Dawud 2540 — Hasan). This makes rainfall a double blessing: the rain itself and the guaranteed window for answered dua. Muslims should take advantage of rainy moments for personal supplications as well.'
),

-- ══════════════════════════════════════
-- KNOWLEDGE & WISDOM (3 new)
-- ══════════════════════════════════════
(
  'Opening Dua Before Quran Recitation', 'دعاء تلاوة القرآن',
  'knowledge', 'Knowledge & Wisdom', 'العلم والحكمة',
  'أَعُوذُ بِاللَّهِ مِنَ الشَّيْطَانِ الرَّجِيمِ',
  'A''udhu billahi minash-shaytanir-rajim',
  'I seek refuge in Allah from Satan, the accursed.',
  'Quran', 'An-Nahl 16:98',
  'Before beginning any recitation of the Quran — commanded by Allah in the Quran itself',
  'quran,recitation,shaytan,refuge,tilawah,knowledge',
  'Allah commands in the Quran: "When you recite the Quran, seek refuge in Allah from Satan, the accursed." (An-Nahl 16:98). This is the only instance where Allah commands a specific dua before an act of worship, underscoring how seriously He takes the protection of Quranic recitation from satanic interference. The shaytan''s goal is to prevent benefit from reaching the heart during recitation.',
  'Scholars unanimously agree that this ta''awwudh is required before every Quran recitation — whether in prayer or outside it. Ibn Kathir explains that the shaytan''s primary target during Quran recitation is the heart — he tries to distract, introduce doubt, or prevent the words from landing deeply. The ta''awwudh drives him away. It is especially important at the start of any lesson, hifz (memorization) session, or research into Islamic knowledge.'
),
(
  'Dua for Clear Understanding and Good Memory', 'دعاء الفهم والحفظ',
  'knowledge', 'Knowledge & Wisdom', 'العلم والحكمة',
  'رَبِّ اشْرَحْ لِي صَدْرِي وَيَسِّرْ لِي أَمْرِي',
  'Rabbish-rah li sadri wa yassir li amri',
  'My Lord, expand my chest for me and ease my task for me.',
  'Quran', 'Ta-Ha 20:25-26',
  'Before studying, exams, or any task requiring clear thinking and understanding',
  'knowledge,understanding,learning,chest,ease,study,clarity',
  'This is the opening of Prophet Musa''s (عليه السلام) comprehensive dua when facing the mission to Pharaoh. The "sharh of the chest" is the Islamic term for spiritual and intellectual expansiveness — the ability to hold complex ideas clearly, remain calm under pressure, and communicate effectively. Students and scholars throughout Islamic history have used this as their study dua.',
  'The full dua (Ta-Ha 20:25-28) continues: "untie the knot from my tongue that they may understand my speech." Together these form the complete supplication for anyone who needs to learn, communicate, or lead. Scholars have noted that combining this with a glass of water before studying (following the Sunnah of drinking water mindfully) and reciting Surah Al-Fatihah helps open the mind for learning. Ibn Kathir himself is reported to have begun lessons with this dua.'
),
(
  'Dua for Seeking Guidance to the Best of All Matters', 'دعاء الهداية لخير الأمور',
  'knowledge', 'Knowledge & Wisdom', 'العلم والحكمة',
  'اللَّهُمَّ أَلْهِمْنِي رُشْدِي وَأَعِذْنِي مِنْ شَرِّ نَفْسِي',
  'Allahumma alhimni rushdi wa a''idhni min sharri nafsi',
  'O Allah, inspire me with right guidance and protect me from the evil of my own soul.',
  'Hadith', 'Tirmidhi 3483',
  'When facing any decision, moral dilemma, or situation where one is unsure of the right path',
  'knowledge,guidance,soul,nafs,decision,wisdom,rushd',
  'This dua was taught by the Prophet ﷺ and asks for two things simultaneously: "rushd" — right guidance, sound judgment, correct direction — and protection from the nafs (one''s own soul/ego). The combination is profound: most wrong decisions come not from external evil but from the nafs that rationalizes, justifies, and leads one astray through desires and biases. Protection from the nafs is thus a prerequisite for receiving true guidance.',
  'The Prophet ﷺ said: "The most feared thing I fear for my ummah is following desires and having high hopes." Both come from the unchecked nafs. This dua counteracts both tendencies. Scholars recommend saying it specifically during decision-making, before seeking religious rulings, and when studying — as knowledge without protection from ego can lead to arrogance rather than guidance.'
),

-- ══════════════════════════════════════
-- FAMILY & PARENTS (4 new)
-- ══════════════════════════════════════
(
  'Dua for Seeking a Righteous Spouse', 'دعاء طلب الزوج الصالح',
  'family', 'Family & Parents', 'الأسرة والوالدين',
  'رَبِّ إِنِّي لِمَا أَنزَلْتَ إِلَيَّ مِنْ خَيْرٍ فَقِيرٌ',
  'Rabbi inni lima anzalta ilayya min khayrin faqir',
  'My Lord, indeed I am, for whatever good You send down to me, in need.',
  'Quran', 'Al-Qasas 28:24',
  'When seeking a spouse — a subtle, beautiful dua showing need without specifying the request',
  'quran,spouse,marriage,musa,gratitude,need,family',
  'This is the dua of Prophet Musa (عليه السلام) after he fled Egypt, exhausted and alone, and helped the daughters of Shu''ayb at the well. He sat in the shade of a tree, depleted and vulnerable, and uttered this simple, humble prayer — not specifying what he needed. Allah answered by sending one of the daughters back to him with an invitation, and he was eventually given her in marriage. The dua shows that sometimes the most powerful prayer is one of complete, open surrender.',
  'Scholars specifically recommend this dua for those seeking a righteous spouse because of its context. Musa made no specific demand — he simply acknowledged his need before Allah. Within moments, his need was answered with more than he could have specified: shelter, food, safety, employment, and ultimately a righteous wife. Ibn al-Qayyim wrote about this verse that "the most beloved prayer to Allah is the prayer of one who shows need without limitation."'
),
(
  'Dua at the Birth of a Child', 'دعاء المولود الجديد',
  'family', 'Family & Parents', 'الأسرة والوالدين',
  'أُعِيذُكَ بِكَلِمَاتِ اللَّهِ التَّامَّةِ مِنْ كُلِّ شَيْطَانٍ وَهَامَّةٍ وَمِنْ كُلِّ عَيْنٍ لَامَّةٍ',
  'U''idhuka bikalimatillahit-tammati min kulli shaytanin wa hammah, wa min kulli ''aynin lammah',
  'I seek protection for you in the perfect words of Allah from every devil and harmful creature, and from every evil eye.',
  'Hadith', 'Bukhari 3371',
  'Recited over a newborn by parents — blow lightly after reciting, as the Prophet ﷺ did for Hasan and Husayn',
  'family,newborn,birth,child,protection,evil-eye,shaytan,ruqyah',
  'The Prophet ﷺ used to seek protection for Hasan and Husayn (his grandsons, RA) using these words and would say: "Your forefather Ibrahim used to seek protection for Ismail and Ishaq with these same words." This makes it a multi-generational prophetic tradition — from Ibrahim to Muhammad ﷺ, the best of parents and grandfathers protected their children with this formula.',
  'This is the established Sunnah for welcoming a newborn: call the adhan in the right ear, the iqamah in the left ear, then recite this dua while blowing gently over the child. It provides spiritual protection from the very first moments of life. Scholars also recommend choosing a good Islamic name (from prophets or companions), offering the aqiqah sacrifice on the 7th day, and regularly making this dua throughout the child''s early years.'
),
(
  'Dua for Protection of Children', 'دعاء حفظ الأبناء',
  'family', 'Family & Parents', 'الأسرة والوالدين',
  'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ',
  'A''udhu bikalimatillahit-tammati min sharri ma khalaq',
  'I seek refuge in the perfect words of Allah from the evil of what He has created.',
  'Hadith', 'Muslim 2708',
  'Recite over children morning and evening, blowing lightly onto them — especially when they are sleeping',
  'family,children,protection,evil,morning,evening,ruqyah,adhkar',
  'The Prophet ﷺ used this dua specifically for the protection of Hasan and Husayn (RA), connecting it to Ibrahim''s tradition of protecting his own children. It is prescribed for parents to recite this over their sleeping children each morning and evening, blowing lightly. The "perfect words of Allah" encompass the Quran and all divine speech — an infinitely powerful shield.',
  'Parental dua for children is among the three duas the Prophet ﷺ declared as never rejected — "the dua of a parent for their child." (Ibn Majah 3862). Combining this protective formula with Ayat al-Kursi and the last two verses of Al-Baqarah before a child sleeps creates the full prophetic bedtime protection routine. Many parents also write Ayat al-Kursi and hang it in their children''s rooms as an additional practice.'
),
(
  'Dua for a Sick Family Member', 'دعاء الشفاء لذوي المريض',
  'family', 'Family & Parents', 'الأسرة والوالدين',
  'اللَّهُمَّ اشْفِ فُلَانًا',
  'Allahumma ish-fi [name of the sick person]',
  'O Allah, cure [name of the person].',
  'Hadith', 'Bukhari 5675, Muslim 2191',
  'When a family member or loved one is ill — mention their name in the dua',
  'family,illness,healing,sick,shifa,intercession,dua',
  'The Prophet ﷺ visited the sick regularly and made dua for them by name. The tradition of mentioning the sick person''s name in dua is established in the Sunnah. Anas ibn Malik (RA) reports that the Prophet ﷺ visited him when he was ill and specifically prayed for him. The Prophet ﷺ also told companions: "When you visit a sick person, place your hand on their forehead, ask how they are, and make dua for them."',
  'The dua for a sick person can also be expanded to the full ruqyah formula: "Allahummash-fi, Allahummash-fi, Allahummash-fi" (three times) followed by: "Adhhib il-ba''sa, rabb an-nas, washfi anta ash-shafi, la shifa''a illa shifa''uk, shifa''an la yughadiru saqama." (Bukhari 5743). The combination of personal name + complete shifa dua + regular hospital/home visits constitutes the full prophetic model of care for the sick.'
),

-- ══════════════════════════════════════
-- HEALTH & HEALING (new category, 6 duas)
-- ══════════════════════════════════════
(
  'Dua When Visiting the Sick', 'دعاء عيادة المريض',
  'health', 'Health & Healing', 'الصحة والشفاء',
  'لَا بَأْسَ طَهُورٌ إِنْ شَاءَ اللَّهُ',
  'La ba''sa tahurun insha''allah',
  'Do not worry; it is a purification, if Allah wills.',
  'Hadith', 'Bukhari 5656',
  'Said to a sick person when visiting them — comforting words from the Prophet ﷺ',
  'health,illness,sick,visiting,comfort,purification,hope',
  'The Prophet ﷺ would say these words to sick people he visited — offering the profound Islamic consolation that illness is not a punishment but a purification (tahur). In Islamic theology, illness expiates sins and raises one''s rank with Allah. The Prophet ﷺ said: "No fatigue, illness, anxiety, grief, pain, or sorrow afflicts a Muslim, even if it were the prick of a thorn, except that Allah expiates some of his sins." (Bukhari 5641).',
  'These words from the Prophet ﷺ transform the experience of illness from something purely negative into something spiritually meaningful. When said to a sick person with genuine compassion, they provide immense comfort and reframe suffering through the lens of Islamic purpose. The phrase "insha''allah" (if Allah wills) shows that this purification is from Allah''s mercy, not automatic — it depends on how the sick person responds with patience and trust.'
),
(
  'Dua for Healing from Illness', 'دعاء الشفاء من المرض',
  'health', 'Health & Healing', 'الصحة والشفاء',
  'اللَّهُمَّ رَبَّ النَّاسِ أَذْهِبِ الْبَأْسَ وَاشْفِ أَنْتَ الشَّافِي لَا شِفَاءَ إِلَّا شِفَاؤُكَ شِفَاءً لَا يُغَادِرُ سَقَمًا',
  'Allahumma rabban-nasi, adhibil-ba''sa, washfi antash-shafi, la shifa''a illa shifa''uk, shifa''an la yughadiru saqama',
  'O Allah, Lord of mankind, remove the harm and heal — You are the Healer. There is no healing except Your healing, a healing that leaves behind no illness.',
  'Hadith', 'Bukhari 5743, Muslim 2191',
  'For oneself when ill, or recited over a sick person while placing the hand on the area of pain',
  'health,healing,shifa,illness,ruqyah,lord,healer',
  'A''isha (RA) reported that the Prophet ﷺ used to recite this dua over sick companions, placing his right hand on the affected person. The dua calls Allah by "Rabb an-Nas" — Lord of Mankind — specifically, because human beings are the ones suffering and in need of healing. The phrase "la shifa''a illa shifa''uk" (no healing except Your healing) acknowledges that all medicine and treatment are merely means, but true healing comes from Allah.',
  'This is the most complete healing dua in the Sunnah. It was the dua the Prophet ﷺ used in his physical healing practice (ruqyah). Modern Islamic scholars note that this dua should accompany medical treatment — not replace it — as Islam affirms that "Allah has not created a disease without creating a cure." (Abu Dawud 3874). The patient combines sincere dua, trust in Allah, and pursuit of available medical care.'
),
(
  'Dua When Placing Hand on Pain', 'دعاء وضع اليد على الألم',
  'health', 'Health & Healing', 'الصحة والشفاء',
  'بِسْمِ اللَّهِ ثَلَاثًا أَعُوذُ بِاللَّهِ وَقُدْرَتِهِ مِنْ شَرِّ مَا أَجِدُ وَأُحَاذِرُ',
  'Bismillah (3 times), a''udhu billahi wa qudratihi min sharri ma ajidu wa uhadhiru',
  'In the name of Allah (3 times). I seek refuge in Allah and His power from the evil of what I find and what I fear.',
  'Hadith', 'Muslim 2202',
  'Place the right hand on the painful area, say Bismillah 3 times, then this dua 7 times',
  'health,pain,healing,ruqyah,bismillah,hand,physical',
  'Uthman ibn Abi al-''As ath-Thaqafi (RA) complained to the Prophet ﷺ of pain he had experienced since becoming Muslim. The Prophet ﷺ said: "Place your hand on the area of pain in your body, say Bismillah three times, then say seven times: A''udhu billahi wa qudratihi min sharri ma ajidu wa uhadhiru." Uthman (RA) said he practiced this and Allah removed what he suffered from.',
  'This is one of the most precisely prescribed physical healing rituals in the Sunnah: right hand on the pain, 3x bismillah, then 7x the refuge formula. The number 7 is significant in Islamic healing — the seven verses of Al-Fatihah are the Quran''s greatest healing, and seven repetitions in ruqyah are commonly recommended. Scholars use this as the basis for the Islamic permissibility of healing through recitation and touch, provided it is done with the correct intention.'
),
(
  'Dua After Recovering from Illness', 'دعاء الشكر بعد الشفاء',
  'health', 'Health & Healing', 'الصحة والشفاء',
  'الْحَمْدُ لِلَّهِ الَّذِي عَافَانِي مِمَّا ابْتَلَاكَ بِهِ وَفَضَّلَنِي عَلَى كَثِيرٍ مِمَّنْ خَلَقَ تَفْضِيلًا',
  'Alhamdu lillahil-ladhi ''afani mimma abtalaka bihi wa faddalani ''ala kathirin mimman khalaqa tafdila',
  'Praise be to Allah who has protected me from what He has tested you with, and has favored me over many of those He has created.',
  'Hadith', 'Tirmidhi 3432',
  'Said quietly when SEEING someone afflicted — not said to the sick person, said to oneself',
  'health,gratitude,recovery,affliction,seeing-sick,aafiyah,comparison',
  'The Prophet ﷺ taught that when one sees a person afflicted with illness, disability, or hardship, one should say this dua quietly — not in front of the sick person, as that would cause pain. It is a private moment of gratitude for one''s own ''afiyah (well-being) while simultaneously making dua for protection from the same affliction. It reframes the sight of suffering as a reminder of one''s own blessings.',
  'The Prophet ﷺ said: "Whoever sees someone afflicted and says [this dua] will never be afflicted by that same trial during his lifetime." (Tirmidhi 3432 — Hasan). This is a remarkable promise — a specific protection against acquiring any illness or hardship that one witnesses, granted through a single dua of gratitude. It teaches believers to see every sight of difficulty as both a reason for compassion and a trigger for personal gratitude.'
),
(
  'Dua for Protection of Senses and Wellbeing', 'دعاء حفظ الصحة والعافية',
  'health', 'Health & Healing', 'الصحة والشفاء',
  'اللَّهُمَّ عَافِنِي فِي بَدَنِي اللَّهُمَّ عَافِنِي فِي سَمْعِي اللَّهُمَّ عَافِنِي فِي بَصَرِي لَا إِلَهَ إِلَّا أَنْتَ',
  'Allahumma ''afini fi badani, Allahumma ''afini fi sam''i, Allahumma ''afini fi basari, la ilaha illa anta',
  'O Allah, grant me well-being in my body. O Allah, grant me well-being in my hearing. O Allah, grant me well-being in my eyesight. There is no deity except You.',
  'Hadith', 'Abu Dawud 5090',
  'Every morning and evening — specifically protects the body, hearing, and eyesight',
  'health,aafiyah,body,hearing,eyesight,morning,evening,protection',
  'Abu Bakrah (RA) reported that the Prophet ﷺ taught him this dua specifically for morning and evening adhkar. The three specific requests — body, hearing, and vision — are the three primary faculties through which humans experience and engage with the world. Losing any of them dramatically changes one''s ability to worship: to make wudu, to hear the adhan, to read the Quran. Protecting them is thus a religious as much as a physical concern.',
  'The Prophet ﷺ said: "No one has been given anything better than ''afiyah (well-being) and certainty (yaqin)." (Ibn Majah 3849). ''Afiyah in all its forms — physical health, mental peace, social safety, spiritual protection — is the greatest dua after iman itself. This morning/evening dua specifically guards the body and its most precious senses. Scholars note that saying it consistently is among the most practical and underrated of all daily adhkar.'
),
(
  'Al-Fatihah as Ruqyah — The Healing Surah', 'الفاتحة للرقية الشرعية',
  'health', 'Health & Healing', 'الصحة والشفاء',
  'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ الرَّحْمَٰنِ الرَّحِيمِ مَالِكِ يَوْمِ الدِّينِ إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ',
  'Bismillahir-Rahmanir-Rahim. Alhamdu lillahi rabbil-''alamin. Ar-Rahmanir-Rahim. Maliki yawmid-din. Iyyaka na''budu wa iyyaka nasta''in. Ihdinas-siratal-mustaqim. Siratal-ladhina an''amta ''alayhim. Ghayril-maghdubi ''alayhim wa lad-dallin',
  'In the name of Allah, the Most Gracious, the Most Merciful. All praise belongs to Allah, Lord of all worlds. The Most Gracious, the Most Merciful. Master of the Day of Judgment. You alone we worship, and You alone we ask for help. Guide us on the straight path — the path of those upon whom You have bestowed favor, not those who have evoked Your anger or those who are astray.',
  'Hadith', 'Bukhari 5736, Muslim 2201',
  'Recite over the sick person, blowing into the cupped hand and wiping over them — or recite 7 times over water and give them to drink',
  'health,healing,fatihah,ruqyah,quran,recitation,sick',
  'A group of companions camped near a tribe whose chief was stung by a scorpion. A companion recited Al-Fatihah over him and he was cured. When the Prophet ﷺ heard, he smiled and said: "How did you know it was a ruqyah? Divide the payment among you and set aside a share for me." This is the most direct prophetic confirmation of Al-Fatihah''s healing power — the Prophet ﷺ himself validated it as ruqyah and claimed a share of the payment.',
  'The Prophet ﷺ called Al-Fatihah "Umm al-Quran" (Mother of the Quran), "Umm al-Kitab," and "the seven oft-repeated." Every single salah begins with it — making it the most frequently recited text in human history. Ibn al-Qayyim devoted an entire chapter in Zad al-Ma''ad to explaining how Al-Fatihah heals all physical and spiritual diseases. Reciting it 7 times over water for the sick, or directly over a wound, is established Sunnah practice.'
),

-- ══════════════════════════════════════
-- GENERAL SUPPLICATIONS (new category, 7 duas)
-- ══════════════════════════════════════
(
  'Dua for Entering Paradise', 'دعاء دخول الجنة',
  'general', 'General Supplications', 'أدعية عامة',
  'اللَّهُمَّ إِنِّي أَسْأَلُكَ الْجَنَّةَ',
  'Allahumma inni as''alukal-jannah',
  'O Allah, I ask You for Paradise.',
  'Hadith', 'Abu Dawud 792, Tirmidhi 3486',
  'In sujood, after tashahud, and throughout the day — ask directly and without hesitation',
  'general,jannah,paradise,hope,aspiration,direct-prayer',
  'The Prophet ﷺ instructed companions to ask Allah directly for Jannah without hesitation or embarrassment. He told them: "Ask Allah for Jannah and seek refuge in Him from the Hellfire, because whoever asks for Jannah three times, Jannah says: O Allah, enter this person into Jannah. And whoever seeks refuge from the Hellfire three times, the Hellfire says: O Allah, protect this person from the Hellfire." (Tirmidhi 2572 — Sahih).',
  'The directness of this dua — "I ask You for Jannah" without elaborate justification — reflects the prophetic teaching that Allah loves when His servant asks openly and ambitiously. The Prophet ﷺ said: "Ask for al-Firdaws — it is the highest level of Jannah, above which is only the Throne of the Most Merciful (''Arsh ar-Rahman)." Asking for Jannah should be a daily practice, especially in the last sujood of every prayer.'
),
(
  'Dua for a Good Death — Husnul Khatimah', 'دعاء حسن الخاتمة',
  'general', 'General Supplications', 'أدعية عامة',
  'اللَّهُمَّ اخْتِمْ لِي بِخَيْرٍ',
  'Allahummakhtim li bikhair',
  'O Allah, seal my life with goodness.',
  'Hadith', 'Recorded by scholars as a recommended daily dua',
  'Daily supplication — asking for a good ending to one''s life with iman on the tongue',
  'general,death,ending,iman,khatimah,goodness,life',
  '"Husnul khatimah" — a good ending — means dying in a state of iman, with the shahada on one''s tongue, free of sin, and with Allah pleased. Islamic tradition regards the state of one''s final moment as deeply significant, as the Prophet ﷺ said: "Actions are by their endings." Praying for a good death is not morbid but deeply wise — it keeps one conscious of preparation throughout life.',
  'The Prophet ﷺ said: "If Allah desires good for a servant, He uses him." When asked what "uses him" means, he said: "He grants him success in doing righteous deeds before death." (Tirmidhi 2142 — Sahih). Praying for husnul khatimah daily aligns the believer''s heart with the most important life goal: ending well. Scholars recommend pairing it with: "Allahumma inna as''aluka iman la yartadd wa na''iman la yanfad" — faith that never retreats and blessing that never ends.'
),
(
  'Dua of the Day of Arafah — Greatest Day of the Year', 'دعاء يوم عرفة',
  'general', 'General Supplications', 'أدعية عامة',
  'لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ',
  'La ilaha illallahu wahdahu la sharika lah, lahul-mulku wa lahul-hamdu wa huwa ''ala kulli shay''in qadir',
  'There is no deity except Allah, alone without partner. To Him belongs the dominion and to Him belongs all praise, and He is over all things competent.',
  'Hadith', 'Tirmidhi 3585',
  'On the Day of Arafah (9th Dhul Hijjah) — the best day of the entire year — say frequently',
  'general,arafah,hajj,dhikr,tawhid,dhul-hijjah,best-day',
  'The Prophet ﷺ said: "The best dua is the dua of the Day of Arafah, and the best thing that I and the prophets before me have said is: La ilaha illallahu wahdahu la sharika lah, lahul-mulku wa lahul-hamdu wa huwa ''ala kulli shay''in qadir." (Tirmidhi 3585 — Hasan). On the day when Allah frees more people from Hellfire than any other day, this is the most recommended dhikr.',
  'The Day of Arafah is so important that non-pilgrims are encouraged to fast it, with the Prophet ﷺ saying it expiates the sins of the previous and coming year. Whether on Hajj standing at the mountain of Arafah, or at home fasting on the 9th of Dhul Hijjah, this tahlil should be repeated abundantly throughout the day. It is the heart of the Hajj, the peak of the year, and the most powerful window for dua after Ramadan''s Laylat al-Qadr.'
),
(
  'Dua for Acceptance of Good Deeds', 'دعاء قبول العمل الصالح',
  'general', 'General Supplications', 'أدعية عامة',
  'رَبَّنَا تَقَبَّلْ مِنَّا إِنَّكَ أَنتَ السَّمِيعُ الْعَلِيمُ',
  'Rabbana taqabbal minna innaka antas-sami''ul-''alim',
  'Our Lord, accept from us. Indeed, You are the All-Hearing, the All-Knowing.',
  'Quran', 'Al-Baqarah 2:127',
  'After completing any act of worship — prayer, fasting, charity, Quran recitation, or good deed',
  'general,acceptance,deeds,worship,prayer,ibrahim,ismail,humility',
  'This is the dua of Prophet Ibrahim and his son Ismail (عليهما السلام) after completing the construction of the Kaaba — one of the greatest acts of worship in human history. Despite having just built the house of Allah on His command, their immediate concern was not pride in their achievement but whether Allah would accept it. The dua captures the Islamic principle that acceptance (qabul) is entirely from Allah and is not automatic.',
  'The sign of a sincere worshipper is that they fear non-acceptance of their deeds as much as they work to perform them correctly. Ibrahim and Ismail''s dua at the completion of the Kaaba shows this humility — even prophets sought acceptance with urgency. Ibn al-Qayyim wrote: "The salaf used to worry about acceptance of deeds for six months after performing them, just as they spent six months hoping for the opportunity to perform them." Recite after every prayer, every Ramadan, every act of sadaqah.'
),
(
  'Dua for Steadfastness on the Straight Path', 'دعاء الثبات على الحق',
  'general', 'General Supplications', 'أدعية عامة',
  'اللَّهُمَّ إِنِّي أَسْأَلُكَ الثَّبَاتَ فِي الْأَمْرِ وَالْعَزِيمَةَ عَلَى الرُّشْدِ',
  'Allahumma inni as''alukat-thabata fil-amri wal-''azimata ''alar-rushd',
  'O Allah, I ask You for steadfastness in the matter and firm resolve toward right guidance.',
  'Hadith', 'Nasai 1305, Ahmad',
  'For maintaining one''s faith, commitments, and good character in the face of temptation and change',
  'general,steadfastness,guidance,firmness,iman,resolve,straight-path',
  'The Prophet ﷺ included this request in a comprehensive dua that covers spiritual firmness. "Thabat fil-amr" (steadfastness in the matter — meaning in religion and righteous commitment) and "''azimah ''alar-rushd" (firm resolve toward right guidance) together describe the quality most needed in times of trial, doubt, and moral pressure. The Prophet ﷺ himself asked for it, showing no believer is immune from the need for divine support in remaining steadfast.',
  'Among the greatest fears of Islamic scholars is "su''ul khatimah" — a bad ending caused by abandoning faith or good deeds after years of practice. This dua specifically addresses that fear by asking for steadfastness not momentarily but as an ongoing state. Combining it with the dua "Allahumma musarriful-qulub, sarrif qalbana ''ala ta''atik" (O Allah, Turner of hearts, turn our hearts toward Your obedience) creates a complete fortress of spiritual protection.'
),
(
  'Dua of the Oppressed — Guaranteed Answered Prayer', 'دعاء المظلوم',
  'general', 'General Supplications', 'أدعية عامة',
  'اللَّهُمَّ إِنِّي أَشْكُو إِلَيْكَ ضَعْفَ قُوَّتِي وَقِلَّةَ حِيلَتِي وَهَوَانِي عَلَى النَّاسِ',
  'Allahumma inni ashku ilayka da''fa quwwati wa qillata hilati wa hawani ''alan-nas',
  'O Allah, I complain to You of my weakness, my limited means, and my insignificance before people.',
  'Hadith', 'Ibn Hisham, Seerah — the Prophet ﷺ said this in Ta''if',
  'When feeling powerless, humiliated, or wronged by people — bringing one''s helplessness before Allah',
  'general,oppression,weakness,help,tawakkul,powerless,complaining-to-Allah',
  'This is the dua the Prophet ﷺ made after being driven out of Ta''if — pelted with stones until his blessed feet bled, rejected by the entire city. It is perhaps the most heart-rending dua in prophetic history: the best of creation, bleeding and alone, laying his complete vulnerability before his Lord. The Prophet ﷺ did not complain to people — he brought his weakness directly to Allah.',
  'This dua is particularly powerful for those who feel wronged, humiliated, or whose efforts are rejected. The full dua continues: "O You who is Most Merciful of the merciful, You are the Lord of the weak, and You are my Lord. To whom will You leave me — to a distant one who will treat me with hostility, or to an enemy to whom You have given control over my affair? As long as You are not angry with me, I do not care. Your blessing is more expansive for me." Allah sent Jibril with the angel of mountains, offering to crush Ta''if — the Prophet ﷺ refused and prayed for them instead.'
),
(
  'The Complete Dua — Khatm al-Quran Closing Prayer', 'دعاء ختم القرآن الكريم',
  'general', 'General Supplications', 'أدعية عامة',
  'سُبْحَانَكَ اللَّهُمَّ وَبِحَمْدِكَ أَشْهَدُ أَنْ لَا إِلَهَ إِلَّا أَنْتَ أَسْتَغْفِرُكَ وَأَتُوبُ إِلَيْكَ',
  'Subhanakal-lahumma wa bihamdika, ashhadu an la ilaha illa anta, astaghfiruka wa atubu ilayk',
  'Glory be to You, O Allah, and praise. I testify that there is no deity except You. I seek Your forgiveness and I repent to You.',
  'Hadith', 'Tirmidhi 3433, Nasai',
  'At the conclusion of any gathering, lesson, or act of worship — the prophetic closing of every session',
  'general,closing,gatherings,praise,forgiveness,lessons,closing-dua',
  'The Prophet ﷺ said: "Whoever sits in a gathering in which there is much noise, and says this before rising, it will be an expiation for what occurred in that gathering." (Tirmidhi 3433 — Sahih). This dua acknowledges that even in gatherings of learning and worship, human imperfection can seep in — pointless speech, mild backbiting, heedlessness. This closing formula cleanses the entire session.',
  'The companions of the Prophet ﷺ adopted this as their standard closing for any gathering, lesson, or worship circle. It combines glorification of Allah (tasbih), praise (hamd), the testimony of tawhid (shahada), seeking forgiveness (istighfar), and repentance (tawbah) — all five pillars of Islamic consciousness in one breath. Used consistently at the end of every halaqa, lesson, or even social gathering, it gradually transforms all of one''s social time into worship.'
);
