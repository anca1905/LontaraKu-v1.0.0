import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';
// GANTI 'learn' DENGAN NAMA PROYEK KAMU
import 'package:learn/bugis_engine.dart';

void main() {
  // 1. INI SOLUSI ERROR "Binding has not yet been initialized"
  TestWidgetsFlutterBinding.ensureInitialized();

  // Setup Database Tiruan (Supaya tes jalan di laptop tanpa HP)
  setUpAll(() async {
    // Inisialisasi Database Driver untuk Laptop (Windows/Mac)
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    // KITA ISI DATA MANUAL KHUSUS UNTUK TES
    // (Karena unit test susah baca file assets .db yang asli)
    var dbPath = await getDatabasesPath();
    var path = join(dbPath, "lontaraku.db");

    // Hapus database lama biar bersih
    await deleteDatabase(path);

    // Buka database baru
    var db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Buat Tabel Frasa
        await db.execute('''
        CREATE TABLE tb_frasa (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          indo TEXT NOT NULL,
          bugis TEXT NOT NULL
        )
      ''');

        // Buat Tabel Kata
        await db.execute('''
        CREATE TABLE tb_kata (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          indo TEXT NOT NULL,
          bugis TEXT NOT NULL,
          jenis TEXT NOT NULL
        )
      ''');

        // --- MASUKKAN DATA DUMMY (Sesuai Skenario Test Saja) ---

        // Data untuk Skenario 2 (Kepemilikan)
        await db.insert('tb_kata', {
          'indo': 'rumah',
          'bugis': 'bola',
          'jenis': 'benda',
        });
        await db.insert('tb_kata', {
          'indo': 'uang',
          'bugis': 'doi',
          'jenis': 'benda',
        });

        // Data untuk Skenario 3 (Subjek)
        await db.insert('tb_kata', {
          'indo': 'makan',
          'bugis': 'manre',
          'jenis': 'kerja',
        });
        await db.insert('tb_kata', {
          'indo': 'minum',
          'bugis': 'minung',
          'jenis': 'kerja',
        });

        // Data untuk Skenario 4 (Frasa)
        await db.insert('tb_frasa', {
          'indo': 'apa kabar',
          'bugis': 'aga kareba',
        });

        // Data untuk Skenario 5 (Kata Dasar)
        await db.insert('tb_kata', {
          'indo': 'tidur',
          'bugis': 'tinro',
          'jenis': 'kerja',
        });

        // Kata Bantu (Wajib ada biar logic jalan)
        await db.insert('tb_kata', {
          'indo': 'saya',
          'bugis': 'iyya',
          'jenis': 'umum',
        });
        await db.insert('tb_kata', {
          'indo': 'kamu',
          'bugis': 'idi',
          'jenis': 'umum',
        });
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
    test('Hybrid Rule: Subjek (Saya + Verb -> -ka\')', () async {
      var result = await BugisEngine.smartTranslateIndoToBugis('saya makan');
      expect(result['latin'], "manreka'");
    });

    test('Hybrid Rule: Subjek (Saya + Minum -> -ka\')', () async {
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
  });
}
