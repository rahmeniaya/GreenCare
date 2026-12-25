import 'package:flutter/material.dart';
import '../../domain/entities/plant.dart';

class PlantCard extends StatelessWidget {
  final Plant plant;
  final VoidCallback onTap;

  const PlantCard({
    super.key,
    required this.plant,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final date = MaterialLocalizations.of(context)
        .formatMediumDate(plant.nextWateringDate);

    return Semantics(
      button: true,
      label: 'Voir ${plant.name}',
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          onTap: onTap,
          leading: const CircleAvatar(
            child: Icon(Icons.local_florist),
          ),
          title: Text(plant.name),
          subtitle: Text('${plant.species}\nArrosage : $date'),
          isThreeLine: true,
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}