import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  static Database? _database;
  static const String tableName = 'mahasiswa';

  // Singleton pattern agar database tidak terbuka berulang kali
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    String path = join(await getDatabasesPath(), 'mahasiswa.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $tableName (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nama TEXT,
            npm TEXT
          )
        ''');
      },
    );
  }

  // CREATE (Tambah Data)
  Future<int> insertMahasiswa(Map<String, dynamic> row) async {
    Database db = await database;
    return await db.insert(tableName, row);
  }

  // READ (Ambil Semua Data)
  Future<List<Map<String, dynamic>>> queryAllMahasiswa() async {
    Database db = await database;
    return await db.query(tableName);
  }

  // UPDATE (Ubah Data)
  Future<int> updateMahasiswa(Map<String, dynamic> row) async {
    Database db = await database;
    int id = row['id'];
    return await db.update(tableName, row, where: 'id = ?', whereArgs: [id]);
  }

  // DELETE (Hapus Data)
  Future<int> deleteMahasiswa(int id) async {
    Database db = await database;
    return await db.delete(tableName, where: 'id = ?', whereArgs: [id]);
  }
}