// FILE: lib/bugis_engine.dart
import 'database_helper.dart';

class BugisEngine {
  // ==========================================================
  // BAGIAN 1: Mapping Huruf (KAMUS HURUF)
  // Tabel konversi suku kata Latin Bugis -> aksara Lontara (Unicode)
  // ==========================================================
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

    // Huruf Mati & Glottal
    'a': 'ᨕ', 'b': 'ᨅ', 'c': 'ᨌ', 'd': 'ᨉ', 'g': 'ᨁ', 'h': 'ᨖ', 'j': 'ᨍ',
    'k': 'ᨀ', 'l': 'ᨒ', 'm': 'ᨆ', 'n': 'ᨊ', 'p': 'ᨄ', 'r': 'ᨑ', 's': 'ᨔ',
    't': 'ᨈ', 'w': 'ᨓ', 'y': 'ᨐ',
    "ka'": "ᨀᨛ", "ga'": "ᨁᨛ", "pa'": "ᨄᨛ", "ba'": "ᨅᨛ", "ma'": "ᨆᨛ",
    "ta'": "ᨈᨛ", "da'": "ᨉᨛ", "na'": "ᨊᨛ", "ca'": "ᨌᨛ", "ja'": "ᨍᨛ",
    "ya'": "ᨐᨛ",
    "ra'": "ᨑᨛ",
    "la'": "ᨒᨛ",
    "wa'": "ᨓᨛ",
    "sa'": "ᨔᨛ",
    "ha'": "ᨖᨛ",

