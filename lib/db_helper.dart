import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'podcast.dart';

class DBHelper {
  static final DBHelper instance = DBHelper._init();
  static Database? _database;

  DBHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB("podcasts.db");
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path, fileName);

    return await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: _createDB,
      ),
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute("""
      CREATE TABLE podcasts(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        song TEXT,
        url TEXT,
        author TEXT
      )
    """);
  }

  Future<int> addPodcast(Podcast podcast) async {
    final db = await instance.database;
    return await db.insert("podcasts", podcast.toMap());
  }

  Future<List<Podcast>> getPodcasts() async {
    final db = await instance.database;
    final result = await db.query("podcasts");
    return result.map((e) => Podcast.fromMap(e)).toList();
  }
}
