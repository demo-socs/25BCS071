import 'package:flutter/material.dart';

import 'core/app_constants.dart';
import 'routes/app_routes.dart';
import 'screens/daily_puzzle_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/home_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/login_screen.dart';
import 'screens/maze_screen.dart';
import 'screens/pattern_puzzle_screen.dart';
import 'screens/play_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/register_screen.dart';
import 'screens/riddles_screen.dart';
import 'screens/sudoku_screen.dart';
import 'screens/teacher_dashboard_screen.dart';
import 'screens/tournament_screen.dart';
import 'theme/app_theme.dart';

class ThinkChampionApp extends StatefulWidget {
  const ThinkChampionApp({super.key});

  @override
  State<ThinkChampionApp> createState() => _ThinkChampionAppState();
}

class _ThinkChampionAppState extends State<ThinkChampionApp> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(onNavigate: (index) => setState(() => _selectedIndex = index)),
      const LearnScreen(),
      const PlayScreen(),
      const ProfileScreen(),
    ];

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routes: {
        AppRoutes.dashboard: (_) => const DashboardScreen(),
        AppRoutes.sudoku: (_) => const SudokuScreen(),
        AppRoutes.patterns: (_) => const PatternPuzzleScreen(),
        AppRoutes.riddles: (_) => const RiddlesScreen(),
        AppRoutes.maze: (_) => const MazeScreen(),
        AppRoutes.daily: (_) => const DailyPuzzleScreen(),
        AppRoutes.tournament: (_) => const TournamentScreen(),
        AppRoutes.teacher: (_) => const TeacherDashboardScreen(),
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.register: (_) => const RegisterScreen(),
      },
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: screens),
        bottomNavigationBar: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() => _selectedIndex = index);
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.menu_book_outlined),
                selectedIcon: Icon(Icons.menu_book_rounded),
                label: 'Learn',
              ),
              NavigationDestination(
                icon: Icon(Icons.sports_esports_outlined),
                selectedIcon: Icon(Icons.sports_esports_rounded),
                label: 'Play',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
