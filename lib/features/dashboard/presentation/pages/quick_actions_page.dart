// ============================================
// Quick Actions Page - Polished (Grid)
// ============================================

import 'package:flutter/material.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';

class QuickActionsPage extends StatelessWidget {
  const QuickActionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(loc.get('quick_access'))),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.4,
          children: [
            _card(Icons.vaccines_outlined, loc.get('log_injection'),
                () => Navigator.pushNamed(context, '/injections'), theme),
            _card(Icons.monitor_weight_outlined, loc.get('log_weight'),
                () => Navigator.pushNamed(context, '/weight'), theme),
            _card(Icons.healing_outlined, loc.get('log_symptom'),
                () => Navigator.pushNamed(context, '/symptoms'), theme),
            _card(Icons.picture_as_pdf_outlined, loc.get('export_pdf'),
                () => Navigator.pushNamed(context, '/dashboard'), theme),
            _card(Icons.flag_outlined, loc.get('weight_goal'),
                () => Navigator.pushNamed(context, '/weight-goal'), theme),
            _card(Icons.backup_outlined, loc.get('backup_data'),
                () => Navigator.pushNamed(context, '/backup'), theme),
            _card(Icons.bar_chart_outlined, loc.get('weekly_report'),
                () => Navigator.pushNamed(context, '/weekly-report'), theme),
            _card(Icons.calendar_today_outlined, loc.get('calendar'),
                () => Navigator.pushNamed(context, '/calendar'), theme),
          ],
        ),
      ),
    );
  }

  Widget _card(
      IconData icon, String title, VoidCallback onTap, ThemeData theme) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(20)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(14)),
              child: Icon(icon, color: theme.colorScheme.primary, size: 26)),
          const SizedBox(height: 12),
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              textAlign: TextAlign.center),
        ]),
      ),
    );
  }
}
