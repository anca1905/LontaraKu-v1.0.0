// FILE: lib/bugis_engine.dart

class BugisEngine {
  // ==========================================================
  // BAGIAN 1: DATABASE (KAMUS & ATURAN)
  // ==========================================================

  // A. Mapping Huruf Latin <-> Aksara Lontara
  static final Map<String, String> syllableMap = {
    // --- NG ---
    'nga': 'ᨂ',
    'ngi': 'ᨂᨗ',
    'ngu': 'ᨂᨘ',
    'nge': 'ᨂᨙ',
    'ngo': 'ᨂᨚ',
    "nge'": "ᨂᨛ",
    'ngka': 'ᨃ',
    'ngki': 'ᨃᨗ',
    'ngku': 'ᨃᨘ',
    'ngke': 'ᨃᨙ',
    'ngko': 'ᨃᨚ',
    "ngke'": "ᨃᨛ",

    // --- NY/MP/NR/NC ---
    'mpa': 'ᨇ',
    'mpi': 'ᨇᨗ',
    'mpu': 'ᨇᨘ',
    'mpe': 'ᨇᨙ',
    'mpo': 'ᨇᨚ',
    "mpe'": "ᨇᨛ",
    'nra': 'ᨋ',
    'nri': 'ᨋᨗ',
    'nru': 'ᨋᨘ',
    'nre': 'ᨋᨙ',
    'nro': 'ᨋᨚ',
    "nre'": "ᨋᨛ",
    'nya': 'ᨎ',
    'nyi': 'ᨎᨗ',
    'nyu': 'ᨎᨘ',
    'nye': 'ᨎᨙ',
    'nyo': 'ᨎᨚ',
    "nye'": "ᨎᨛ",
    'nca': 'ᨏ',
    'nci': 'ᨏᨗ',
    'ncu': 'ᨏᨘ',
    'nce': 'ᨏᨙ',
    'nco': 'ᨏᨚ',
    "nce'": "ᨏᨛ",

    // --- Huruf Dasar ---
    'ka': 'ᨀ', 'ki': 'ᨀᨗ', 'ku': 'ᨀᨘ', 'ke': 'ᨀᨙ', 'ko': 'ᨀᨚ', "ke'": "ᨀᨛ",
    'ga': 'ᨁ', 'gi': 'ᨁᨗ', 'gu': 'ᨁᨘ', 'ge': 'ᨁᨙ', 'go': 'ᨁᨚ', "ge'": "ᨁᨛ",
    'pa': 'ᨄ', 'pi': 'ᨄᨗ', 'pu': 'ᨄᨘ', 'pe': 'ᨄᨙ', 'po': 'ᨄᨚ', "pe'": "ᨄᨛ",
    'ba': 'ᨅ', 'bi': 'ᨅᨗ', 'bu': 'ᨅᨘ', 'be': 'ᨅᨙ', 'bo': 'ᨅᨚ', "be'": "ᨅᨛ",
    'ma': 'ᨆ', 'mi': 'ᨆᨗ', 'mu': 'ᨆᨘ', 'me': 'ᨆᨙ', 'mo': 'ᨆᨚ', "me'": "ᨆᨛ",
    'ta': 'ᨈ', 'ti': 'ᨈᨗ', 'tu': 'ᨈᨘ', 'te': 'ᨈᨙ', 'to': 'ᨈᨚ', "te'": "ᨈᨛ",
    'da': 'ᨉ', 'di': 'ᨉᨗ', 'du': 'ᨉᨘ', 'de': 'ᨉᨙ', 'do': 'ᨉᨚ', "de'": "ᨉᨛ",
    'na': 'ᨊ', 'ni': 'ᨊᨗ', 'nu': 'ᨊᨘ', 'ne': 'ᨊᨙ', 'no': 'ᨊᨚ', "ne'": "ᨊᨛ",
    'ca': 'ᨌ', 'ci': 'ᨌᨗ', 'cu': 'ᨌᨘ', 'ce': 'ᨌᨙ', 'co': 'ᨌᨚ', "ce'": "ᨌᨛ",
    'ja': 'ᨍ', 'ji': 'ᨍᨗ', 'ju': 'ᨍᨘ', 'je': 'ᨍᨙ', 'jo': 'ᨍᨚ', "je'": "ᨍᨛ",
    'ya': 'ᨐ', 'yi': 'ᨐᨗ', 'yu': 'ᨐᨘ', 'ye': 'ᨐᨙ', 'yo': 'ᨐᨚ', "ye'": "ᨐᨛ",
    'ra': 'ᨑ', 'ri': 'ᨑᨗ', 'ru': 'ᨑᨘ', 're': 'ᨑᨙ', 'ro': 'ᨑᨚ', "re'": "ᨑᨛ",
    'la': 'ᨒ', 'li': 'ᨒᨗ', 'lu': 'ᨒᨘ', 'le': 'ᨒᨙ', 'lo': 'ᨒᨚ', "le'": "ᨒᨛ",
    'wa': 'ᨓ', 'wi': 'ᨓᨗ', 'wu': 'ᨓᨘ', 'we': 'ᨓᨙ', 'wo': 'ᨓᨚ', "we'": "ᨓᨛ",
    'sa': 'ᨔ', 'si': 'ᨔᨗ', 'su': 'ᨔᨘ', 'se': 'ᨔᨙ', 'so': 'ᨔᨚ', "se'": "ᨔᨛ",
    'ha': 'ᨖ', 'hi': 'ᨖᨗ', 'hu': 'ᨖᨘ', 'he': 'ᨖᨙ', 'ho': 'ᨖᨚ', "he'": "ᨖᨛ",
    'a': 'ᨕ',
    'b': 'ᨅ',
    'c': 'ᨌ',
    'd': 'ᨉ',
    'g': 'ᨁ',
    'h': 'ᨖ',
    'j': 'ᨍ',
    'k': 'ᨀ',
    'l': 'ᨒ',
    'm': 'ᨆ',
    'n': 'ᨊ',
    'p': 'ᨄ',
    'r': 'ᨑ',
    's': 'ᨔ',
    't': 'ᨈ',
    'w': 'ᨓ',
    'y': 'ᨐ',

    // Tambahan glottal stop (CV + ')
    "ka'": "ᨀᨛ",
    "ga'": "ᨁᨛ",
    "pa'": "ᨄᨛ",
    "ba'": "ᨅᨛ",
    "ma'": "ᨆᨛ",
    "ta'": "ᨈᨛ",
    "da'": "ᨉᨛ",
    "na'": "ᨊᨛ",
    "ca'": "ᨌᨛ",
    "ja'": "ᨍᨛ",
    "ya'": "ᨐᨛ",
    "ra'": "ᨑᨛ",
    "la'": "ᨒᨛ",
    "wa'": "ᨓᨛ",
    "sa'": "ᨔᨛ",
    "ha'": "ᨖᨛ",

    // Vokal Saja (Untuk penyesuaian)
    'i': 'ᨕᨗ', 'u': 'ᨕᨘ', 'e': 'ᨕᨙ', 'o': 'ᨕᨚ', 'ê': 'ᨕᨛ',
  };

