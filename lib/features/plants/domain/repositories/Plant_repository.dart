import '../entities/plant.dart';

abstract class PlantRepository {
  Future<List<Plant>> getPlants();
  Future<void> addPlant(Plant plant);
  Future<void> updatePlant(Plant plant);
  Future<void> deletePlant(int id);
}