    // Vokal Saja
    'i': 'ᨕᨗ', 'u': 'ᨕᨘ', 'e': 'ᨕᨙ', 'o': 'ᨕᨚ', 'ê': 'ᨕᨛ',
  };

  // ==========================================================
  // BAGIAN 2: LOGIC RULE-BASED MACHINE TRANSLATION (RBMT)
  // ==========================================================

  // --------------------------------------------------------------
  // NORMALISASI LOGAT KOLAKA
  // Mengubah konstruksi bahasa logat Kolaka menjadi Bahasa Indonesia
  // baku agar bisa diproses oleh mesin RBMT.
  //
  // Aturan (urutan penting — yang lebih spesifik diproses lebih dulu):
  //   1. Kosakata slang khusus Kolaka (mapping eksplisit)
  //   2. Frasa "[kata] ka" = saya [kata]  (makan ka → saya makan)
  //   3. Frasa "[kata] ki" = kamu [kata]  (pergi ki → kamu pergi)
  //   4. Partikel "ji" → saja
  // --------------------------------------------------------------
  static String normalizeKolakaDialect(String text) {
    String result = text.toLowerCase().trim();

    // ----- 1. KOSAKATA SLANG KOLAKA (frasa khusus, proses paling awal) -----
    // Urutan: frasa lebih panjang/spesifik didahulukan sebelum kata tunggal
    final Map<String, String> kolakaVocab = {
      // Frasa keinginan
      'mauka makan': 'saya mau makan',
      'mauka minum': 'saya mau minum',
      'mauka pergi': 'saya mau pergi',
      'mauka tidur': 'saya mau tidur',
      'mauka pulang': 'saya mau pulang',
      'mauka beli': 'saya mau beli',
      // 'maukan' harus sebelum 'mauka' agar tidak terpotong lebih dulu
      'maukan': 'saya mau',
      'mauka': 'saya mau',

      // Negasi & konfirmasi
      'tau kgk': 'tahu tidak',
      'tau kah': 'tahu tidak',
      'tau ndak': 'tahu tidak',
      'iya ji': 'iya saja',
      'tidak ji': 'tidak apa-apa',
      'sama ji': 'sama saja',
      'biasa ji': 'biasa saja',
      'begitu ji': 'begitu saja',

      // Cara / keterangan
      'kek gitu': 'seperti itu',
      'kayak gitu': 'seperti itu',
      'kek itu': 'seperti itu',
      'macam mana': 'bagaimana',
      'sama kah': 'sama tidak',

      // Kata ganti & sapaan khas Kolaka
      'awak': 'saya',
      'ikaw': 'kamu',

      // Negasi tunggal
      'kgk': 'tidak',
      'gak': 'tidak',
      'ndak': 'tidak',
      'nda': 'tidak',
      'tdk': 'tidak',
      'tak': 'tidak',
    };

    // Ganti frasa/kata dari mapping di atas
    kolakaVocab.forEach((kolaka, baku) {
      result = result.replaceAll(kolaka, baku);
    });

    // ----- 2. SUFIKS "ka" → SUBJEK SAYA (makan ka → saya makan) -----
    // Pola: kata kerja + spasi + "ka" di akhir kelompok kata
    // Hati-hati: "ka" ini hanya valid jika diawali kata (bukan bagian kata lain)
    result = result.replaceAllMapped(
      RegExp(r'\b([a-z]+)\s+ka\b'),
      (m) => 'saya ${m[1]}',
    );

    // ----- 3. SUFIKS "ki" → SUBJEK KAMU (pergi ki → kamu pergi) -----
    result = result.replaceAllMapped(
      RegExp(r'\b([a-z]+)\s+ki\b'),
      (m) => 'kamu ${m[1]}',
    );

    // ----- 4. PARTIKEL "ji" → "saja" -----
    result = result.replaceAll(RegExp(r'\bji\b'), 'saja');

    return result;
  }

  // Menghapus konsonan ganda (misal: tt -> t, bb -> b)
  // Diperlukan sebelum transliterasi karena aksara Lontara tidak mengenal konsonan ganda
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

  // Stemming sederhana Bahasa Indonesia: memotong imbuhan (me-, ber-, di-, dll.)
  // agar kata dasar bisa dicari di database SQLite
  static String stemIndoWord(String word) {
    // Exception khusus
    if (word.startsWith('mempesona')) return 'pesona';
    if (word.startsWith('memper')) return word.substring(6);

    // Kembalikan huruf P yang luluh (mem- + vokal = p + vokal)
    if (word.startsWith('mem') && word.length > 3) {
      String next = word[3];
      if (['a', 'i', 'u', 'e', 'o'].contains(next)) {
        return 'p' + word.substring(3); // memukul -> pukul
      }
      return word.substring(3); // membaca -> baca
    }

    // Kembalikan huruf K yang luluh (meng- + konsonan = k + konsonan)
    // Jika meng- diikuti vokal, vokal tetap (mengambil -> ambil)
    if (word.startsWith('meng') && word.length > 4) {
      String next = word[4];
      if (!['a', 'i', 'u', 'e', 'o'].contains(next)) {
        return 'k' + word.substring(4); // mengirim -> kirim
      }
      return word.substring(4); // mengambil -> ambil
    }

    if (word.startsWith('meny')) return 's' + word.substring(4); // menyapu -> sapu

    // Kembalikan huruf T yang luluh (men- + vokal = t + vokal)
    if (word.startsWith('men') && word.length > 3) {
      String next = word[3];
      if (['a', 'i', 'u', 'e', 'o'].contains(next)) {
        return 't' + word.substring(3); // menulis -> tulis
      }
      return word.substring(3); // mendapat -> dapat
    }

    if (word.startsWith('me')) return word.substring(2);
    if (word.startsWith('ber')) return word.substring(3);
    if (word.startsWith('di')) return word.substring(2);
    return word;
  }

  // Menerapkan afiksasi Bugis Bone (Rule-Based):
  // - Awalan aktif (ma- + konsonan ganda) untuk kata kerja berawalan me-
  // - Awalan pasif (na-) untuk kata kerja berawalan di-
  static String applyBugisAffix(
    String bugisWord,
    String jenis,
    String originalIndoWord,
  ) {
    String result = bugisWord;
    bool isKerja = (jenis == 'kerja' || jenis == 'umum');

    // ATURAN 1: Awalan Aktif (me-, mem-, men-, meng-)
    bool hasAwalanMe =
        originalIndoWord.startsWith('me') ||
        originalIndoWord.startsWith('mem') ||
        originalIndoWord.startsWith('men') ||
        originalIndoWord.startsWith('meng');

    if (isKerja && hasAwalanMe) {
      String firstChar = bugisWord[0].toLowerCase();
      List<String> vocal = ['a', 'i', 'u', 'e', 'o', 'ê'];

      if (!vocal.contains(firstChar)) {
        // Diawali konsonan: gandakan konsonan + 'ma' (baca -> mabbaca)
        result = "ma" + firstChar + bugisWord;
      } else {
        // Diawali vokal: tambah 'm' (anre -> manre)
        result = "m" + bugisWord;
      }
    }

    // ATURAN 2: Awalan Pasif (di-)
    // "dikenai laku" (dibaca -> nabaca, dijual -> nabalu)
    if (isKerja && originalIndoWord.startsWith('di')) {
      result = "na" + bugisWord;
    }

    return result;
  }

  // Fungsi utama terjemahan: Indonesia -> Bugis (Latin + Lontara)
  // Urutan prioritas: Frasa (phrase-based) -> Per Kata + Morfologi + Sintaksis
  static Future<Map<String, String>> smartTranslateIndoToBugis(
    String text,
  ) async {
    // Normalisasi logat Kolaka ke Bahasa Indonesia baku sebelum proses RBMT
    String input = normalizeKolakaDialect(text);
    if (input.isEmpty) return {'latin': '', 'lontara': ''};

    try {
      final db = DatabaseHelper();

      // 1. CEK FRASA (Phrase-Based Lookup)
      String? frasaBugis = await db.getFrasa(input);
      if (frasaBugis != null) {
        String resLontara = transliterateToLontara(frasaBugis);
        return {'latin': frasaBugis, 'lontara': resLontara};
      }

      // 2. CEK PER KATA (Dictionary-Based + Rule-Based MorphoSyntax)
      List<String> words = input.split(' ');
      List<String> resultWords = [];

      for (int i = 0; i < words.length; i++) {
        String currentIndo = words[i].replaceAll(RegExp(r'[^\w\s]'), '');
        String? nextIndo = (i + 1 < words.length)
            ? words[i + 1].replaceAll(RegExp(r'[^\w\s]'), '')
            : null;

        // Stemming untuk memotong awalan Indonesia
        String baseWord = stemIndoWord(currentIndo);
        var dataKata = await db.getKata(baseWord);

        // Jika hasil stemming tidak ada di database, coba kata utuhnya
        if (dataKata == null && baseWord != currentIndo) {
          dataKata = await db.getKata(currentIndo);
        }

        if (dataKata != null) {
          String bugisWord = dataKata['bugis'] as String;
          String jenis = dataKata['jenis'] as String;

          // Terapkan rule morfologi (afiksasi)
          String processedWord = applyBugisAffix(bugisWord, jenis, currentIndo);

          // LOGIKA SINTAKSIS: Enklitik kepemilikan pada kata benda
          if (jenis == 'benda') {
            if (nextIndo == 'saya' || nextIndo == 'aku') {
              resultWords.add("${processedWord}ku");
              i++; // Lompat kata berikutnya
            } else if (nextIndo == 'kamu' || nextIndo == 'mu') {
              resultWords.add("${processedWord}mu");
              i++;
            } else if (nextIndo == 'dia') {
              resultWords.add("${processedWord}na");
              i++;
            } else {
              resultWords.add(processedWord);
            }

          // ENKLITIK SAYA: Verb + -ka' (saya makan -> manreka')
          } else if (currentIndo == 'saya' || currentIndo == 'aku') {
            if (nextIndo != null) {
              String nextBase = stemIndoWord(nextIndo);
              var nextData = await db.getKata(nextBase);
              if (nextData == null) nextData = await db.getKata(nextIndo);

              if (nextData != null && nextData['jenis'] == 'kerja') {
                String processedNext = applyBugisAffix(
                  nextData['bugis'],
                  nextData['jenis'],
                  nextIndo,
                );
                resultWords.add("${processedNext}ka'");
                i++; // Membalik tata bahasa (Sintaksis)
              } else {
                resultWords.add("iyya");
              }
            } else {
              resultWords.add("iyya");
            }

          // ENKLITIK KAMU: Verb + -ko (kamu makan -> manreko)
          } else if (currentIndo == 'kamu' || currentIndo == 'engkau') {
            if (nextIndo != null) {
              String nextBase = stemIndoWord(nextIndo);
              var nextData = await db.getKata(nextBase);
              if (nextData == null) nextData = await db.getKata(nextIndo);

              if (nextData != null && nextData['jenis'] == 'kerja') {
                String processedNext = applyBugisAffix(
                  nextData['bugis'],
                  nextData['jenis'],
                  nextIndo,
                );
                resultWords.add("${processedNext}ko");
                i++; // Lompati kata kerja
              } else {
                resultWords.add("idi");
              }
            } else {
              resultWords.add("idi");
            }

          // ENKLITIK DIA: Verb + -i (dia makan -> manrei)
          } else if (currentIndo == 'dia' || currentIndo == 'ia') {
            if (nextIndo != null) {
              String nextBase = stemIndoWord(nextIndo);
              var nextData = await db.getKata(nextBase);
              if (nextData == null) nextData = await db.getKata(nextIndo);

              if (nextData != null && nextData['jenis'] == 'kerja') {
                String processedNext = applyBugisAffix(
                  nextData['bugis'],
                  nextData['jenis'],
                  nextIndo,
                );
                resultWords.add("${processedNext}i");
                i++; // Lompati kata kerja
              } else {
                resultWords.add("iya");
              }
            } else {
              resultWords.add("iya");
            }
          } else {
            resultWords.add(processedWord);
          }
        } else {
          // Fallback: kata tidak ditemukan di database, gunakan apa adanya
          resultWords.add(currentIndo);
        }
      }

      String finalLatin = resultWords.join(' ');
      String finalLontara = transliterateToLontara(finalLatin);

      return {'latin': finalLatin, 'lontara': finalLontara};
    } catch (e) {
      print("--- [ERROR FATAL] Gagal Terjemah: $e ---");
      return {'latin': 'Error Database', 'lontara': 'Error'};
    }
  }

  // ==========================================================
  // BAGIAN 3: FUNGSI TRANSLITERASI (String Manipulation)
  // Mengubah teks Latin Bugis menjadi aksara Lontara karakter per karakter
  // ==========================================================
  static String transliterateToLontara(String text) {
    String cleanInput = removeDoubleConsonants(text);
    String result = "";
    int i = 0;

    while (i < cleanInput.length) {
      bool found = false;
      // Coba cocokkan dari suku kata terpanjang (4 char) ke terpendek (1 char)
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
        result += cleanInput[i];
        i++;
      }
    }
    return result;
  }

  // ==========================================================
  // BAGIAN 4: REVERSE (LONTARA -> LATIN & INDO)
  // Mengubah aksara Lontara kembali ke Latin, lalu cari artinya ke Indonesia
  // ==========================================================
  static Future<Map<String, String>> translateLontaraToLatinAndIndo(
    String lontaraText,
  ) async {
    if (lontaraText.isEmpty) return {'latin': '', 'indo': ''};

    // 1. Buat reverse map: dari aksara Lontara -> suku kata Latin
    Map<String, String> reverseMap = {};
    syllableMap.forEach((k, v) {
      // Prioritaskan suku kata lebih panjang jika value sama
      if (!reverseMap.containsKey(v) || k.length > reverseMap[v]!.length) {
        reverseMap[v] = k;
      }
    });
    reverseMap['ᨛ'] = "'"; // Tambahan khusus tanda glottal/petik

    // 2. Transliterasi: Lontara -> Latin
    String rawLatin = "";
    int i = 0;

    while (i < lontaraText.length) {
      bool found = false;

      // Cek 2 karakter sekaligus (huruf dasar + vokal: ᨀ + ᨗ = ki)
      if (i + 1 < lontaraText.length) {
        String pair = lontaraText.substring(i, i + 2);
        if (reverseMap.containsKey(pair)) {
          rawLatin += reverseMap[pair]!;
          i += 2;
          found = true;
          continue;
        }
      }

      // Cek 1 karakter
      if (!found) {
        String char = lontaraText[i];
        if (reverseMap.containsKey(char)) {
          rawLatin += reverseMap[char]!;
        } else {
          rawLatin += char; // Biarkan karakter asli (misal spasi)
        }
        i++;
      }
    }

    // 3. Bersihkan vokal ganda yang muncul dari transliterasi Lontara -> Latin
    String cleanLatin = rawLatin
        .replaceAll("aa", "a")
        .replaceAll("ai", "i")
        .replaceAll("au", "u")
        .replaceAll("ae", "e")
        .replaceAll("ao", "o")
        .replaceAll("aê", "ê")
        .replaceAll("a'", "'");

    // 4. Cari arti ke database per kata (Bugis Latin -> Indonesia)
    final db = DatabaseHelper();
    List<String> words = cleanLatin.split(' ');
    List<String> indoResult = [];

    for (String word in words) {
      String cleanWord = word.replaceAll(RegExp(r"[^a-zA-Z0-9']"), "");
      if (cleanWord.isEmpty) continue;

      // Reverse stemming Bugis: potong akhiran/enklitik untuk cari kata dasar
      String baseWord = cleanWord;
      String prefixIndo = "";
      String suffixIndo = "";

      if (cleanWord.endsWith("ku")) {
        baseWord = cleanWord.substring(0, cleanWord.length - 2);
        suffixIndo = "ku";
      } else if (cleanWord.endsWith("nu")) {
        baseWord = cleanWord.substring(0, cleanWord.length - 2);
        suffixIndo = "mu";
      } else if (cleanWord.endsWith("mu")) {
        baseWord = cleanWord.substring(0, cleanWord.length - 2);
        suffixIndo = "mu";
      } else if (cleanWord.endsWith("na")) {
        baseWord = cleanWord.substring(0, cleanWord.length - 2);
        suffixIndo = "nya";
      } else if (cleanWord.endsWith("ka'")) {
        baseWord = cleanWord.substring(0, cleanWord.length - 3);
        prefixIndo = "saya ";
      } else if (cleanWord.endsWith("ko")) {
        baseWord = cleanWord.substring(0, cleanWord.length - 2);
        prefixIndo = "kamu ";
      } else if (cleanWord.endsWith("i") && cleanWord.length > 3) {
        baseWord = cleanWord.substring(0, cleanWord.length - 1);
        prefixIndo = "dia ";
      }

      // Cari kata utuh dulu; jika tidak ada, cari kata dasarnya
      var data = await db.getArtiBugis(cleanWord);

      if (data != null) {
        indoResult.add(data['indo']);
      } else {
        var dataBase = await db.getArtiBugis(baseWord);

        if (dataBase != null) {
          // Gabungkan: awalan + arti dasar + akhiran
          String artiIndo = prefixIndo + dataBase['indo'] + suffixIndo;
          indoResult.add(artiIndo);
        } else {
          // Kata tidak ditemukan, kembalikan kata aslinya
          indoResult.add(cleanWord);
        }
      }
    }

    return {'latin': cleanLatin, 'indo': indoResult.join(' ')};
  }
}