  // B. Kamus Frasa (Kalimat Utuh)
  static final Map<String, String> phraseDictionary = {
    // Sapaan & Dasar
    'selamat pagi': 'selamat pagi', // Bugis modern sering pakai ini
    'selamat malam': 'selamat wenni',
    'apa kabar': 'aga kareba',
    'kabar baik': 'kareba madeceng',
    'siapa namamu': 'niga asengmu',
    'nama saya': 'asengku',
    'permisi': 'tabe',
    'terima kasih': 'kurru sumange',
    'terima kasih banyak': 'kurru sumange',
    'sama sama': 'pada pada',
    'maaf': 'addampengeng',

    // Percakapan Umum
    'saya mau makan': 'elo ka manre',
    'saya tidak tahu': 'de uisseng',
    'saya mengerti': 'upahangni',
    'mau kemana': 'maelo lao tega',
    'lagi apa': 'aga pigau',
    'jangan marah': 'aja mucecceng',
    'hati hati': 'ati-ati',
    'hati hati di jalan': 'ati-ati ri laleng',
    'sampai jumpa': 'selamat mota',

    // Ungkapan Perasaan
    'saya cinta kamu': 'u puji ki',
    'saya rindu': 'udani ka',
    'saya sakit': 'malasaka',
    'sudah makan': 'purano manre',
    'belum makan': 'deppa nammanre',
    'selamat datang': 'salama teka',
  };

