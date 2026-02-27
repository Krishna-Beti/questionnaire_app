import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  DBHelper._privateConstructor();
  static final DBHelper instance = DBHelper._privateConstructor();

  static Database? _db;

  Future<Database> get database async => _db ??= await initDB();

  Future<Database> initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'questionnaire_app.db');

    return await openDatabase(
      path,
      version: 1,
      // Add this to enable foreign key support
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE submissions (
        id                  INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id             INTEGER    NOT NULL,
        questionnaire_id    TEXT    NOT NULL,
        questionnaire_title TEXT    NOT NULL,
        answers_json        TEXT    NOT NULL,
        latitude            REAL    NOT NULL,
        longitude           REAL    NOT NULL,
        submitted_at        TEXT    NOT NULL,
        FOREIGN KEY(user_id) REFERENCES users(user_id)
      )
    ''');

    await db.execute('''
     CREATE TABLE users (
        user_id      INTEGER PRIMARY KEY AUTOINCREMENT,
        phone        TEXT NOT NULL UNIQUE,
        password     TEXT NOT NULL,
        created_at   TEXT NOT NULL
    )
    ''');
  }


  Future<void> close() async {
    final db = _db;
    if (db != null) {
      await db.close();
      _db = null;
    }
  }
}
