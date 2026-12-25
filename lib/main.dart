import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/database/app_database.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/plants/data/datasources/plant_local_data_source.dart';
import 'features/plants/data/repositories/plant_repository_impl.dart';
import 'features/plants/presentation/viewmodels/plant_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppDatabase.instance.database;

  final repository = PlantRepositoryImpl(
    PlantLocalDataSource(AppDatabase.instance),
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => PlantViewModel(repository)..loadPlants(),
      child: const GreenCareApp(),
    ),
  );
}

class GreenCareApp extends StatelessWidget {
  const GreenCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'GreenCare',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}