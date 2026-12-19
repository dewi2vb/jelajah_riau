import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  static const _keyFavoritWeb = 'jelajah_riau.favorit';

  // Database dibuka sekali saja
  static Future<Database>? _db;
  static Future<SharedPreferences>? _preferences;

  static Future<Database> get _buka => _db ??= getDatabasesPath().then(
    (folder) => openDatabase(
      join(folder, 'jelajah_riau.db'),
      version: 1,
      onCreate: (db, _) =>
          db.execute('CREATE TABLE favorit(id INTEGER PRIMARY KEY)'),
    ),
  );

  static Future<SharedPreferences> get _preferensi =>
      _preferences ??= SharedPreferences.getInstance();

  static Future<List<int>> semuaId() async {
    if (kIsWeb) {
      final ids = (await _preferensi).getStringList(_keyFavoritWeb) ?? [];
      return ids.map(int.parse).toList();
    }
    final baris = await (await _buka).query('favorit');
    return [for (final b in baris) b['id'] as int];
  }

  static Future<void> tambah(int id) async {
    if (kIsWeb) {
      final preferences = await _preferensi;
      final ids = preferences.getStringList(_keyFavoritWeb) ?? [];
      if (!ids.contains('$id')) {
        await preferences.setStringList(_keyFavoritWeb, [...ids, '$id']);
      }
      return;
    }
    await (await _buka).insert('favorit', {
      'id': id,
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  static Future<void> hapus(int id) async {
    if (kIsWeb) {
      final preferences = await _preferensi;
      final ids = preferences.getStringList(_keyFavoritWeb) ?? [];
      ids.remove('$id');
      await preferences.setStringList(_keyFavoritWeb, ids);
      return;
    }
    await (await _buka).delete('favorit', where: 'id = ?', whereArgs: [id]);
  }
}
