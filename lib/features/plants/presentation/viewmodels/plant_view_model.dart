import 'package:flutter/foundation.dart';
import '../../domain/entities/plant.dart';
import '../../domain/repositories/plant_repository.dart';

class PlantViewModel extends ChangeNotifier {
  final PlantRepository repository;

  PlantViewModel(this.repository);

  List<Plant> plants = [];
  bool loading = false;
  String? error;

  Future<void> loadPlants() async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      plants = await repository.getPlants();
    } catch (e) {
      error = 'Impossible de charger les plantes : $e';
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> savePlant(Plant plant) async {
    if (plant.id == null) {
      await repository.addPlant(plant);
    } else {
      await repository.updatePlant(plant);
    }
    await loadPlants();
  }

  Future<void> deletePlant(int id) async {
    await repository.deletePlant(id);
    await loadPlants();
  }
}