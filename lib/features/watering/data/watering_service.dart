import '../../../core/database/app_database.dart';

class WateringService {
  Future<void> water(int plantId) async {
    final db = await AppDatabase.instance.database;
    final now = DateTime.now();

    await db.transaction((txn) async {
      final rows = await txn.query(
        'plants',
        where: 'id = ?',
        whereArgs: [plantId],
      );
      if (rows.isEmpty) throw StateError('Plante introuvable');

      final frequency = rows.first['wateringFrequency'] as int;
      final next = now.add(Duration(days: frequency));

      await txn.insert('plant_care', {
        'plantId': plantId,
        'careType': 'Arrosage',
        'careDate': now.toIso8601String(),
        'note': '',
      });

      await txn.update(
        'plants',
        {'nextWateringDate': next.toIso8601String()},
        where: 'id = ?',
        whereArgs: [plantId],
      );
    });
  }

  Future<void> postpone(int plantId, DateTime date) async {
    final db = await AppDatabase.instance.database;
    await db.update(
      'plants',
      {'nextWateringDate': date.toIso8601String()},
      where: 'id = ?',
      whereArgs: [plantId],
    );
  }

  Future<List<Map<String, dynamic>>> history() async {
    final db = await AppDatabase.instance.database;
    return db.rawQuery('''
      SELECT c.*, p.name AS plantName
      FROM plant_care c
      JOIN plants p ON p.id = c.plantId
      ORDER BY c.careDate DESC
    ''');
  }
}