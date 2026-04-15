import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  initDB() async {
    String path = join(await getDatabasesPath(), 'student.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          "CREATE TABLE students(id INTEGER PRIMARY KEY, name TEXT)",
        );
      },
    );
  }

  Future insertData(String name) async {
    final db = await database;
    return await db.insert("students", {"name": name});
  }

  Future<List<Map<String, dynamic>>> getData() async {
    final db = await database;
    return db.query("students");
  }

  Future updateData(int id, String name) async {
    final db = await database;
    return db.update(
      "students",
      {"name": name},
      where: "id=?",
      whereArgs: [id],
    );
  }

  Future deleteData(int id) async {
    final db = await database;
    return db.delete("students", where: "id=?", whereArgs: [id]);
  }
}
