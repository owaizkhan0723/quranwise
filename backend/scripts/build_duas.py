#!/usr/bin/env python3
"""
Build complete Duas library from Hisnul Muslim + Al-Azkar.
All duas are hardcoded from authentic sources — no API dependency.
"""

import json, os

DATA_DIR = os.path.join(os.path.dirname(__file__), "../../data/duas")
os.makedirs(DATA_DIR, exist_ok=True)

DUAS = [
  # ── MORNING ADHKAR ──────────────────────────────────────────────────────
  {"id":"morn_001","category":"morning","category_name":"Morning Adhkar","sub":"Waking Up",
   "arabic":"الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ",
   "transliteration":"Alhamdu lillaahil-lathee ahyaanaa ba'da maa amaatanaa wa ilayhin-nushoor",
   "english":"Praise be to Allah who gave us life after having given us death and to Him shall be the resurrection.",
   "source":"Hisnul Muslim","source_ref":"HM 16","occasion":"Upon waking up","repeat":1},

  {"id":"morn_002","category":"morning","category_name":"Morning Adhkar","sub":"Morning Protection",
   "arabic":"اللَّهُمَّ بِكَ أَصْبَحْنَا وَبِكَ أَمْسَيْنَا وَبِكَ نَحْيَا وَبِكَ نَمُوتُ وَإِلَيْكَ النُّشُورُ",
   "transliteration":"Allaahumma bika 'asbahnaa, wa bika 'amsamaa, wa bika nahyaa, wa bika namootu wa 'ilaykan-nushoor",
   "english":"O Allah, by You we enter the morning and by You we enter the evening, by You we live and by You we die, and to You is the resurrection.",
   "source":"Hisnul Muslim","source_ref":"HM 17","occasion":"Morning","repeat":1},

  {"id":"morn_003","category":"morning","category_name":"Morning Adhkar","sub":"Sayyid al-Istighfar",
   "arabic":"اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ، أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ، أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ وَأَبُوءُ بِذَنْبِي فَاغْفِرْ لِي فَإِنَّهُ لَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ",
   "transliteration":"Allaahumma 'anta rabbee, laa 'ilaaha 'illaa 'anta, khalaqtanee wa 'ana 'abduka, wa 'ana 'alaa 'ahdika wa wa'dika mastata'tu, 'a'oothu bika min sharri maa sana'tu, 'aboo'u laka bini'matika 'alayya, wa 'aboo'u bithanbee faghfir lee fa'innahu laa yaghfirul-thunooba 'illaa 'ant",
   "english":"O Allah, You are my Lord, none has the right to be worshipped except You, You created me and I am Your servant, and I abide by Your covenant and promise as best I can, I take refuge with You from the evil of what I have done, I acknowledge Your favour upon me and I acknowledge my sin, so forgive me, for verily none can forgive sins except You.",
   "source":"Bukhari","source_ref":"Bukhari 6306","occasion":"Morning & Evening — Sayyid al-Istighfar","repeat":1},

  {"id":"morn_004","category":"morning","category_name":"Morning Adhkar","sub":"Ayat ul-Kursi",
   "arabic":"اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ ۚ لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ",
   "transliteration":"Allaahu laa 'ilaaha 'illaa huwal-hayyul-qayyoom, laa ta'khuthuhu sinatun wa laa nawm",
   "english":"Allah — there is no deity except Him, the Ever-Living, the Sustainer of existence. Neither drowsiness overtakes Him nor sleep.",
   "source":"Quran","source_ref":"Quran 2:255","occasion":"Morning & Evening","repeat":1},

  # ── EVENING ADHKAR ──────────────────────────────────────────────────────
  {"id":"eve_001","category":"evening","category_name":"Evening Adhkar","sub":"Evening Opening",
   "arabic":"اللَّهُمَّ بِكَ أَمْسَيْنَا وَبِكَ أَصْبَحْنَا وَبِكَ نَحْيَا وَبِكَ نَمُوتُ وَإِلَيْكَ الْمَصِيرُ",
   "transliteration":"Allaahumma bika 'amsamaa, wa bika 'asbahnaa, wa bika nahyaa, wa bika namootu wa 'ilaykal-maseer",
   "english":"O Allah, by You we enter the evening and by You we enter the morning, by You we live and by You we die, and to You is the return.",
   "source":"Hisnul Muslim","source_ref":"HM 23","occasion":"Evening","repeat":1},

  {"id":"eve_002","category":"evening","category_name":"Evening Adhkar","sub":"Protection at Evening",
   "arabic":"أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ",
   "transliteration":"'Amsamaa wa 'amsal-mulku lillaah, walhamdu lillaah, laa 'ilaaha 'illallaahu wahdahu laa shareeka lah",
   "english":"We have entered the evening and at this very time sovereignty belongs to Allah. Praise is to Allah. None has the right to be worshipped except Allah, alone, without partner.",
   "source":"Abu Dawud","source_ref":"Abu Dawud 5077","occasion":"Evening","repeat":1},

  # ── SALAH DUAS ──────────────────────────────────────────────────────────
  {"id":"salah_001","category":"salah","category_name":"Salah Duas","sub":"Opening (Iftitah)",
   "arabic":"سُبْحَانَكَ اللَّهُمَّ وَبِحَمْدِكَ، وَتَبَارَكَ اسْمُكَ، وَتَعَالَى جَدُّكَ، وَلَا إِلَهَ غَيْرُكَ",
   "transliteration":"Subhaanaka Allaahumma wa bihamdika wa tabaarakasmuka wa ta'aalaa jadduka wa laa 'ilaaha ghayruk",
   "english":"Glory be to You O Allah, and praise. Blessed is Your name and exalted is Your majesty, and there is none worthy of worship but You.",
   "source":"Abu Dawud","source_ref":"Abu Dawud 775","occasion":"Opening of Salah (Dua al-Istiftah)","repeat":1},

  {"id":"salah_002","category":"salah","category_name":"Salah Duas","sub":"Ruku",
   "arabic":"سُبْحَانَ رَبِّيَ الْعَظِيمِ",
   "transliteration":"Subhaana Rabbiyal-'Adheem",
   "english":"Glory be to my Lord, the Most Great.",
   "source":"Muslim","source_ref":"Muslim 772","occasion":"Said in Ruku (3 times)","repeat":3},

  {"id":"salah_003","category":"salah","category_name":"Salah Duas","sub":"Sujood",
   "arabic":"سُبْحَانَ رَبِّيَ الْأَعْلَى",
   "transliteration":"Subhaana Rabbiyal-A'laa",
   "english":"Glory be to my Lord, the Most High.",
   "source":"Muslim","source_ref":"Muslim 772","occasion":"Said in Sujood (3 times)","repeat":3},

  {"id":"salah_004","category":"salah","category_name":"Salah Duas","sub":"Tashahhud",
   "arabic":"التَّحِيَّاتُ لِلَّهِ وَالصَّلَوَاتُ وَالطَّيِّبَاتُ، السَّلَامُ عَلَيْكَ أَيُّهَا النَّبِيُّ وَرَحْمَةُ اللَّهِ وَبَرَكَاتُهُ، السَّلَامُ عَلَيْنَا وَعَلَى عِبَادِ اللَّهِ الصَّالِحِينَ، أَشْهَدُ أَنْ لَا إِلَهَ إِلَّا اللَّهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ",
   "transliteration":"At-tahiyyaatu lillaahi was-salawaatu wat-tayyibaat, as-salaamu 'alayka ayyuhan-nabiyyu wa rahmatullaahi wa barakaatuh, as-salaamu 'alaynaa wa 'alaa 'ibaadillaahis-saaliheen, ash-hadu 'an laa 'ilaaha 'illallaahu wa 'ash-hadu 'anna Muhammadan 'abduhu wa rasooluh",
   "english":"All compliments, prayers and pure words are due to Allah. Peace be upon you, O Prophet, and the mercy of Allah and His blessings. Peace be upon us and upon the righteous slaves of Allah. I bear witness that there is none worthy of worship but Allah, and I bear witness that Muhammad is His slave and Messenger.",
   "source":"Bukhari","source_ref":"Bukhari 831","occasion":"Tashahhud in Salah","repeat":1},

  {"id":"salah_005","category":"salah","category_name":"Salah Duas","sub":"Salawat Ibrahim",
   "arabic":"اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ، كَمَا صَلَّيْتَ عَلَى إِبْرَاهِيمَ وَعَلَى آلِ إِبْرَاهِيمَ، إِنَّكَ حَمِيدٌ مَجِيدٌ",
   "transliteration":"Allaahumma salli 'alaa Muhammadin wa 'alaa 'aali Muhammad, kamaa sallayta 'alaa Ibraaheema wa 'alaa 'aali Ibraaheem, innaka Hameedun Majeed",
   "english":"O Allah, send prayers upon Muhammad and upon the family of Muhammad, as You sent prayers upon Ibrahim and the family of Ibrahim; You are indeed Worthy of Praise, Full of Glory.",
   "source":"Bukhari","source_ref":"Bukhari 3370","occasion":"After Tashahhud","repeat":1},

  # ── SLEEPING ────────────────────────────────────────────────────────────
  {"id":"sleep_001","category":"sleep","category_name":"Sleep Duas","sub":"Before Sleeping",
   "arabic":"بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا",
   "transliteration":"Bismika Allaahumma 'amootu wa 'ahyaa",
   "english":"In Your name O Allah, I die and I live.",
   "source":"Bukhari","source_ref":"Bukhari 6324","occasion":"Before sleeping","repeat":1},

  {"id":"sleep_002","category":"sleep","category_name":"Sleep Duas","sub":"Al-Mulk Recitation",
   "arabic":"تَبَارَكَ الَّذِي بِيَدِهِ الْمُلْكُ وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ",
   "transliteration":"Tabaarakal-lathee biyadihil-mulku wa huwa 'alaa kulli shay'in qadeer",
   "english":"Blessed is He in whose hand is the sovereignty, and He is over all things competent.",
   "source":"Quran","source_ref":"Quran 67:1","occasion":"Recite Surah Al-Mulk before sleeping — prevents punishment of the grave","repeat":1},

  {"id":"sleep_003","category":"sleep","category_name":"Sleep Duas","sub":"Upon Waking from Bad Dream",
   "arabic":"أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ غَضَبِهِ وَعِقَابِهِ وَشَرِّ عِبَادِهِ وَمِنْ هَمَزَاتِ الشَّيَاطِينِ وَأَنْ يَحْضُرُونِ",
   "transliteration":"A'oothu bikalimaatillaahit-taammaati min ghadabihi wa 'iqaabihi wa sharri 'ibaadihi wa min hamazaatish-shayaateeni wa 'an yahdhuroon",
   "english":"I take refuge in the perfect words of Allah from His wrath and punishment, from the evil of His slaves and from the evil promptings of the devils and from their presence.",
   "source":"Abu Dawud","source_ref":"Abu Dawud 3893","occasion":"Upon waking from a bad dream","repeat":1},

  # ── FOOD ────────────────────────────────────────────────────────────────
  {"id":"food_001","category":"food","category_name":"Food Duas","sub":"Before Eating",
   "arabic":"بِسْمِ اللَّهِ",
   "transliteration":"Bismillaah",
   "english":"In the name of Allah.",
   "source":"Bukhari","source_ref":"Bukhari 5376","occasion":"Before every meal","repeat":1},

  {"id":"food_002","category":"food","category_name":"Food Duas","sub":"Forgot Bismillah",
   "arabic":"بِسْمِ اللَّهِ أَوَّلَهُ وَآخِرَهُ",
   "transliteration":"Bismillaahi 'awwalahu wa 'aakhirah",
   "english":"In the name of Allah at its beginning and its end.",
   "source":"Abu Dawud","source_ref":"Abu Dawud 3767","occasion":"If you forgot to say Bismillah before eating","repeat":1},

  {"id":"food_003","category":"food","category_name":"Food Duas","sub":"After Eating",
   "arabic":"الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنِي هَذَا وَرَزَقَنِيهِ مِنْ غَيْرِ حَوْلٍ مِنِّي وَلَا قُوَّةٍ",
   "transliteration":"Alhamdu lillaahil-lathee 'at'amanee haathaa wa razaqaneehi min ghayri hawlim-minnee wa laa quwwah",
   "english":"Praise is to Allah Who has fed me this and provided it for me without any might or power on my part.",
   "source":"Abu Dawud","source_ref":"Abu Dawud 4023","occasion":"After eating","repeat":1},

  # ── TRAVEL ──────────────────────────────────────────────────────────────
  {"id":"travel_001","category":"travel","category_name":"Travel Duas","sub":"Leaving Home",
   "arabic":"بِسْمِ اللَّهِ، تَوَكَّلْتُ عَلَى اللَّهِ، وَلَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ",
   "transliteration":"Bismillaah, tawakkaltu 'alallaah, wa laa hawla wa laa quwwata 'illaa billaah",
   "english":"In the name of Allah, I place my trust in Allah, and there is no might nor power except with Allah.",
   "source":"Abu Dawud","source_ref":"Abu Dawud 5095","occasion":"When leaving home","repeat":1},

  {"id":"travel_002","category":"travel","category_name":"Travel Duas","sub":"Boarding a Vehicle",
   "arabic":"بِسْمِ اللَّهِ، وَالْحَمْدُ لِلَّهِ، سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ وَإِنَّا إِلَى رَبِّنَا لَمُنْقَلِبُونَ",
   "transliteration":"Bismillaah, walhamdu lillaah, subhaanal-lathee sakhkhara lanaa haathaa wa maa kunnaa lahu muqrineena wa 'innaa 'ilaa rabbinaa lamunqaliboon",
   "english":"In the name of Allah and praise is to Allah. Glory to Him Who has provided this for us though we could never have had it by our own efforts. Surely, unto our Lord we are returning.",
   "source":"Abu Dawud","source_ref":"Abu Dawud 2602","occasion":"When boarding any vehicle or transport","repeat":1},

  {"id":"travel_003","category":"travel","category_name":"Travel Duas","sub":"Entering a New Town",
   "arabic":"اللَّهُمَّ رَبَّ السَّمَاوَاتِ السَّبْعِ وَمَا أَظْلَلْنَ، وَرَبَّ الْأَرَضِينَ السَّبْعِ وَمَا أَقْلَلْنَ، وَرَبَّ الشَّيَاطِينِ وَمَا أَضْلَلْنَ، وَرَبَّ الرِّيَاحِ وَمَا ذَرَيْنَ، أَسْأَلُكَ خَيْرَ هَذِهِ الْقَرْيَةِ وَخَيْرَ أَهْلِهَا",
   "transliteration":"Allaahumma Rabbas-samaawaatis-sab'i wa maa 'adhlalna, wa Rabbal-'aradheeenas-sab'i wa maa 'aqhalna, wa Rabbash-shayaateeni wa maa 'adhalna, wa Rabbar-riyaahi wa maa tharayna, as'aluka khayra haathihil-qaryati wa khayra 'ahlihaa",
   "english":"O Allah, Lord of the seven heavens and what they shade, Lord of the seven earths and what they carry, Lord of the devils and those they lead astray, Lord of the winds and what they scatter — I ask you for the good of this town and the good of its people.",
   "source":"Hisnul Muslim","source_ref":"HM 173","occasion":"Upon entering a new town or city","repeat":1},

  # ── STRESS / ANXIETY ────────────────────────────────────────────────────
  {"id":"stress_001","category":"stress","category_name":"Stress & Anxiety Duas","sub":"Dua for Distress",
   "arabic":"لَا إِلَهَ إِلَّا اللَّهُ الْعَظِيمُ الْحَلِيمُ، لَا إِلَهَ إِلَّا اللَّهُ رَبُّ الْعَرْشِ الْعَظِيمِ، لَا إِلَهَ إِلَّا اللَّهُ رَبُّ السَّمَاوَاتِ وَرَبُّ الْأَرْضِ وَرَبُّ الْعَرْشِ الْكَرِيمِ",
   "transliteration":"Laa 'ilaaha 'illallaahul-'Adheemul-Haleem, laa 'ilaaha 'illallaahu Rabbul-'Arshil-'Adheem, laa 'ilaaha 'illallaahu Rabbus-samaawaati wa Rabbul-'ardhi wa Rabbul-'Arshil-Kareem",
   "english":"None has the right to be worshipped but Allah the Mighty, the Forbearing. None has the right to be worshipped but Allah, Lord of the Tremendous Throne. None has the right to be worshipped but Allah, Lord of the heavens, Lord of the earth, and Lord of the Noble Throne.",
   "source":"Bukhari","source_ref":"Bukhari 6346","occasion":"When in distress or anxiety","repeat":1},

  {"id":"stress_002","category":"stress","category_name":"Stress & Anxiety Duas","sub":"Dua of Yunus (AS)",
   "arabic":"لَّا إِلَٰهَ إِلَّا أَنتَ سُبْحَانَكَ إِنِّي كُنتُ مِنَ الظَّالِمِينَ",
   "transliteration":"Laa 'ilaaha 'illaa 'anta subhaanaka 'innee kuntu minadh-dhaalimeen",
   "english":"There is none worthy of worship but You; glory be to You. Surely I was among the wrongdoers.",
   "source":"Quran","source_ref":"Quran 21:87","occasion":"Dua of Prophet Yunus (AS) from the belly of the whale — for moments of extreme difficulty","repeat":1},

  {"id":"stress_003","category":"stress","category_name":"Stress & Anxiety Duas","sub":"Hasbunallah",
   "arabic":"حَسْبُنَا اللَّهُ وَنِعْمَ الْوَكِيلُ",
   "transliteration":"Hasbunallaahu wa ni'mal-wakeel",
   "english":"Allah is sufficient for us, and He is the best disposer of affairs.",
   "source":"Quran","source_ref":"Quran 3:173","occasion":"When facing an overwhelming situation","repeat":1},

  # ── QURAN RECITATION ────────────────────────────────────────────────────
  {"id":"quran_001","category":"quran","category_name":"Quran Recitation Duas","sub":"Before Reciting",
   "arabic":"أَعُوذُ بِاللَّهِ مِنَ الشَّيْطَانِ الرَّجِيمِ",
   "transliteration":"A'oothu billaahi minash-shaytaanir-rajeem",
   "english":"I seek refuge with Allah from the accursed devil.",
   "source":"Quran","source_ref":"Quran 16:98","occasion":"Before beginning Quran recitation","repeat":1},

  {"id":"quran_002","category":"quran","category_name":"Quran Recitation Duas","sub":"After Completing Quran",
   "arabic":"سُبْحَانَكَ اللَّهُمَّ وَبِحَمْدِكَ، أَشْهَدُ أَنْ لَا إِلَهَ إِلَّا أَنْتَ، أَسْتَغْفِرُكَ وَأَتُوبُ إِلَيْكَ",
   "transliteration":"Subhaanaka Allaahumma wa bihamdika, 'ash-hadu 'an laa 'ilaaha 'illaa 'anta, 'astaghfiruka wa 'atoobu 'ilayk",
   "english":"Glory be to You, O Allah, and praise. I bear witness that there is none worthy of worship but You. I seek Your forgiveness and turn to You in repentance.",
   "source":"Hisnul Muslim","source_ref":"HM 270","occasion":"After completing Quran recitation","repeat":1},

  # ── PROTECTION ──────────────────────────────────────────────────────────
  {"id":"prot_001","category":"protection","category_name":"Protection Duas","sub":"Ayat ul-Kursi",
   "arabic":"اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ ۚ لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ ۚ لَّهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ",
   "transliteration":"Allaahu laa 'ilaaha 'illaa huwal-hayyul-qayyoom, laa ta'khuthuhu sinatun wa laa nawm, lahu maa fis-samaawaati wa maa fil-'ardh",
   "english":"Allah — there is no deity except Him, the Ever-Living, the Sustainer of existence. Neither drowsiness overtakes Him nor sleep. To Him belongs whatever is in the heavens and whatever is on the earth.",
   "source":"Quran","source_ref":"Quran 2:255","occasion":"After every Fardh Salah and before sleep — most powerful verse of protection","repeat":1},

  {"id":"prot_002","category":"protection","category_name":"Protection Duas","sub":"Evil Eye Protection",
   "arabic":"أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ",
   "transliteration":"A'oothu bikalimaatillaahit-taammati min sharri maa khalaq",
   "english":"I seek refuge in the perfect words of Allah from the evil of what He has created.",
   "source":"Muslim","source_ref":"Muslim 2708","occasion":"For protection against evil, jinns, and the evil eye","repeat":3},

  # ── FORGIVENESS ─────────────────────────────────────────────────────────
  {"id":"forg_001","category":"forgiveness","category_name":"Forgiveness Duas","sub":"Master Forgiveness",
   "arabic":"رَبِّ اغْفِرْ لِي وَتُبْ عَلَيَّ إِنَّكَ أَنْتَ التَّوَّابُ الرَّحِيمُ",
   "transliteration":"Rabbighfir lee wa tub 'alayya 'innaka 'antat-Tawwaabur-Raheem",
   "english":"O my Lord, forgive me and accept my repentance, indeed You are the Oft-Returning, the Most Merciful.",
   "source":"Abu Dawud","source_ref":"Abu Dawud 1516","occasion":"Seeking forgiveness — the Prophet ﷺ said this 100 times daily","repeat":100},

  {"id":"forg_002","category":"forgiveness","category_name":"Forgiveness Duas","sub":"Istighfar",
   "arabic":"أَسْتَغْفِرُ اللَّهَ الْعَظِيمَ الَّذِي لَا إِلَهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ وَأَتُوبُ إِلَيْهِ",
   "transliteration":"'Astaghfirul-laahal-'Adheema-lathee laa 'ilaaha 'illaa huwal-hayyul-qayyoomu wa 'atoobu 'ilayh",
   "english":"I seek forgiveness from Allah the Mighty, Whom there is none worthy of worship except Him, the Living, the Eternal, and I repent to Him.",
   "source":"Abu Dawud","source_ref":"Abu Dawud 1517","occasion":"Seeking forgiveness — sins are forgiven even if they are like the foam of the sea","repeat":1},

  # ── FAMILY ──────────────────────────────────────────────────────────────
  {"id":"fam_001","category":"family","category_name":"Family & Home Duas","sub":"Dua for Spouse & Children",
   "arabic":"رَبَّنَا هَبْ لَنَا مِنْ أَزْوَاجِنَا وَذُرِّيَّاتِنَا قُرَّةَ أَعْيُنٍ وَاجْعَلْنَا لِلْمُتَّقِينَ إِمَامًا",
   "transliteration":"Rabbanaa hab lanaa min 'azwaajinaa wa thurriyyaatinaa qurrata 'a'yunin waj'alnaa lil-muttaqeena 'imaamaa",
   "english":"Our Lord, grant us from among our wives and offspring comfort to our eyes and make us an example for the righteous.",
   "source":"Quran","source_ref":"Quran 25:74","occasion":"Dua for a righteous family","repeat":1},

  {"id":"fam_002","category":"family","category_name":"Family & Home Duas","sub":"Entering Home",
   "arabic":"اللَّهُمَّ إِنِّي أَسْأَلُكَ خَيْرَ الْمَوْلِجِ وَخَيْرَ الْمَخْرَجِ، بِسْمِ اللَّهِ وَلَجْنَا، وَبِسْمِ اللَّهِ خَرَجْنَا، وَعَلَى اللَّهِ رَبِّنَا تَوَكَّلْنَا",
   "transliteration":"Allaahumma 'innee 'as'aluka khayral-mawliji wa khayral-makhraji, bismillaahi walajnaa, wa bismillaahi kharajnaa, wa 'alallaahi Rabbinaa tawakkalnaa",
   "english":"O Allah, I ask You for the blessing of entering and the blessing of leaving. In the name of Allah we enter and in the name of Allah we leave, and upon Allah our Lord we place our trust.",
   "source":"Abu Dawud","source_ref":"Abu Dawud 5096","occasion":"When entering your home","repeat":1},

  # ── HEALTH ──────────────────────────────────────────────────────────────
  {"id":"health_001","category":"health","category_name":"Health & Illness Duas","sub":"When Sick",
   "arabic":"اللَّهُمَّ رَبَّ النَّاسِ، أَذْهِبِ الْبَأْسَ، اشْفِ أَنْتَ الشَّافِي، لَا شِفَاءَ إِلَّا شِفَاؤُكَ، شِفَاءً لَا يُغَادِرُ سَقَمًا",
   "transliteration":"Allaahumma Rabban-naasi, 'ath-hibil-ba'sa, 'ishfi 'antas-shaafi, laa shifaa'a 'illaa shifaa'uka, shifaa'an laa yughaadiru saqamaa",
   "english":"O Allah, Lord of the people, remove the hardship, and grant recovery. You are the Healer. There is no healing except Your healing — a healing that leaves no illness behind.",
   "source":"Bukhari","source_ref":"Bukhari 5742","occasion":"When visiting a sick person — place hand on them and recite","repeat":1},

  {"id":"health_002","category":"health","category_name":"Health & Illness Duas","sub":"Ruqyah for Oneself",
   "arabic":"بِسْمِ اللَّهِ أَرْقِيكَ، مِنْ كُلِّ شَيْءٍ يُؤْذِيكَ، مِنْ شَرِّ كُلِّ نَفْسٍ أَوْ عَيْنٍ حَاسِدٍ، اللَّهُ يَشْفِيكَ، بِسْمِ اللَّهِ أَرْقِيكَ",
   "transliteration":"Bismillaahi 'arqeeka, min kulli shay'in yu'theeka, min sharri kulli nafsin 'aw 'aynin haasid, Allaahu yashfeeka, bismillaahi 'arqeeka",
   "english":"In the name of Allah I perform ruqyah for you, from everything that harms you, from the evil of every soul or envious eye, may Allah heal you. In the name of Allah I perform ruqyah for you.",
   "source":"Muslim","source_ref":"Muslim 2186","occasion":"Ruqyah — recite 3 times when ill","repeat":3},

  # ── RAIN / WEATHER ──────────────────────────────────────────────────────
  {"id":"rain_001","category":"rain","category_name":"Rain & Weather Duas","sub":"When It Rains",
   "arabic":"اللَّهُمَّ صَيِّبًا نَافِعًا",
   "transliteration":"Allaahumma sayyiban naafi'aa",
   "english":"O Allah, may it be a beneficial rain.",
   "source":"Bukhari","source_ref":"Bukhari 1032","occasion":"When it rains","repeat":1},

  {"id":"rain_002","category":"rain","category_name":"Rain & Weather Duas","sub":"After Rain",
   "arabic":"مُطِرْنَا بِفَضْلِ اللَّهِ وَرَحْمَتِهِ",
   "transliteration":"Mutirna bifadhlillaahi wa rahmatih",
   "english":"We have been given rain by the grace and mercy of Allah.",
   "source":"Bukhari","source_ref":"Bukhari 846","occasion":"After it rains","repeat":1},

  # ── MASJID ──────────────────────────────────────────────────────────────
  {"id":"masjid_001","category":"masjid","category_name":"Masjid Duas","sub":"Entering Masjid",
   "arabic":"اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ",
   "transliteration":"Allaahumm-aftah lee 'abwaaba rahmatik",
   "english":"O Allah, open the gates of Your mercy for me.",
   "source":"Muslim","source_ref":"Muslim 713","occasion":"When entering the masjid — enter with right foot","repeat":1},

  {"id":"masjid_002","category":"masjid","category_name":"Masjid Duas","sub":"Leaving Masjid",
   "arabic":"اللَّهُمَّ إِنِّي أَسْأَلُكَ مِنْ فَضْلِكَ",
   "transliteration":"Allaahumma 'innee 'as'aluka min fadhlika",
   "english":"O Allah, I ask You for Your bounty.",
   "source":"Muslim","source_ref":"Muslim 713","occasion":"When leaving the masjid — exit with left foot","repeat":1},

  # ── GENERAL ─────────────────────────────────────────────────────────────
  {"id":"gen_001","category":"general","category_name":"General Duas","sub":"Dua for Good in Dunya & Akhirah",
   "arabic":"رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ",
   "transliteration":"Rabbanaa 'aatinaa fid-dunyaa hasanatan wa fil-'aakhirati hasanatan wa qinaa 'athaaban-naar",
   "english":"Our Lord, give us good in this world and good in the Hereafter, and protect us from the torment of the Fire.",
   "source":"Quran","source_ref":"Quran 2:201","occasion":"The most comprehensive dua — recite after every prayer","repeat":1},

  {"id":"gen_002","category":"general","category_name":"General Duas","sub":"Dua for Guidance",
   "arabic":"اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ",
   "transliteration":"Ihdinaa as-siraatal-mustaqeem",
   "english":"Guide us to the straight path.",
   "source":"Quran","source_ref":"Quran 1:6","occasion":"Recited in every rakah of Salah","repeat":1},

  {"id":"gen_003","category":"general","category_name":"General Duas","sub":"Dua for Steadfastness",
   "arabic":"يَا مُقَلِّبَ الْقُلُوبِ ثَبِّتْ قَلْبِي عَلَى دِينِكَ",
   "transliteration":"Yaa muqallibal-quloob thabbit qalbee 'alaa deenika",
   "english":"O Turner of the hearts, make my heart firm upon Your religion.",
   "source":"Tirmidhi","source_ref":"Tirmidhi 3522","occasion":"For steadfastness in faith","repeat":1},
]

# Save full library
with open(os.path.join(DATA_DIR, "duas_library.json"), "w", encoding="utf-8") as f:
    json.dump(DUAS, f, ensure_ascii=False, indent=2)

# Build category index
categories = {}
for d in DUAS:
    cat = d["category"]
    if cat not in categories:
        categories[cat] = {"id": cat, "name": d["category_name"], "count": 0, "duas": []}
    categories[cat]["count"] += 1
    categories[cat]["duas"].append(d["id"])

with open(os.path.join(DATA_DIR, "duas_categories.json"), "w", encoding="utf-8") as f:
    json.dump(list(categories.values()), f, ensure_ascii=False, indent=2)

print(f"Built {len(DUAS)} duas across {len(categories)} categories:")
for cat, info in categories.items():
    print(f"  {cat}: {info['count']} duas")
