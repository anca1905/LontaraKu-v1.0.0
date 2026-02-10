import 'package:flutter_test/flutter_test.dart';
// GANTI 'learn' DENGAN NAMA PROYEK KAMU
// Contoh: import 'package:skripsi_arsyad/bugis_engine.dart';
import 'package:learn/bugis_engine.dart';

void main() {
  group('Pengujian Algoritma Hybrid Translation', () {
    // ============================================
    // SKENARIO 1: PEMBERSIHAN HURUF GANDA (GEMINASI)
    // ============================================
    test('Cek Fungsi Sanitasi (Hapus Huruf Ganda)', () {
      // Kasus 1: Huruf 'bb' harus jadi 'b'
      expect(BugisEngine.removeDoubleConsonants('mabbura'), 'mabura');

      // Kasus 2: Huruf 'ss' dan 'dd' harus jadi 's' dan 'd'
      expect(BugisEngine.removeDoubleConsonants('masseddi'), 'masedi');

      // Kasus 3: Huruf 'kk' harus jadi 'k'
      expect(BugisEngine.removeDoubleConsonants('makessing'), 'makesing');
    });

    // ============================================
    // SKENARIO 2: SMART GRAMMAR (POSSESSIVE)
    // Aturan: Kata Benda + Saya = Akhiran -ku
    // ============================================
    test('Hybrid Rule: Kepemilikan (Noun + Saya -> -ku)', () {
      var result = BugisEngine.smartTranslateIndoToBugis('rumah saya');

      // Harapannya: 'bolaku', BUKAN 'bola iyya'
      expect(result['latin'], 'bolaku');
      expect(result['lontara'], 'ᨅᨚᨒᨀᨘ');
    });

    test('Hybrid Rule: Kepemilikan (Noun + Kamu -> -mu)', () {
      var result = BugisEngine.smartTranslateIndoToBugis('uang kamu');

      // Harapannya: 'doimu', BUKAN 'doi idi'
      expect(result['latin'], 'doimu');
    });

    // ============================================
    // SKENARIO 3: SMART GRAMMAR (ENKLITIK SUBJEK)
    // Aturan: Saya + Kata Kerja = Akhiran -ka'
    // ============================================
    test('Hybrid Rule: Subjek (Saya + Verb -> -ka\')', () {
      var result = BugisEngine.smartTranslateIndoToBugis('saya makan');

      // Harapannya: 'manreka\'', BUKAN 'iyya manre'
      expect(result['latin'], "manreka'");
    });

    test('Hybrid Rule: Subjek (Saya + Minum -> -ka\')', () {
      var result = BugisEngine.smartTranslateIndoToBugis('saya minum');

      // Harapannya: 'minungka\''
      expect(result['latin'], "minungka'");
    });

    // ============================================
    // SKENARIO 4: PENCARIAN FRASA (KALIMAT UTUH)
    // ============================================
    test('Cek Kamus Frasa (Phrase-Based)', () {
      var result = BugisEngine.smartTranslateIndoToBugis('apa kabar');

      // Harapannya: 'aga kareba' (sesuai database frasa)
      expect(result['latin'], 'aga kareba');
    });

    // ============================================
    // SKENARIO 5: PENCARIAN KATA DASAR (WORD-BASED)
    // ============================================
    test('Cek Kamus Kata Dasar', () {
      var result = BugisEngine.smartTranslateIndoToBugis('tidur');

      // Harapannya: 'tinro'
      expect(result['latin'], 'tinro');
    });

    // ============================================
    // SKENARIO 6: TRANSLITERASI BIASA (FALLBACK)
    // Jika kata tidak ada di kamus, harus tetap jalan
    // ============================================
    test('Transliterasi komputer (Natural Bugis)', () {
      var result = BugisEngine.smartTranslateIndoToBugis('komputer');

      expect(result['lontara'], 'ᨀᨚᨇᨘᨈᨙᨑ');
    });
  });
}
