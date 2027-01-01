import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'task_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB('tasks.db');
    return _database!;
  }

  Future<Database> initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: createDB);
  }

  Future createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tasks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT,
        isCompleted INTEGER NOT NULL Default 0
      )
    ''');
  }


    Future<int> insertTask(Task task) async {
      final db = await instance.database;
      return await db.insert('tasks', task.toMap());
    }

    Future<List<Task>> getTasks() async {
      final db = await instance.database;
      final result = await db.query('tasks', orderBy: 'id DESC');
      return result.map((map) => Task.fromMap(map)).toList();
    }

    Future<int> updateTask(Task task) async {
      final db = await instance.database;
      return await db.update(
        'tasks',
        task.toMap(),
        where: 'id = ?',
        whereArgs: [task.id],
      );
    }

    Future<int> deleteTask(int id) async {
      final db = await instance.database;
      return await db.delete(
        'tasks',
        where: 'id = ?',
        whereArgs: [id],
      );
    }
    
    Future close() async {
      final db = await instance.database;
      db.close();
    }
    

  }
