import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class LocalDatabase {
  static Database? _db;

  static Future<Database> getDatabase() async {
    if (_db != null) return _db!;

    final path = join(await getDatabasesPath(), 'catat_meter.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE meter_records (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            customer_id TEXT,
            meter_value INTEGER,
            photo_path TEXT,
            record_date TEXT,
            synced INTEGER DEFAULT 0
          )
        ''');
      },
    );

    return _db!;
  }
}
