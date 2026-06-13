// FILE: lib/bugis_engine.dart
import 'database_helper.dart';

class BugisEngine {
  // ==========================================================
  // BAGIAN 1: Mapping Huruf (KAMUS HURUF)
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

  // --- FUNGSI BARU 1: STEMMING SEDERHANA BAHASA INDONESIA ---
  // Fungsi ini memotong imbuhan agar kata dasar bisa dicari di SQLite
  static String stemIndoWord(String word) {
    if (word.startsWith('meng')) return word.substring(4);
    if (word.startsWith('meny'))
      return 's' + word.substring(4); // menyapu -> sapu
    if (word.startsWith('mem')) return word.substring(3);
    if (word.startsWith('men')) return word.substring(3);
    if (word.startsWith('me')) return word.substring(2);
    if (word.startsWith('ber')) return word.substring(3);
    if (word.startsWith('di')) return word.substring(2);
    return word;
  }

  // --- FUNGSI BARU 2: PENERAP AFIKSASI BUGIS BONE (RULE-BASED) ---
  // Fungsi ini menerapkan awalan 'ma-', 'na-', dan huruf ganda berdasarkan morfologi Bugis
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
        // Jika diawali konsonan: gandakan konsonan + 'ma' (Contoh: baca -> mabbaca)
        result = "ma" + firstChar + bugisWord;
      } else {
        // Jika diawali vokal: tambah 'm' (Contoh: anre -> manre)
        result = "m" + bugisWord;
      }
    }

    // ATURAN 2: Awalan Pasif (di-)
    // Berfungsi sebagai "dikenai laku/tindakan" (Contoh: dibaca -> nabaca, dijual -> nabalu)
    if (isKerja && originalIndoWord.startsWith('di')) {
      result = "na" + bugisWord;
    }

    return result;
  }

  // --- FUNGSI UTAMA (REVISI RBMT LENGKAP) ---
  static Future<Map<String, String>> smartTranslateIndoToBugis(
    String text,
  ) async {
    print("--- [DEBUG] Mulai Terjemahkan: $text ---");

    String input = text.toLowerCase().trim();
    if (input.isEmpty) return {'latin': '', 'lontara': ''};

    try {
      final db = DatabaseHelper();

      // 1. CEK FRASA (Phrase-Based Lookup)
      String? frasaBugis = await db.getFrasa(input);
      if (frasaBugis != null) {
        print("--- [DEBUG] Ditemukan di Frasa: $frasaBugis ---");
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

        // Lakukan Stemming untuk memotong awalan Indonesia
        String baseWord = stemIndoWord(currentIndo);
        var dataKata = await db.getKata(baseWord);

        // Jika hasil potongan tidak ada di database, coba cari kata utuhnya
        if (dataKata == null && baseWord != currentIndo) {
          dataKata = await db.getKata(currentIndo);
        }

        if (dataKata != null) {
          String bugisWord = dataKata['bugis'] as String;
          String jenis = dataKata['jenis'] as String;

          // --- TERAPKAN RULE MORFOLOGI (AFIKSASI) ---
          String processedWord = applyBugisAffix(bugisWord, jenis, currentIndo);

          // --- LOGIKA SINTAKSIS (ENKLITIK SUBJEK/OBJEK) ---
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
          } else {
            resultWords.add(processedWord);
          }
        } else {
          // Fallback: Kata tidak ditemukan
          print("--- [DEBUG] Kata tidak ditemukan: $currentIndo ---");
          resultWords.add(currentIndo);
        }
      }

      String finalLatin = resultWords.join(' ');
      String finalLontara = transliterateToLontara(finalLatin);

      print("--- [DEBUG] Hasil Akhir: $finalLatin ---");
      return {'latin': finalLatin, 'lontara': finalLontara};
    } catch (e) {
      print("--- [ERROR FATAL] Gagal Terjemah: $e ---");
      return {'latin': 'Error Database', 'lontara': 'Error'};
    }
  }

  // ==========================================================
  // BAGIAN 3: FUNGSI TRANSLITERASI (String Manipulation)
  // ==========================================================
  static String transliterateToLontara(String text) {
    String cleanInput = removeDoubleConsonants(text);
    String result = "";
    int i = 0;

    while (i < cleanInput.length) {
      bool found = false;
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
  // ==========================================================
  static Future<Map<String, String>> translateLontaraToLatinAndIndo(
    String lontaraText,
  ) async {
    if (lontaraText.isEmpty) return {'latin': '', 'indo': ''};

    // 1. BUAT REVERSE MAP (Lontara -> Latin)
    // Kita balik syllableMap, dari value (aksara) menjadi key
    Map<String, String> reverseMap = {};
    syllableMap.forEach((k, v) {
      // Prioritaskan huruf yang lebih panjang jika ada value yang sama (meski jarang)
      if (!reverseMap.containsKey(v) || k.length > reverseMap[v]!.length) {
        reverseMap[v] = k;
      }
    });
    // Tambahan khusus untuk tanda petik/glottal
    reverseMap['ᨛ'] = "'";

    // 2. TRANSLITERASI (LONTARA KE LATIN)
    String rawLatin = "";
    int i = 0;

    // Perbaikan Looping Transliterasi
    while (i < lontaraText.length) {
      bool found = false;

      // Coba cek 2 karakter sekaligus (misal huruf dasar + vokal: ᨀ + ᨗ = ki)
      if (i + 1 < lontaraText.length) {
        String pair = lontaraText.substring(i, i + 2);
        if (reverseMap.containsKey(pair)) {
          rawLatin += reverseMap[pair]!;
          i += 2; // Lompat 2 karakter karena sudah terdeteksi sebagai pair
          found = true;
          continue;
        }
      }

      // Coba cek 1 karakter
      if (!found) {
        String char = lontaraText[i];
        if (reverseMap.containsKey(char)) {
          rawLatin += reverseMap[char]!;
        } else {
          rawLatin +=
              char; // Biarkan karakter asli jika tidak ada di map (misal spasi)
        }
        i++; // Lompat 1 karakter
      }
    }

    // 3. RAPIIKAN HASIL LATIN
    // Hilangkan vokal ganda yang sering muncul dari transliterasi Lontara ke Latin
    String cleanLatin = rawLatin
        .replaceAll("aa", "a")
        .replaceAll("ai", "i")
        .replaceAll("au", "u")
        .replaceAll("ae", "e")
        .replaceAll("ao", "o")
        .replaceAll("aê", "ê")
        .replaceAll("a'", "'"); // Tambahan: perbaiki a' menjadi ' saja

    // 4. CARI ARTI KE DATABASE (Per Kata)
    final db = DatabaseHelper();
    List<String> words = cleanLatin.split(' ');
    List<String> indoResult = [];

    for (String word in words) {
      // Bersihkan kata dari tanda baca kecuali petik satu
      String cleanWord = word.replaceAll(RegExp(r"[^a-zA-Z0-9']"), "");
      if (cleanWord.isEmpty)
        continue; // Skip jika jadi kosong setelah dibersihkan

      // --- LOGIKA BARU: REVERSE STEMMING BUGIS -> INDO ---
      String baseWord = cleanWord;
      String prefixIndo = "";
      String suffixIndo = "";

      // Memeriksa dan memotong akhiran (enklitik/sufiks) bahasa Bugis
      if (cleanWord.endsWith("ku")) {
        baseWord = cleanWord.substring(0, cleanWord.length - 2);
        suffixIndo = "ku";
      } else if (cleanWord.endsWith("mu")) {
        baseWord = cleanWord.substring(0, cleanWord.length - 2);
        suffixIndo = "mu";
      } else if (cleanWord.endsWith("na")) {
        baseWord = cleanWord.substring(0, cleanWord.length - 2);
        suffixIndo = "nya";
      } else if (cleanWord.endsWith("ka'")) {
        baseWord = cleanWord.substring(0, cleanWord.length - 3);
        prefixIndo = "saya ";
      }

      // 1. Coba cari kata utuhnya terlebih dahulu
      var data = await db.getArtiBugis(cleanWord);

      if (data != null) {
        indoResult.add(data['indo']);
      } else {
        // 2. Jika kata utuh tidak ditemukan, cari kata dasarnya
        var dataBase = await db.getArtiBugis(baseWord);

        if (dataBase != null) {
          // Gabungkan: awalan + arti dasar + akhiran
          String artiIndo = prefixIndo + dataBase['indo'] + suffixIndo;
          indoResult.add(artiIndo);
        } else {
          // 3. Jika tetap tidak ada, kembalikan kata aslinya
          indoResult.add(cleanWord);
        }
      }
    }

    return {'latin': cleanLatin, 'indo': indoResult.join(' ')};
  }
}
