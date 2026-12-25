import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final directory = await getDatabasesPath();
    final dbPath = join(directory, 'greencare.db');

    return openDatabase(
      dbPath,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _createDatabase,
    );
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE plants (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        species TEXT NOT NULL,
        imagePath TEXT,
        addedDate TEXT NOT NULL,
        wateringFrequency INTEGER NOT NULL,
        nextWateringDate TEXT NOT NULL,
        notes TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE plant_care (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        plantId INTEGER NOT NULL,
        careType TEXT NOT NULL,
        careDate TEXT NOT NULL,
        note TEXT,
        FOREIGN KEY (plantId) REFERENCES plants(id)
          ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE reminders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        plantId INTEGER NOT NULL,
        scheduledDate TEXT NOT NULL,
        isEnabled INTEGER NOT NULL DEFAULT 1,
        FOREIGN KEY (plantId) REFERENCES plants(id)
          ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE plant_guides (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        species TEXT NOT NULL,
        description TEXT,
        lightNeeds TEXT,
        waterNeeds TEXT,
        careAdvice TEXT
      )
    ''');
  }
}