  // C. Kamus Kata Benda (Untuk Logika "Rumah Saya" -> "Bolaku")
  static final Map<String, String> kamusKataBenda = {
    // Objek Umum
    'rumah': 'bola',
    'uang': 'doi',
    'baju': 'waju',
    'celana': 'salura',
    'mobil': 'oto',
    'motor': 'motor',
    'buku': 'kitta',
    'pintu': 'tange',
    'kursi': 'kadera',
    'meja': 'mejang',

    // Anggota Tubuh
    'kepala': 'ulu',
    'mata': 'mata',
    'hidung': 'inge',
    'mulut': 'timu',
    'tangan': 'lima',
    'kaki': 'aje',
    'perut': 'babua',

    // Keluarga (Penting untuk tes: Bapakku, Ibuku)
    'bapak': 'ambo',
    'ayah': 'ambo',
    'ibu': 'indo',
    'mama': 'indo',
    'anak': 'ana',
    'kakak': 'daeng',
    'adik': 'anri',
    'teman': 'bela',
    'nama': 'aseng',

    // Alam & Tempat
    'air': 'uwai',
    'api': 'api',
    'tanah': 'tana',
    'batu': 'batu',
    'sekolah': 'sikola',
    'pasar': 'pasa',
    'kampung': 'kampong',
  };

  // D. Kamus Kata Kerja (Untuk Logika "Saya Makan" -> "Manreka")
  static final Map<String, String> kamusKataKerja = {
    // Aktivitas Fisik
    'makan': 'manre',
    'minum': 'minung',
    'pergi': 'lao',
    'pulang': 'lisu',
    'duduk': 'tudang',
    'berdiri': 'tetong',
    'tidur': 'tinro',
    'bangun': 'poto',
    'jalan': 'jokka',
    'lari': 'lari',

    // Aktivitas Sehari-hari
    'mandi': 'cemme',
    'belajar': 'mappagguru',
    'kerja': 'majjama',
    'masak': 'manasu',
    'beli': 'melli',
    'jual': 'balu',
    'tulis': 'muki',
    'baca': 'baca',

    // Panca Indra & Rasa
    'lihat': 'ita',
    'dengar': 'angkalinga',
    'bicara': 'mabicara',
    'ketawa': 'mecawa',
    'nangis': 'teri',
    'suka': 'puji',
  };

  // E. Kamus Umum (Kata Dasar Lainnya)
  static final Map<String, String> wordDictionary = {
    // Gabungkan dengan benda & kerja di atas
    ...kamusKataBenda,
    ...kamusKataKerja,

    // Kata Ganti
    'saya': 'iyya', 'aku': 'iyya',
    'kamu': 'idi', 'anda': 'idi', 'kau': 'iko',
    'dia': 'alena',
    'kita': 'idi maneng',
    'mereka': 'iya maneng',

    // Tanya
    'siapa': 'niga',
    'apa': 'aga',
    'dimana': 'kega',
    'kenapa': 'magai',
    'bagaimana': 'pekkoga',
    'berapa': 'siaga',
    'kapan': 'sipira',

    // Kata Sifat (Adjektiva)
    'bagus': 'magello',
    'jelek': 'maja',
    'besar': 'maloppo',
    'kecil': 'bicu',
    'panas': 'mapella',
    'dingin': 'maceke',
    'sakit': 'malasa',
    'sehat': 'madiseng',
    'pintar': 'macca',
    'bodoh': 'donggo',
    'kaya': 'sugi',
    'miskin': 'kasiasi',
    'lapar': 'malupru',
    'haus': 'madekka',
    'capek': 'matja',
    'senang': 'marennu',

    // Keterangan Waktu & Lainnya
    'sudah': 'pura',
    'belum': 'deppa',
    'tidak': 'de',
    'bukan': 'tania',
    'iya': 'iye',
    'mau': 'maelo',
    'bisa': 'ulle',
    'kabar': 'kareba',
    'besok': 'baja',
    'kemarin': 'inne',
    'sekarang': 'makkukkuak',
  };

