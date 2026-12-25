import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../viewmodels/plant_view_model.dart';

class PlantDetailScreen extends StatelessWidget {
  final int id;
  const PlantDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PlantViewModel>();
    final matches = vm.plants.where((p) => p.id == id);
    if (matches.isEmpty) {
      return const Scaffold(body: Center(child: Text('Plante introuvable')));
    }
    final plant = matches.first;
    final date = MaterialLocalizations.of(context)
        .formatMediumDate(plant.nextWateringDate);

    return Scaffold(
      appBar: AppBar(title: Text(plant.name)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Icon(Icons.eco, size: 90),
          Text(plant.name, style: Theme.of(context).textTheme.headlineMedium),
          Text('Espèce : ${plant.species}'),
          Text('Arrosage tous les ${plant.wateringFrequency} jours'),
          Text('Prochain arrosage : $date'),
          Text('Notes : ${plant.notes ?? ''}'),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => context.push('/plants/$id/edit', extra: plant),
            icon: const Icon(Icons.edit),
            label: const Text('Modifier'),
          ),
          TextButton.icon(
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Supprimer cette plante ?'),
                  content: const Text('Son historique sera aussi supprimé.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: const Text('Annuler'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: const Text('Supprimer'),
                    ),
                  ],
                ),
              );
              if (confirmed != true || !context.mounted) return;
              try {
                await vm.deletePlant(id);
                if (context.mounted) context.go('/plants');
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Erreur : $e')),
                  );
                }
              }
            },
            icon: const Icon(Icons.delete_outline),
            label: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }
}