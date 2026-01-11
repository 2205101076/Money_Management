import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database? _db;

  static Future<Database> database() async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'money.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE transactions(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            amount REAL,
            type TEXT,
            date TEXT
          )
        ''');
      },
    );
  }

  static Future<void> insert(Map<String, Object?> data) async {
    final db = await database();
    await db.insert('transactions', data);
  }

  static Future<List<Map<String, dynamic>>> getAll() async {
    final db = await database();
    return db.query('transactions', orderBy: 'date DESC');
  }
}
