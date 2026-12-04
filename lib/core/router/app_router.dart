import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/dashboard/dashboard_screen.dart';
import '../../features/exercise/exercise_screen.dart';
import '../../features/medications/medications_screen.dart';
import '../../features/reports/reports_and_settings_screen.dart';
import '../../features/resources/resources_screen.dart';
import '../../features/symptoms/cognitive_test_screen.dart';
import '../../features/symptoms/symptoms_screen.dart';
import '../../features/vault/vault_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/today',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        final loc = state.uri.path;
        final idx = switch (loc) {
          '/today' => 0,
          '/meds' => 1,
          '/symptoms' => 2,
          '/vault' => 3,
          '/exercise' => 4,
          _ => 0,
        };
        return Scaffold(
          body: child,
          bottomNavigationBar: NavigationBar(
            selectedIndex: idx,
            onDestinationSelected: (i) {
              switch (i) {
                case 0:
                  context.go('/today');
                case 1:
                  context.go('/meds');
                case 2:
                  context.go('/symptoms');
                case 3:
                  context.go('/vault');
                case 4:
                  context.go('/exercise');
              }
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.today_outlined),
                selectedIcon: Icon(Icons.today),
                label: 'Today',
              ),
              NavigationDestination(
                icon: Icon(Icons.medication_outlined),
                selectedIcon: Icon(Icons.medication),
                label: 'Meds',
              ),
              NavigationDestination(
                icon: Icon(Icons.favorite_outline),
                selectedIcon: Icon(Icons.favorite),
                label: 'Symptoms',
              ),
              NavigationDestination(
                icon: Icon(Icons.folder_shared_outlined),
                selectedIcon: Icon(Icons.folder_shared),
                label: 'Vault',
              ),
              NavigationDestination(
                icon: Icon(Icons.fitness_center_outlined),
                selectedIcon: Icon(Icons.fitness_center),
                label: 'Exercise',
              ),
            ],
          ),
        );
      },
      routes: [
        GoRoute(
          path: '/today',
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: '/meds',
          builder: (context, state) => const MedicationsScreen(),
        ),
        GoRoute(
          path: '/symptoms',
          builder: (context, state) => const SymptomsScreen(),
        ),
        GoRoute(
          path: '/vault',
          builder: (context, state) => const VaultScreen(),
        ),
        GoRoute(
          path: '/exercise',
          builder: (context, state) => const ExerciseScreen(),
        ),
      ],
    ),
    GoRoute(
      path: '/reports',
      builder: (context, state) => const ReportsAndSettingsScreen(),
    ),
    GoRoute(
      path: '/resources',
      builder: (context, state) => const ResourcesScreen(),
    ),
    GoRoute(
      path: '/cognitive',
      builder: (context, state) => const CognitiveTestScreen(),
    ),
  ],
);
