import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../plants/presentation/viewmodels/plant_view_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final plants = context.watch<PlantViewModel>().plants;
    final now = DateTime.now();
    final end = DateTime(now.year, now.month, now.day + 1);
    final due = plants.where((p) => p.nextWateringDate.isBefore(end));

    return Scaffold(
      appBar: AppBar(title: const Text('GreenCare')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Bienvenue dans ton jardin 🌱',
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: const Icon(Icons.local_florist),
              title: const Text('Mes plantes'),
              subtitle: Text('${plants.length} plantes'),
              onTap: () => context.go('/plants'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.water_drop),
              title: const Text('Arrosages du jour ou en retard'),
              subtitle: Text('${due.length} à effectuer'),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Prochains soins'),
          for (final p in plants)
            ListTile(
              title: Text(p.name),
              subtitle: Text(MaterialLocalizations.of(context)
                  .formatMediumDate(p.nextWateringDate)),
              onTap: () => context.push('/plants/${p.id}'),
            ),
        ],
      ),
    );
  }
}