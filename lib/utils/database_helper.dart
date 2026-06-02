import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('jobspot_app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE profile (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL,
        about_me TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE skills (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        skill_name TEXT NOT NULL UNIQUE
      )
    ''');

    await db.insert('profile', {
      'name': 'Nguyễn Quốc Việt',
      'email': '6451071084@st.utc2.edu.vn',
      'about_me': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Lectus id commodo egestas metus interdum dolor.'
    });

    final defaultSkills = ['Leadership', 'Teamwork', 'Visioner', 'Target oriented', 'Consistent'];
    for (var skill in defaultSkills) {
      await db.insert('skills', {'skill_name': skill});
    }
  }

  Future<Map<String, dynamic>?> getProfile() async {
    final db = await instance.database;
    final res = await db.query('profile', limit: 1);
    return res.isNotEmpty ? res.first : null;
  }

  Future<int> updateAboutMe(String text) async {
    final db = await instance.database;
    return await db.update(
      'profile',
      {'about_me': text},
      where: 'id = ?',
      whereArgs: [1],
    );
  }

  Future<List<Map<String, dynamic>>> getSkills() async {
    final db = await instance.database;
    return await db.query('skills');
  }

  Future<int> insertSkill(String skillName) async {
    final db = await instance.database;
    return await db.insert(
      'skills',
      {'skill_name': skillName},
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<int> deleteSkill(int id) async {
    final db = await instance.database;
    return await db.delete(
      'skills',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}