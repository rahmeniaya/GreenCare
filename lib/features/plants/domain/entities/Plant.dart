class Plant {
  final int? id;
  final String name;
  final String species;
  final String? imagePath;
  final DateTime addedDate;
  final int wateringFrequency;
  final DateTime nextWateringDate;
  final String? notes;

  const Plant({
    this.id,
    required this.name,
    required this.species,
    this.imagePath,
    required this.addedDate,
    required this.wateringFrequency,
    required this.nextWateringDate,
    this.notes,
  });
}