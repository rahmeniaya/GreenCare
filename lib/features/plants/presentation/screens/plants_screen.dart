import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../viewmodels/plant_view_model.dart';
import '../widgets/plant_card.dart';

class PlantsScreen extends StatefulWidget {
  const PlantsScreen({super.key});

  @override
  State<PlantsScreen> createState() => _PlantsScreenState();
}

class _PlantsScreenState extends State<PlantsScreen> {
  String search = '';

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PlantViewModel>();
    final plants = vm.plants.where((p) =>
        p.name.toLowerCase().contains(search.toLowerCase())
    ).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Mes plantes')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/plants/new'),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Rechercher une plante',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => search = value),
            ),
          ),
          Expanded(
            child: vm.loading
                ? const Center(child: CircularProgressIndicator())
                : vm.error != null
                    ? Center(child: Text(vm.error!))
                    : plants.isEmpty
                        ? const Center(child: Text('Aucune plante'))
                        : ListView.builder(
                            itemCount: plants.length,
                            itemBuilder: (context, index) {
                              final plant = plants[index];
                              return PlantCard(
                                plant: plant,
                                onTap: () => context.push(
                                  '/plants/${plant.id}',
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}