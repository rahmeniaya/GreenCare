import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/plant.dart';
import '../viewmodels/plant_view_model.dart';

class PlantFormScreen extends StatefulWidget {
  final Plant? plant;

  const PlantFormScreen({super.key, this.plant});

  @override
  State<PlantFormScreen> createState() => _PlantFormScreenState();
}

class _PlantFormScreenState extends State<PlantFormScreen> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController name;
  late final TextEditingController species;
  late final TextEditingController frequency;
  late final TextEditingController notes;
  bool saving = false;

  @override
  void initState() {
    super.initState();
    final p = widget.plant;
    name = TextEditingController(text: p?.name ?? '');
    species = TextEditingController(text: p?.species ?? '');
    frequency = TextEditingController(
      text: '${p?.wateringFrequency ?? 7}',
    );
    notes = TextEditingController(text: p?.notes ?? '');
  }

  @override
  void dispose() {
    name.dispose();
    species.dispose();
    frequency.dispose();
    notes.dispose();
    super.dispose();
  }

  String? requiredText(String? value) =>
      value == null || value.trim().isEmpty
          ? 'Champ obligatoire'
          : null;

  Future<void> save() async {
    if (!formKey.currentState!.validate()) return;
    setState(() => saving = true);

    final old = widget.plant;
    final days = int.parse(frequency.text.trim());
    final now = DateTime.now();
    final plant = Plant(
      id: old?.id,
      name: name.text.trim(),
      species: species.text.trim(),
      imagePath: old?.imagePath,
      addedDate: old?.addedDate ?? now,
      wateringFrequency: days,
      nextWateringDate: old != null &&
              old.wateringFrequency == days
          ? old.nextWateringDate
          : now.add(Duration(days: days)),
      notes: notes.text.trim(),
    );

    try {
      await context.read<PlantViewModel>().savePlant(plant);
      if (mounted) context.pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e')),
      );
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.plant == null
            ? 'Ajouter une plante'
            : 'Modifier la plante'),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Nom'),
              validator: requiredText,
            ),
            TextFormField(
              controller: species,
              decoration: const InputDecoration(labelText: 'Espèce'),
              validator: requiredText,
            ),
            TextFormField(
              controller: frequency,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Fréquence en jours',
              ),
              validator: (value) {
                final n = int.tryParse(value?.trim() ?? '');
                return n == null || n < 1 || n > 365
                    ? 'Saisir un nombre entre 1 et 365'
                    : null;
              },
            ),
            TextFormField(
              controller: notes,
              decoration: const InputDecoration(labelText: 'Notes'),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: saving ? null : save,
              child: Text(saving ? 'Enregistrement...' : 'Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}