  // ==========================================================
  // BAGIAN 2: FUNGSI UTAMA (LOGIC)
  // ==========================================================

  // 1. FUNGSI MEMBERSIHKAN HURUF GANDA (GEMINASI)
  // Contoh: 'mabbura' -> 'mabura' agar bisa ditransliterasi
  static String removeDoubleConsonants(String text) {
    String result = text.toLowerCase();
    result = result.replaceAll('kk', 'k');
    result = result.replaceAll('pp', 'p');
    result = result.replaceAll('tt', 't');
    result = result.replaceAll('mm', 'm');
    result = result.replaceAll('nn', 'n');
    result = result.replaceAll('bb', 'b');
    result = result.replaceAll('dd', 'd');
    result = result.replaceAll('jj', 'j');
    result = result.replaceAll('ss', 's');
    result = result.replaceAll('ll', 'l');
    result = result.replaceAll('rr', 'r');
    result = result.replaceAll('ww', 'w');
    result = result.replaceAll('yy', 'y');
    return result;
  }

  // 2. FUNGSI TRANSLATE SMART (HYBRID: INDO -> BUGIS)
  // Menangani: "Rumah Saya" -> "Bolaku", "Saya Makan" -> "Manreka"
  static Map<String, String> smartTranslateIndoToBugis(String text) {
    String input = text.toLowerCase().trim();
    if (input.isEmpty) return {'latin': '', 'lontara': ''};

    // Cek Frasa Utuh dulu (Kamus Frasa)
    if (phraseDictionary.containsKey(input)) {
      String resLatin = phraseDictionary[input]!;
      String resLontara = transliterateToLontara(resLatin);
      return {'latin': resLatin, 'lontara': resLontara};
    }

    // Pecah kalimat jadi kata-kata
    List<String> words = input.split(' ');
    List<String> resultWords = [];

    // Loop Hybrid Logic
    for (int i = 0; i < words.length; i++) {
      String current = words[i].replaceAll(
        RegExp(r'[^\w\s]'),
        '',
      ); // Hapus tanda baca
      String? next = (i + 1 < words.length)
          ? words[i + 1].replaceAll(RegExp(r'[^\w\s]'), '')
          : null;

      // POLA 1: KEPEMILIKAN (Kata Benda + Saya -> ...ku)
      if (kamusKataBenda.containsKey(current)) {
        String bugisWord = kamusKataBenda[current]!;
        if (next == 'saya' || next == 'aku') {
          resultWords.add("${bugisWord}ku");
          i++; // Skip kata 'saya'
        } else if (next == 'kamu' || next == 'kau') {
          resultWords.add("${bugisWord}mu");
          i++;
        } else if (next == 'dia') {
          resultWords.add("${bugisWord}na");
          i++;
        } else {
          resultWords.add(bugisWord);
        }
      }
      // POLA 2: SUBJEK (Saya + Kata Kerja -> ...ka')
      else if (current == 'saya' || current == 'aku') {
        if (next != null && kamusKataKerja.containsKey(next)) {
          String bugisVerb = kamusKataKerja[next]!;
          resultWords.add("${bugisVerb}ka'");
          i++; // Skip kata kerja
        } else {
          resultWords.add("iyya");
        }
      }
      // POLA 3: Cek Kamus Umum
      else if (wordDictionary.containsKey(current)) {
        resultWords.add(wordDictionary[current]!);
      }
      // POLA 4: Tidak ketemu, biarkan aslinya
      else {
        resultWords.add(current);
      }
    }

    // Gabungkan hasil
    String finalLatin = resultWords.join(' ');
    // Transliterasi hasil Latin Bugis ke Lontara
    String finalLontara = transliterateToLontara(finalLatin);

    return {'latin': finalLatin, 'lontara': finalLontara};
  }

