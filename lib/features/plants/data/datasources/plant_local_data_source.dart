import '../../../../core/database/app_database.dart';

class PlantLocalDataSource {
  final AppDatabase db;

  PlantLocalDataSource(this.db);

  Future<List<Map<String, dynamic>>> getAll() async {
    final database = await db.database;
    return database.query('plant', orderBy: 'id DESC');
  }

  Future<void> insert(Map<String, dynamic> data) async {
    final database = await db.database;
    await database.insert('plant', data);
  }

  Future<void> update(int id, Map<String, dynamic> data) async {
    final database = await db.database;
    await database.update(
      'plant',
      data,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> delete(int id) async {
    final database = await db.database;
    await database.delete(
      'plant',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}