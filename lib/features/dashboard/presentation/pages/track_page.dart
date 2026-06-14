// ============================================
// Track Page - Polished Tabs
// ============================================

import 'package:flutter/material.dart';
import 'package:health_tracker/features/injection/presentation/pages/injection_page.dart';
import 'package:health_tracker/features/weight/presentation/pages/weight_page.dart';
import 'package:health_tracker/features/symptoms/presentation/pages/symptom_page.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';

class TrackPage extends StatefulWidget {
  const TrackPage({super.key});
  @override
  State<TrackPage> createState() => _TrackPageState();
}

class _TrackPageState extends State<TrackPage>
    with SingleTickerProviderStateMixin {
  late final _tabController = TabController(length: 3, vsync: this);

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.get('track')),
        bottom: TabBar(
          controller: _tabController,
          indicatorWeight: 3,
          indicatorColor: theme.colorScheme.primary,
          labelColor: theme.colorScheme.primary,
          unselectedLabelColor: theme.textTheme.bodyMedium?.color,
          labelStyle:
              const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          unselectedLabelStyle: const TextStyle(fontSize: 12),
          tabs: [
            Tab(
                icon: const Icon(Icons.vaccines_outlined, size: 22),
                text: loc.get('injections')),
            Tab(
                icon: const Icon(Icons.monitor_weight_outlined, size: 22),
                text: loc.get('weight')),
            Tab(
                icon: const Icon(Icons.healing_outlined, size: 22),
                text: loc.get('symptoms')),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [InjectionPage(), WeightPage(), SymptomPage()],
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
