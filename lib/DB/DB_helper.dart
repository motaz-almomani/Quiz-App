import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/question_model.dart';

class DBHelper {
  DBHelper._();
  static final DBHelper instance = DBHelper._();

  Database? _db;

  Future<Database> get database async {
    _db ??= await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'quiz_app_v6.db');

    return openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE questions(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            text TEXT NOT NULL,
            options TEXT NOT NULL,
            correctIndex INTEGER NOT NULL,
            category TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<void> insertQuestion(Question q) async {
    final db = await database;
    await db.insert('questions', q.toMap());
  }

  Future<void> seedIfEmpty(List<Question> questions) async {
    final db = await database;
    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM questions'),
    );

    if (count == 0) {
      for (final q in questions) {
        await insertQuestion(q);
      }
    }
  }

  Future<List<Question>> getQuestionsByCategory(String category) async {
    final db = await database;
    final maps = await db.query(
      'questions',
      where: 'category = ?',
      whereArgs: [category],
    );
    return maps.map((m) => Question.fromMap(m)).toList();
  }
}
