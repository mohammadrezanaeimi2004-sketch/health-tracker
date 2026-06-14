// ============================================
// Main Screen - Bottom Navigation (Polished)
// ============================================

import 'package:flutter/material.dart';
import 'package:health_tracker/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:health_tracker/features/dashboard/presentation/pages/track_page.dart';
import 'package:health_tracker/features/medication/presentation/pages/medication_page.dart';
import 'package:health_tracker/features/auth/presentation/pages/profile_page.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;

  final _pages = [
    DashboardPage(),
    MedicationPage(),
    TrackPage(),
    ProfilePage()
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);

    return Scaffold(
      body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200), child: _pages[_index]),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: theme.bottomNavigationBarTheme.backgroundColor,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -2))
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          selectedItemColor: theme.colorScheme.primary,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 11,
          unselectedFontSize: 10,
          elevation: 0,
          items: [
            BottomNavigationBarItem(
                icon: const Icon(Icons.home_outlined), label: loc.get('home')),
            BottomNavigationBarItem(
                icon: const Icon(Icons.medication_outlined),
                label: loc.get('medications')),
            BottomNavigationBarItem(
                icon: const Icon(Icons.show_chart), label: loc.get('track')),
            BottomNavigationBarItem(
                icon: const Icon(Icons.person_outline),
                label: loc.get('profile')),
          ],
        ),
      ),
    );
  }
}