  // 3. FUNGSI TRANSLITERASI (LATIN BUGIS -> LONTARA)
  static String transliterateToLontara(String text) {
    // LANGKAH 1: Bersihkan huruf ganda dulu (Hybrid Logic)
    String cleanInput = removeDoubleConsonants(text);

    // LANGKAH 2: Proses Mapping Aksara
    String result = "";
    int i = 0;
    while (i < cleanInput.length) {
      bool found = false;
      // Cek panjang karakter mundur (4, 3, 2, 1) agar "nga" didapat sebelum "n"
      for (int len = 4; len >= 1; len--) {
        if (i + len <= cleanInput.length) {
          String sub = cleanInput.substring(i, i + len);
          if (syllableMap.containsKey(sub)) {
            result += syllableMap[sub]!;
            i += len;
            found = true;
            break;
          }
        }
      }
      if (!found) {
        // Kalau huruf tidak dikenali, biarkan (misal angka/spasi)
        result += cleanInput[i];
        i++;
      }
    }
    return result;
  }

  // 4. FUNGSI REVERSE (LONTARA -> LATIN & INDO)
  // [REVISI] Agar 'ᨈ' dibaca 'ta', bukan 't'
  static Map<String, String> translateLontaraToLatinAndIndo(
    String lontaraText,
  ) {
    // 1. BUAT MAP TERBALIK YANG PINTAR
    Map<String, String> reverseMap = {};

    // Kita loop manual map aslinya
    syllableMap.forEach((latin, lontara) {
      // ATURAN PENTING:
      // Jika Lontara 'ᨈ' sudah ada di reverseMap, kita cek:
      // Apakah key baru ('ta') lebih panjang dari key lama ('t')?
      // Jika ya, kita pakai yang panjang ('ta').

      if (reverseMap.containsKey(lontara)) {
        String existingLatin = reverseMap[lontara]!;
        // Prioritaskan yang berakhiran vokal (misal 'ta' menang lawan 't')
        if (latin.length > existingLatin.length) {
          reverseMap[lontara] = latin;
        }
      } else {
        reverseMap[lontara] = latin;
      }
    });

    String rawLatin = "";
    // Loop per karakter Lontara
    for (int i = 0; i < lontaraText.length; i++) {
      // Coba baca 2 karakter sekaligus (misal: ᨉᨙ)
      if (i + 1 < lontaraText.length) {
        String pair = lontaraText.substring(i, i + 2);
        if (reverseMap.containsKey(pair)) {
          rawLatin += reverseMap[pair]!;
          i++; // lompat satu karena sudah pakai 2 char
          continue;
        }
      }

      String char = lontaraText[i];

      // Tangani glottal
      if (char == 'ᨛ') {
        rawLatin += "'";
        continue;
      }

      if (reverseMap.containsKey(char)) {
        rawLatin += reverseMap[char]!;
      } else {
        rawLatin += char;
      }
    }

    // Koreksi Vokal Ganda (Penting!)
    // Karena 'ki' di map kita adalah 'ᨀᨗ' (satu paket string),
    // tapi kalau inputnya terpisah 'ᨀ' + 'ᨗ', hasilnya bisa jadi 'kai'
    // Kode di bawah ini merapikan itu.
    String cleanLatin = rawLatin
        .replaceAll("aa", "a") // ka + a -> ka
        .replaceAll("ai", "i") // ka + i -> ki
        .replaceAll("au", "u") // ka + u -> ku
        .replaceAll("ae", "e") // ka + e -> ke
        .replaceAll("ao", "o") // ka + o -> ko
        .replaceAll("aê", "ê"); // ka + ê -> kê

    // Terjemahkan ke Indonesia (Cari di Word Dictionary)
    List<String> words = cleanLatin.split(' ');
    List<String> indoWords = [];

    for (String word in words) {
      String translated = "?";
      // Cari key di wordDictionary yang punya value == word
      var entry = wordDictionary.entries.firstWhere(
        (element) => element.value == word,
        orElse: () => const MapEntry("", ""),
      );

      if (entry.key.isNotEmpty) {
        translated = entry.key; // Ketemu artinya
      } else {
        translated = word; // Tidak ketemu
      }
      indoWords.add(translated);
    }

    return {'latin': cleanLatin, 'indo': indoWords.join(' ')};
  }
}
