import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/layout/foldable_layout.dart';
import '../../features/companion/companion_screen.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../features/exercise/exercise_screen.dart';
import '../../features/medications/medications_screen.dart';
import '../../features/reports/reports_and_settings_screen.dart';
import '../../features/resources/resources_screen.dart';
import '../../features/symptoms/cognitive_test_screen.dart';
import '../../features/symptoms/mfis_screen.dart';
import '../../features/symptoms/mood_screener_screen.dart';
import '../../features/symptoms/morning_checkin_screen.dart';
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
          '/companion' => 2,
          '/vault' => 3,
          '/exercise' => 4,
          _ => 0,
        };
        final layout = FoldableLayoutInfo.of(context);
        void onNavigate(int i) {
          switch (i) {
            case 0:
              context.go('/today');
            case 1:
              context.go('/meds');
            case 2:
              context.go('/companion');
            case 3:
              context.go('/vault');
            case 4:
              context.go('/exercise');
          }
        }

        if (layout.useNavigationRail) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: idx,
                  extended: layout.extendNavigationRail,
                  labelType: layout.extendNavigationRail
                      ? NavigationRailLabelType.none
                      : NavigationRailLabelType.all,
                  onDestinationSelected: onNavigate,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.today_outlined),
                      selectedIcon: Icon(Icons.today),
                      label: Text('Today'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.medication_outlined),
                      selectedIcon: Icon(Icons.medication),
                      label: Text('Meds'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.pets_outlined),
                      selectedIcon: Icon(Icons.pets),
                      label: Text('Companion'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.folder_shared_outlined),
                      selectedIcon: Icon(Icons.folder_shared),
                      label: Text('Vault'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.fitness_center_outlined),
                      selectedIcon: Icon(Icons.fitness_center),
                      label: Text('Exercise'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1, thickness: 1),
                Expanded(child: child),
              ],
            ),
          );
        }

        return Scaffold(
          body: child,
          bottomNavigationBar: DecoratedBox(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: Theme.of(context)
                      .colorScheme
                      .outlineVariant
                      .withValues(alpha: 0.35),
                ),
              ),
            ),
            child: NavigationBar(
              selectedIndex: idx,
              onDestinationSelected: onNavigate,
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
                  icon: Icon(Icons.pets_outlined),
                  selectedIcon: Icon(Icons.pets),
                  label: 'Companion',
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
          path: '/companion',
          builder: (context, state) => const CompanionScreen(),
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
    GoRoute(
      path: '/mfis',
      builder: (context, state) => const MfisScreen(),
    ),
    GoRoute(
      path: '/morning',
      builder: (context, state) => const MorningCheckInScreen(),
    ),
    GoRoute(
      path: '/mood',
      builder: (context, state) => const MoodScreenerScreen(),
    ),
  ],
);
