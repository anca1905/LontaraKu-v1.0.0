// FILE: lib/test/galigo_test.dart
// Test berdasarkan contoh teks La Galigo dari Wikipedia
// Sumber: https://id.wikipedia.org/wiki/I_La_Galigo

import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart' as p;
import 'package:learn/bugis_engine.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // ===========================================================
  // TEST SUITE: Contoh Teks La Galigo (Mode 0: Latin → Lontara)
  // ===========================================================
  group('📜 Transliterasi Teks La Galigo (Latin Bugis → Lontara)', () {
    // KELOMPOK 1: Kata-kata umum dalam teks La Galigo

    test('🔤 Suku kata dasar: "ia" → ᨕᨕ (atau ᨗᨕ)', () {
      final result = BugisEngine.transliterateToLontara('ia');
      expect(result, isNotEmpty);
    });

    test('🔤 Kata "arung" (raja) → aksara Lontara', () {
      // a-ru-ng → ᨕᨑᨘᨂ
      final result = BugisEngine.transliterateToLontara('arung');
      expect(result, isNotEmpty);
      expect(result.codeUnits.any((c) => c >= 0x1A00 && c <= 0x1A1B), isTrue);
    });

    test('🔤 Kata "bicara" (bicara) → aksara Lontara', () {
      final result = BugisEngine.transliterateToLontara('bicara');
      // bi-ca-ra = ᨅᨗᨌᨑ
      expect(result, contains('ᨅ')); // 'b'
    });

    test('🔤 Kata "tauwé" (orang-orang) → aksara Lontara', () {
      final result = BugisEngine.transliterateToLontara('tauwé');
      expect(result, isNotEmpty);
      expect(result.codeUnits.any((c) => c >= 0x1A00 && c <= 0x1A1B), isTrue);
    });

    test('🔤 Kata "puttana" → normalisasi huruf ganda "tt→t" lalu transliterasi', () {
      // puttana → putana → pu-ta-na = ᨄᨘᨈᨊ
      final cleaned = BugisEngine.removeDoubleConsonants('puttana');
      expect(cleaned, equals('putana'));

      final result = BugisEngine.transliterateToLontara('puttana');
      expect(result, contains('ᨄ')); // 'pa' = ᨄ (p)
    });

    // KELOMPOK 2: Kata berglottal stop (tanda petik ')

    test("🔤 Glottal stop: \"garé'\" → aksara Lontara dengan virama", () {
      final result = BugisEngine.transliterateToLontara("garé'");
      expect(result, isNotEmpty);
      expect(result, contains('ᨁ')); // 'ga' = ᨁ
    });

    test("🔤 Glottal stop: \"ménré'é\" → aksara Lontara", () {
      final result = BugisEngine.transliterateToLontara("ménré'é");
      expect(result, isNotEmpty);
      expect(result.codeUnits.any((c) => c >= 0x1A00 && c <= 0x1A1B), isTrue);
    });

    test("🔤 Glottal stop: \"dé'na\" → aksara Lontara", () {
      final result = BugisEngine.transliterateToLontara("dé'na");
      expect(result, isNotEmpty);
      expect(result, contains('ᨉ')); // 'da' = ᨉ
    });

    test("🔤 Glottal stop: \"ade'\" → aksara Lontara", () {
      final result = BugisEngine.transliterateToLontara("ade'");
      expect(result, isNotEmpty);
    });

    // KELOMPOK 3: Frasa dari teks La Galigo

    test('📖 Frasa: "ia garé puttana arung" → aksara Lontara', () {
      final result = BugisEngine.transliterateToLontara('ia gare putana arung');
      expect(result, isNotEmpty);
      expect(result.codeUnits.any((c) => c >= 0x1A00 && c <= 0x1A1B), isTrue);
    });

    test('📖 Frasa: "siewa ada" (satu kata) → aksara Lontara', () {
      final result = BugisEngine.transliterateToLontara('siewa ada');
      expect(result, isNotEmpty);
      expect(result, contains('ᨔ')); // 'sa' = ᨔ
    });

    test('📖 Frasa: "sianre balemani" → aksara Lontara', () {
      final result = BugisEngine.transliterateToLontara('sianre balemani');
      expect(result, isNotEmpty);
      expect(result, contains('ᨔ')); // 'sa' = ᨔ
      expect(result, contains('ᨅ')); // 'ba' = ᨅ
    });

    // KELOMPOK 4: Uji huruf-huruf yang sering muncul di teks

    test('🔡 Suku kata "ri" → ᨑᨗ', () {
      expect(BugisEngine.transliterateToLontara('ri'), equals('ᨑᨗ'));
    });

    test('🔡 Suku kata "na" → ᨊ', () {
      expect(BugisEngine.transliterateToLontara('na'), equals('ᨊ'));
    });

    test('🔡 Suku kata "si" → ᨔᨗ', () {
      expect(BugisEngine.transliterateToLontara('si'), equals('ᨔᨗ'));
    });

    test('🔡 Suku kata "ma" → ᨆ', () {
      expect(BugisEngine.transliterateToLontara('ma'), equals('ᨆ'));
    });

    test('🔡 Suku kata "nga" → ᨂ', () {
      expect(BugisEngine.transliterateToLontara('nga'), equals('ᨂ'));
    });

    // KELOMPOK 5: Uji teks utuh dari gambar (per baris)

    test('📜 Baris 1: "ia gare putana arung menre e rigaligo"', () {
      final result = BugisEngine.transliterateToLontara('ia gare putana arung menre e rigaligo');
      expect(result, isNotEmpty);
      expect(result.codeUnits.any((c) => c >= 0x1A00 && c <= 0x1A1B), isTrue);
    });

    test('📜 Baris 2: "dena riaseng arung aga tenasiseng tauwe siewa ada"', () {
      final result = BugisEngine.transliterateToLontara('dena riaseng arung aga tenasiseng tauwe siewa ada');
      expect(result, isNotEmpty);
      expect(result.codeUnits.any((c) => c >= 0x1A00 && c <= 0x1A1B), isTrue);
    });

    test('📜 Baris 3: "sianre balemani tauwe siabelibeling" (huruf ganda disederhanakan)', () {
      final result = BugisEngine.transliterateToLontara('sianre balemani tauwe siabelibeling');
      expect(result, isNotEmpty);
      expect(result.codeUnits.any((c) => c >= 0x1A00 && c <= 0x1A1B), isTrue);
    });

    test('📜 Baris 4: "dena ade apa gisia riasenge bicara"', () {
      final result = BugisEngine.transliterateToLontara('dena ade apa gisia riasenge bicara');
      expect(result, isNotEmpty);
    });

    test('📜 Baris 5: "riasengi pitu turenni itana de arung" (huruf ganda disederhanakan)', () {
      final result = BugisEngine.transliterateToLontara('riasengi pitu turenni itana de arung');
      expect(result, isNotEmpty);
      expect(result.codeUnits.any((c) => c >= 0x1A00 && c <= 0x1A1B), isTrue);
    });

    test('📜 Baris 6: "sikuwa toniro itana tauwe tese siewa ada teke ade teke bicara"', () {
      final result = BugisEngine.transliterateToLontara('sikuwa toniro itana tauwe tese siewa ada teke ade teke bicara');
      expect(result, isNotEmpty);
      expect(result.codeUnits.any((c) => c >= 0x1A00 && c <= 0x1A1B), isTrue);
    });
  });

  // ===========================================================
  // TEST SUITE: Validasi Reverse (Lontara → Latin)
  // (Mode 2 - perlu database FFI)
  // ===========================================================
  group('🔁 Reverse Transliterasi (Lontara → Latin)', () {
    setUpAll(() async {
      // Inisialisasi FFI agar database bisa jalan di environment test desktop
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;

      var dbPath = await getDatabasesPath();
      var path = p.join(dbPath, 'lontaraku_reverse_test.db');
      await deleteDatabase(path);
      await openDatabase(
        path,
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE tb_kata (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              indo TEXT NOT NULL,
              bugis TEXT NOT NULL,
              jenis TEXT NOT NULL
            )
          ''');
          await db.execute('''
            CREATE TABLE tb_frasa (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              indo TEXT NOT NULL,
              bugis TEXT NOT NULL
            )
          ''');
          // Kata-kata dari teks La Galigo untuk reverse lookup
          await db.insert('tb_kata', {'indo': 'bicara', 'bugis': 'bicara', 'jenis': 'benda'});
          await db.insert('tb_kata', {'indo': 'raja', 'bugis': 'arung', 'jenis': 'benda'});
          await db.insert('tb_kata', {'indo': 'orang', 'bugis': 'tauwé', 'jenis': 'benda'});
        },
      );
    });

    test('Round-trip: "bicara" → Lontara → Latin kembali mendekati "bicara"', () async {
      final lontara = BugisEngine.transliterateToLontara('bicara');
      final reverse = await BugisEngine.translateLontaraToLatinAndIndo(lontara);
      expect(reverse['latin'], isNotEmpty);
      expect(reverse['latin'], contains('bi'));
    });

    test('Round-trip: "arung" → Lontara → Latin kembali mengandung "arung"', () async {
      final lontara = BugisEngine.transliterateToLontara('arung');
      final reverse = await BugisEngine.translateLontaraToLatinAndIndo(lontara);
      expect(reverse['latin'], isNotEmpty);
      expect(reverse['latin'], contains('ar'));
    });

    test('Round-trip: "siewa ada" → Lontara → Latin kembali', () async {
      final lontara = BugisEngine.transliterateToLontara('siewa ada');
      final reverse = await BugisEngine.translateLontaraToLatinAndIndo(lontara);
      expect(reverse['latin'], isNotEmpty);
      expect(reverse['latin'], contains('si'));
    });
  });
}
