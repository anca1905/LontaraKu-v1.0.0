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

  // Menyimpan referensi channel Realtime agar bisa di-unsubscribe
  RealtimeChannel? _realtimeChannel;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // Inisialisasi database: copy dari assets jika belum ada di storage HP
  Future<Database> _initDatabase() async {
    var databasesPath = await getDatabasesPath();
    var path = join(databasesPath, "lontaraku.db");

    var exists = await databaseExists(path);

    if (!exists) {
      try {
        await Directory(dirname(path)).create(recursive: true);
      } catch (_) {}

      try {
        ByteData data = await rootBundle.load(
          "lib/assets/database/lontaraku.db",
        );
        List<int> bytes = data.buffer.asUint8List(
          data.offsetInBytes,
          data.lengthInBytes,
        );
        await File(path).writeAsBytes(bytes, flush: true);
      } catch (e) {
        print("--- [ERROR] Gagal copy database: $e ---");
      }
    }

    return await openDatabase(path, version: 1);
  }

  // Cari terjemahan frasa (kalimat pendek) dari Indonesia ke Bugis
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

  // Cari data kata dari Indonesia ke Bugis (mengembalikan row lengkap termasuk jenis kata)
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

  // Cari arti dari Bugis (Latin) ke Indonesia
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

  // Sinkronisasi AWAL: Tarik semua data dari Supabase Cloud ke SQLite lokal (Offline-First)
  // Jika tidak ada internet, fungsi ini gagal diam-diam dan app tetap berjalan
  Future<void> syncCloudToLocal() async {
    try {
      final supabase = Supabase.instance.client;
      final db = await database;

      // Tarik data tb_kata dari cloud, insert/replace ke lokal
      final List<dynamic> cloudKata = await supabase.from('tb_kata').select();
      Batch batchKata = db.batch();
      for (var row in cloudKata) {
        batchKata.insert(
          'tb_kata',
          {'indo': row['indo'], 'bugis': row['bugis'], 'jenis': row['jenis']},
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      await batchKata.commit(noResult: true);

      // Tarik data tb_frasa dari cloud, insert/replace ke lokal
      final List<dynamic> cloudFrasa = await supabase.from('tb_frasa').select();
      Batch batchFrasa = db.batch();
      for (var row in cloudFrasa) {
        batchFrasa.insert('tb_frasa', {
          'indo': row['indo'],
          'bugis': row['bugis'],
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }
      await batchFrasa.commit(noResult: true);

      print("--- [SYNC] Sync awal dari Supabase selesai. ---");
    } catch (e) {
      // Tidak ada internet: app tetap berjalan dengan data SQLite lokal
      print("--- [SYNC INFO] Tidak ada internet atau gagal sync. Error: $e ---");
    }
  }

  // ======================================================================
  // REALTIME SYNC: Subscribe ke Supabase Postgres Changes
  // Setiap INSERT/UPDATE/DELETE di cloud langsung di-apply ke SQLite lokal
  // ======================================================================
  Future<void> startRealtimeSync() async {
    try {
      final supabase = Supabase.instance.client;
      final db = await database;

      // Unsubscribe channel lama jika ada (hindari duplikat listener)
      await stopRealtimeSync();

      _realtimeChannel = supabase
          .channel('db-lontaraku-sync')

          // --- LISTENER tb_kata: INSERT ---
          .onPostgresChanges(
            event: PostgresChangeEvent.insert,
            schema: 'public',
            table: 'tb_kata',
            callback: (payload) async {
              try {
                final row = payload.newRecord;
                await db.insert(
                  'tb_kata',
                  {
                    'indo': row['indo'],
                    'bugis': row['bugis'],
                    'jenis': row['jenis'],
                  },
                  conflictAlgorithm: ConflictAlgorithm.replace,
                );
                print("--- [REALTIME] tb_kata INSERT: ${row['indo']} ---");
              } catch (e) {
                print("--- [REALTIME ERROR] tb_kata INSERT: $e ---");
              }
            },
          )

          // --- LISTENER tb_kata: UPDATE ---
          .onPostgresChanges(
            event: PostgresChangeEvent.update,
            schema: 'public',
            table: 'tb_kata',
            callback: (payload) async {
              try {
                final row = payload.newRecord;
                await db.update(
                  'tb_kata',
                  {
                    'bugis': row['bugis'],
                    'jenis': row['jenis'],
                  },
                  where: 'indo = ?',
                  whereArgs: [row['indo']],
                );
                print("--- [REALTIME] tb_kata UPDATE: ${row['indo']} ---");
              } catch (e) {
                print("--- [REALTIME ERROR] tb_kata UPDATE: $e ---");
              }
            },
          )

          // --- LISTENER tb_kata: DELETE ---
          .onPostgresChanges(
            event: PostgresChangeEvent.delete,
            schema: 'public',
            table: 'tb_kata',
            callback: (payload) async {
              try {
                final row = payload.oldRecord;
                await db.delete(
                  'tb_kata',
                  where: 'indo = ?',
                  whereArgs: [row['indo']],
                );
                print("--- [REALTIME] tb_kata DELETE: ${row['indo']} ---");
              } catch (e) {
                print("--- [REALTIME ERROR] tb_kata DELETE: $e ---");
              }
            },
          )

          // --- LISTENER tb_frasa: INSERT ---
          .onPostgresChanges(
            event: PostgresChangeEvent.insert,
            schema: 'public',
            table: 'tb_frasa',
            callback: (payload) async {
              try {
                final row = payload.newRecord;
                await db.insert(
                  'tb_frasa',
                  {
                    'indo': row['indo'],
                    'bugis': row['bugis'],
                  },
                  conflictAlgorithm: ConflictAlgorithm.replace,
                );
                print("--- [REALTIME] tb_frasa INSERT: ${row['indo']} ---");
              } catch (e) {
                print("--- [REALTIME ERROR] tb_frasa INSERT: $e ---");
              }
            },
          )

          // --- LISTENER tb_frasa: UPDATE ---
          .onPostgresChanges(
            event: PostgresChangeEvent.update,
            schema: 'public',
            table: 'tb_frasa',
            callback: (payload) async {
              try {
                final row = payload.newRecord;
                await db.update(
                  'tb_frasa',
                  {'bugis': row['bugis']},
                  where: 'indo = ?',
                  whereArgs: [row['indo']],
                );
                print("--- [REALTIME] tb_frasa UPDATE: ${row['indo']} ---");
              } catch (e) {
                print("--- [REALTIME ERROR] tb_frasa UPDATE: $e ---");
              }
            },
          )

          // --- LISTENER tb_frasa: DELETE ---
          .onPostgresChanges(
            event: PostgresChangeEvent.delete,
            schema: 'public',
            table: 'tb_frasa',
            callback: (payload) async {
              try {
                final row = payload.oldRecord;
                await db.delete(
                  'tb_frasa',
                  where: 'indo = ?',
                  whereArgs: [row['indo']],
                );
                print("--- [REALTIME] tb_frasa DELETE: ${row['indo']} ---");
              } catch (e) {
                print("--- [REALTIME ERROR] tb_frasa DELETE: $e ---");
              }
            },
          )
          .subscribe((status, error) {
            if (error != null) {
              print("--- [REALTIME] Subscribe error: $error ---");
            } else {
              print("--- [REALTIME] Status channel: $status ---");
            }
          });

      print("--- [REALTIME] Listener aktif untuk tb_kata & tb_frasa ---");
    } catch (e) {
      // Realtime gagal (misal offline) — app tetap berjalan normal
      print("--- [REALTIME INFO] Gagal start realtime sync: $e ---");
    }
  }

  // Hentikan Realtime listener (panggil saat app ditutup atau tidak diperlukan)
  Future<void> stopRealtimeSync() async {
    try {
      if (_realtimeChannel != null) {
        await Supabase.instance.client.removeChannel(_realtimeChannel!);
        _realtimeChannel = null;
        print("--- [REALTIME] Listener dihentikan. ---");
      }
    } catch (e) {
      print("--- [REALTIME INFO] Gagal stop realtime: $e ---");
    }
  }
}
