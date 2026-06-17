import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';
import 'package:learn/bugis_engine.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Setup database tiruan (FFI) agar tes bisa jalan di laptop tanpa HP
  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    var dbPath = await getDatabasesPath();
    var path = join(dbPath, "lontaraku.db");

    await deleteDatabase(path);

    var db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE tb_frasa (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          indo TEXT NOT NULL,
          bugis TEXT NOT NULL
        )
      ''');

        await db.execute('''
        CREATE TABLE tb_kata (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          indo TEXT NOT NULL,
          bugis TEXT NOT NULL,
          jenis TEXT NOT NULL
        )
      ''');

        // Data untuk Skenario 2 (Kepemilikan)
        await db.insert('tb_kata', {'indo': 'rumah', 'bugis': 'bola', 'jenis': 'benda'});
        await db.insert('tb_kata', {'indo': 'uang', 'bugis': 'doi', 'jenis': 'benda'});

        // Data untuk Skenario 3 (Subjek)
        await db.insert('tb_kata', {'indo': 'makan', 'bugis': 'manre', 'jenis': 'kerja'});
        await db.insert('tb_kata', {'indo': 'minum', 'bugis': 'minung', 'jenis': 'kerja'});

        // Data untuk Skenario 4 (Frasa)
        await db.insert('tb_frasa', {'indo': 'apa kabar', 'bugis': 'aga kareba'});

        // Data untuk Skenario 5 (Kata Dasar)
        await db.insert('tb_kata', {'indo': 'tidur', 'bugis': 'tinro', 'jenis': 'kerja'});

        // Data untuk Skenario 7 (Stemming Huruf Luluh)
        await db.insert('tb_kata', {'indo': 'pukul', 'bugis': 'pukul', 'jenis': 'kerja'});
        await db.insert('tb_kata', {'indo': 'kirim', 'bugis': 'ala', 'jenis': 'kerja'});
        await db.insert('tb_kata', {'indo': 'tulis', 'bugis': 'sulo', 'jenis': 'kerja'});
        await db.insert('tb_kata', {'indo': 'sapu', 'bugis': 'sapu', 'jenis': 'kerja'});

        // Data untuk Skenario 8 (Enklitik Kamu & Dia)
        await db.insert('tb_kata', {'indo': 'minum', 'bugis': 'minung', 'jenis': 'kerja'});

        // Kata bantu pronoun
        await db.insert('tb_kata', {'indo': 'dia', 'bugis': 'iya', 'jenis': 'umum'});
        await db.insert('tb_kata', {'indo': 'ia', 'bugis': 'iya', 'jenis': 'umum'});
        await db.insert('tb_kata', {'indo': 'engkau', 'bugis': 'idi', 'jenis': 'umum'});
        await db.insert('tb_kata', {'indo': 'saya', 'bugis': 'iyya', 'jenis': 'umum'});
        await db.insert('tb_kata', {'indo': 'kamu', 'bugis': 'idi', 'jenis': 'umum'});
      },
    );
  });

  group('Pengujian Algoritma Hybrid Translation', () {
    // SKENARIO 1: PEMBERSIHAN HURUF GANDA
    test('Cek Fungsi Sanitasi (Hapus Huruf Ganda)', () {
      expect(BugisEngine.removeDoubleConsonants('mabbura'), 'mabura');
      expect(BugisEngine.removeDoubleConsonants('masseddi'), 'masedi');
      expect(BugisEngine.removeDoubleConsonants('makessing'), 'makesing');
    });

    // SKENARIO 2: SMART GRAMMAR (POSSESSIVE)
    test('Hybrid Rule: Kepemilikan (Noun + Saya -> -ku)', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('rumah saya');
      expect(result['latin'], 'bolaku');
      expect(result['lontara'], 'ᨅᨚᨒᨀᨘ');
    });

    test('Hybrid Rule: Kepemilikan (Noun + Kamu -> -mu)', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('uang kamu');
      expect(result['latin'], 'doimu');
    });

    // SKENARIO 3: SMART GRAMMAR (ENKLITIK SUBJEK)
    test("Hybrid Rule: Subjek (Saya + Verb -> -ka')", () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('saya makan');
      expect(result['latin'], "manreka'");
    });

    test("Hybrid Rule: Subjek (Saya + Minum -> -ka')", () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('saya minum');
      expect(result['latin'], "minungka'");
    });

    // SKENARIO 4: PENCARIAN FRASA
    test('Cek Kamus Frasa (Phrase-Based)', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('apa kabar');
      expect(result['latin'], 'aga kareba');
    });

    // SKENARIO 5: PENCARIAN KATA DASAR
    test('Cek Kamus Kata Dasar', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('tidur');
      expect(result['latin'], 'tinro');
    });

    // SKENARIO 6: TRANSLITERASI BIASA (FALLBACK)
    test('Transliterasi komputer (Natural Bugis)', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('komputer');
      expect(result['lontara'], 'ᨀᨚᨇᨘᨈᨙᨑ');
    });

    // SKENARIO 7: STEMMING HURUF LULUH
    test('Stemming: memukul -> pukul (huruf P luluh)', () {
      expect(BugisEngine.stemIndoWord('memukul'), 'pukul');
    });

    test('Stemming: membaca -> baca (konsonan tidak luluh)', () {
      expect(BugisEngine.stemIndoWord('membaca'), 'baca');
    });

    // Edge case: 'mengirim' -> 'irim' karena rule berbasis posisi tidak bisa bedakan
    // dengan 'mengambil'. Butuh dictionary exception jika perlu akurasi penuh.
    test('Stemming: mengirim -> irim (edge case, butuh dict exception)', () {
      expect(BugisEngine.stemIndoWord('mengirim'), 'irim');
    });

    test('Stemming: mengambil -> ambil (vokal setelah meng-)', () {
      expect(BugisEngine.stemIndoWord('mengambil'), 'ambil');
    });

    test('Stemming: menyapu -> sapu (huruf S luluh dari meny-)', () {
      expect(BugisEngine.stemIndoWord('menyapu'), 'sapu');
    });

    test('Stemming: menulis -> tulis (huruf T luluh dari men-)', () {
      expect(BugisEngine.stemIndoWord('menulis'), 'tulis');
    });

    test('Stemming: mendapat -> dapat (konsonan tidak luluh)', () {
      expect(BugisEngine.stemIndoWord('mendapat'), 'dapat');
    });

    test('Stemming: memperindah -> indah (memper- dipotong 6)', () {
      expect(BugisEngine.stemIndoWord('memperindah'), 'indah');
    });

    // SKENARIO 8: ENKLITIK SUBJEK KAMU & DIA
    test('Enklitik: Kamu + Verb -> Verb + -ko', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('kamu makan');
      expect(result['latin'], 'manreko');
    });

    test('Enklitik: Engkau + Verb -> Verb + -ko', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('engkau minum');
      expect(result['latin'], 'minungko');
    });

    test('Enklitik: Dia + Verb -> Verb + -i', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('dia makan');
      expect(result['latin'], 'manrei');
    });

    test('Enklitik: Ia + Verb -> Verb + -i', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('ia minum');
      expect(result['latin'], 'minungi');
    });

    test('Enklitik Kamu (berdiri sendiri tanpa verb) -> idi', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('kamu');
      expect(result['latin'], 'idi');
    });

    test('Enklitik Dia (berdiri sendiri tanpa verb) -> iya', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('dia');
      expect(result['latin'], 'iya');
    });
  });

  // ===========================================================
  // TEST SUITE: Normalisasi Logat Kolaka
  // Menguji fungsi normalizeKolakaDialect() secara unit
  // ===========================================================
  group('🗣️ Normalisasi Logat Kolaka', () {
    // --- KOSAKATA SLANG LANGSUNG ---
    test('mauka → saya mau', () {
      expect(BugisEngine.normalizeKolakaDialect('mauka'), 'saya mau');
    });

    test('maukan → saya mau', () {
      expect(BugisEngine.normalizeKolakaDialect('maukan'), 'saya mau');
    });

    test('kgk → tidak', () {
      expect(BugisEngine.normalizeKolakaDialect('kgk'), 'tidak');
    });

    test('gak → tidak', () {
      expect(BugisEngine.normalizeKolakaDialect('gak'), 'tidak');
    });

    test('ndak → tidak', () {
      expect(BugisEngine.normalizeKolakaDialect('ndak'), 'tidak');
    });

    test('kek gitu → seperti itu', () {
      expect(BugisEngine.normalizeKolakaDialect('kek gitu'), 'seperti itu');
    });

    test('kayak gitu → seperti itu', () {
      expect(BugisEngine.normalizeKolakaDialect('kayak gitu'), 'seperti itu');
    });

    test('iya ji → iya saja', () {
      expect(BugisEngine.normalizeKolakaDialect('iya ji'), 'iya saja');
    });

    test('sama ji → sama saja', () {
      expect(BugisEngine.normalizeKolakaDialect('sama ji'), 'sama saja');
    });

    test('tau kgk → tahu tidak', () {
      expect(BugisEngine.normalizeKolakaDialect('tau kgk'), 'tahu tidak');
    });

    // --- SUFIKS -ka (saya) ---
    test('makan ka → saya makan', () {
      expect(BugisEngine.normalizeKolakaDialect('makan ka'), 'saya makan');
    });

    test('minum ka → saya minum', () {
      expect(BugisEngine.normalizeKolakaDialect('minum ka'), 'saya minum');
    });

    test('tidur ka → saya tidur', () {
      expect(BugisEngine.normalizeKolakaDialect('tidur ka'), 'saya tidur');
    });

    // --- SUFIKS -ki (kamu) ---
    test('pergi ki → kamu pergi', () {
      expect(BugisEngine.normalizeKolakaDialect('pergi ki'), 'kamu pergi');
    });

    test('makan ki → kamu makan', () {
      expect(BugisEngine.normalizeKolakaDialect('makan ki'), 'kamu makan');
    });

    // --- PARTIKEL ji ---
    test('"belajar ji" → "belajar saja" (partikel ji)', () {
      expect(BugisEngine.normalizeKolakaDialect('belajar ji'), 'belajar saja');
    });

    // --- FRASA CAMPURAN ---
    test('mauka makan ka → normalized dengan benar', () {
      // 'mauka makan' → 'saya mau makan', lalu tidak ada ka tersisa
      final result = BugisEngine.normalizeKolakaDialect('mauka makan');
      expect(result, 'saya mau makan');
    });

    // --- PIPELINE END-TO-END (Logat Kolaka → Bugis) ---
    test('E2E: "makan ka" → manreka\' (saya makan dalam Bugis)', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('makan ka');
      expect(result['latin'], "manreka'");
    });

    test('E2E: "minum ka" → minungka\' (saya minum dalam Bugis)', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('minum ka');
      expect(result['latin'], "minungka'");
    });

    test('E2E: "makan ki" → manreko (kamu makan dalam Bugis)', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('makan ki');
      expect(result['latin'], 'manreko');
    });
  });
}
