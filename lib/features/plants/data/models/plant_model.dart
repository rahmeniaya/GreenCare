import '../../domain/entities/plant.dart';

class PlantModel {
  static Map<String, dynamic> toMap(Plant plant) {
    return {
      if (plant.id != null) 'id': plant.id,
      'name': plant.name,
      'species': plant.species,
      'imagePath': plant.imagePath,
      'addedDate': plant.addedDate.toIso8601String(),
      'wateringFrequency': plant.wateringFrequency,
      'nextWateringDate':
          plant.nextWateringDate.toIso8601String(),
      'notes': plant.notes,
    };
  }

  static Plant fromMap(Map<String, dynamic> map) {
    return Plant(
      id: map['id'] as int,
      name: map['name'] as String,
      species: map['species'] as String,
      imagePath: map['imagePath'] as String?,
      addedDate: DateTime.parse(map['addedDate'] as String),
      wateringFrequency: map['wateringFrequency'] as int,
      nextWateringDate:
          DateTime.parse(map['nextWateringDate'] as String),
      notes: map['notes'] as String?,
    );
  }
}