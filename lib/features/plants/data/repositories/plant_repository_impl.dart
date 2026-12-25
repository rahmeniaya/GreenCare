import '../../domain/entities/plant.dart';
import '../../domain/repositories/plant_repository.dart';
import '../datasources/plant_local_data_source.dart';
import '../models/plant_model.dart';

class PlantRepositoryImpl implements PlantRepository {
  final PlantLocalDataSource local;

  PlantRepositoryImpl(this.local);

  @override
  Future<List<Plant>> getPlants() async {
    final rows = await local.getAll();
    return rows.map(PlantModel.fromMap).toList();
  }

  @override
  Future<void> addPlant(Plant plant) async {
    await local.insert(PlantModel.toMap(plant));
  }

  @override
  Future<void> updatePlant(Plant plant) async {
    final data = PlantModel.toMap(plant)..remove('id');
    await local.update(plant.id!, data);
  }

  @override
  Future<void> deletePlant(int id) => local.delete(id);
}