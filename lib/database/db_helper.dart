import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'x_note.db');

    return await openDatabase(
      path,
      version: 1,

      onConfigure: (db) async{
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        await _createTable(db);
      },
    );
  }

  static Future<void> _createTable(Database db) async {
    // Labels tables
    await db.execute('''
      CREATE TABLE labels (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        label TEXT NOT NULL,
        createdAt TEXT,
        updatedAt TEXT
      )
    ''');

    //  Notes table
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT,
        color INTEGER,
        createdAt TEXT,
        updatedAt TEXT,
        isPinned INTEGER DEFAULT 0
      )
    ''');

    

    await db.execute('''
      CREATE TABLE note_labels (
        note_id INTEGER,
        label_id INTEGER,
        PRIMARY KEY (note_id, label_id),
        FOREIGN KEY (note_id) REFERENCES notes(id) ON DELETE CASCADE,
        FOREIGN KEY (label_id) REFERENCES labels(id) ON DELETE CASCADE
      )
''');
  }
}
