import 'package:note_app_using_sql/model/notesql_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class Databasehelper {
  static final Databasehelper instance = Databasehelper._init();
  static Database? _database;
  Databasehelper._init();
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('notes.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = '$dbPath/$filePath';
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    const textType = 'TEXT NOT NULL';
    await db.execute('''
  CREATE TABLE notes(
id INTEGER PRIMARY KEY AUTOINCREMENT,
    title $textType,
    discription $textType
  )
  ''');
  }

  Future<int> insertnote(NotesqlModel note) async {
    final db = await instance.database;
    return await db.insert('notes', note.toMap());
  }

  Future<List<NotesqlModel>> fetchnotes() async {
    final db = await instance.database;
    final notes = await db.query('notes', orderBy: 'id DESC');
    return notes.map((e) => NotesqlModel.fromMap(e)).toList();
  }

  Future<int> UpdateNote(NotesqlModel note, int id) async {
    final db = await instance.database;
    return db.update('notes', note.toMap(), where: 'id=?', whereArgs: [id]);
  }

  Future<int> deletenote(int id) async {
    final db = await instance.database;
    return await db.delete('notes', where: 'id=?', whereArgs: [id]);
  }
}
