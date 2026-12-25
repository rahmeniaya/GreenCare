import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/home_screen.dart';
import '../../features/plants/presentation/screens/plants_screen.dart';
import '../../features/plants/presentation/screens/plant_form_screen.dart';
import '../../features/plants/presentation/screens/plant_detail_screen.dart';
import '../../features/plants/domain/entities/plant.dart';

final appRouter = GoRouter(
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        final index = state.uri.path.startsWith('/plants') ? 1 : 0;
        void navigate(int i) => context.go(i == 0 ? '/' : '/plants');
        return LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth >= 600) {
              return Scaffold(
                body: Row(
                  children: [
                    NavigationRail(
                      selectedIndex: index,
                      onDestinationSelected: navigate,
                      labelType: NavigationRailLabelType.all,
                      destinations: const [
                        NavigationRailDestination(
                          icon: Icon(Icons.home_outlined),
                          label: Text('Accueil'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.eco_outlined),
                          label: Text('Plantes'),
                        ),
                      ],
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(child: child),
                  ],
                ),
              );
            }
            return Scaffold(
              body: child,
              bottomNavigationBar: NavigationBar(
                selectedIndex: index,
                onDestinationSelected: navigate,
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    label: 'Accueil',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.eco_outlined),
                    label: 'Plantes',
                  ),
                ],
              ),
            );
          },
        );
      },
      routes: [
        GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
        GoRoute(
          path: '/plants',
          builder: (_, __) => const PlantsScreen(),
          routes: [
            GoRoute(
              path: 'new',
              builder: (_, __) => const PlantFormScreen(),
            ),
            GoRoute(
              path: ':id',
              builder: (_, state) => PlantDetailScreen(
                id: int.parse(state.pathParameters['id']!),
              ),
              routes: [
                GoRoute(
                  path: 'edit',
                  builder: (context, state) {
                    final plant = state.extra as Plant?;
                    return plant == null
                        ? const Scaffold(body: Center(child: Text('Plante introuvable')))
                        : PlantFormScreen(plant: plant);
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);