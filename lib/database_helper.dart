// FILE: lib/database_helper.dart
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    var databasesPath = await getDatabasesPath();
    var path = join(databasesPath, "lontaraku.db");

    // --- REVISI: HAPUS DATABASE LAMA (RESET) ---
    // Baris ini PENTING saat development agar perubahan data di assets terbaca.
    // Nanti kalau aplikasi sudah rilis/siap, baris ini bisa dihapus/dikomentari.
    print("--- [DEV] MENGHAPUS DATABASE LAMA UNTUK RESET ---");
    // await deleteDatabase(path);
    // ------------------------------------------

    var exists = await databaseExists(path);

    if (!exists) {
      print("Copying database from assets...");
      try {
        await Directory(dirname(path)).create(recursive: true);
      } catch (_) {}

      try {
        ByteData data = await rootBundle.load(
          "lib/assets/database/lontaraku.db",
        ); // Gunakan string langsung, jangan join()
        List<int> bytes = data.buffer.asUint8List(
          data.offsetInBytes,
          data.lengthInBytes,
        );

        // --- TAMBAHAN DEBUGGING ---
        print("--- [INFO UKURAN FILE] Size: ${bytes.length} bytes ---");
        // --------------------------

        await File(path).writeAsBytes(bytes, flush: true);
        print("--- [SUKSES] Database berhasil dicopy ke HP ---");
      } catch (e) {
        print("--- [ERROR] Gagal copy database: $e ---");
      }
    } else {
      print("Database already exists");
    }

    return await openDatabase(path, version: 1);
  }

  // --- QUERY FUNCTIONS ---

  Future<String?> getFrasa(String text) async {
    final db = await database;
    var res = await db.query(
      "tb_frasa",
      where: "indo = ?",
      whereArgs: [text.toLowerCase()],
    );
    if (res.isNotEmpty) {
      return res.first['bugis'] as String;
    }
    return null;
  }

  Future<Map<String, dynamic>?> getKata(String word) async {
    final db = await database;
    var res = await db.query(
      "tb_kata",
      where: "indo = ?",
      whereArgs: [word.toLowerCase()],
    );
    if (res.isNotEmpty) {
      return res.first;
    }
    return null;
  }

  // 3. Cari Arti dari Bugis (Latin) ke Indonesia
  // Contoh: Input "bola" -> Output {indo: "rumah", ...}
  Future<Map<String, dynamic>?> getArtiBugis(String bugisText) async {
    final db = await database;
    var res = await db.query(
      "tb_kata",
      where: "bugis = ?",
      whereArgs: [bugisText.toLowerCase()],
    );
    if (res.isNotEmpty) {
      return res.first;
    }
    return null;
  }

  // ==========================================================
  // FITUR BARU: OFFLINE-FIRST CLOUD SYNC
  // ==========================================================
  Future<void> syncCloudToLocal() async {
    print("--- [SYNC] Memulai Sinkronisasi dari Cloud Supabase... ---");
    try {
      final supabase = Supabase.instance.client;
      final db = await database; // Mengambil instance SQLite kamu

      // 1. TARIK DATA KATA DARI CLOUD
      final List<dynamic> cloudKata = await supabase.from('tb_kata').select();

      // Menggunakan Batch agar proses insert ke SQLite super cepat (hitungan milidetik)
      Batch batchKata = db.batch();
      for (var row in cloudKata) {
        batchKata.insert(
          'tb_kata',
          {'indo': row['indo'], 'bugis': row['bugis'], 'jenis': row['jenis']},
          conflictAlgorithm:
              ConflictAlgorithm.replace, // Jika kata sudah ada, update!
        );
      }
      await batchKata.commit(noResult: true);
      print(
        "--- [SYNC] Berhasil update ${cloudKata.length} Kata dari Cloud! ---",
      );

      // 2. TARIK DATA FRASA DARI CLOUD
      final List<dynamic> cloudFrasa = await supabase.from('tb_frasa').select();

      Batch batchFrasa = db.batch();
      for (var row in cloudFrasa) {
        batchFrasa.insert('tb_frasa', {
          'indo': row['indo'],
          'bugis': row['bugis'],
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }
      await batchFrasa.commit(noResult: true);
      print(
        "--- [SYNC] Berhasil update ${cloudFrasa.length} Frasa dari Cloud! ---",
      );
    } catch (e) {
      // JIKA TIDAK ADA INTERNET, ERROR AKAN DITANGKAP DI SINI
      // Aplikasi tidak akan crash, dan tetap bisa menerjemahkan pakai data SQLite lama!
      print(
        "--- [SYNC INFO] Tidak ada internet atau gagal sync. Menggunakan database lokal. Error: $e ---",
      );
    }
  }
}
