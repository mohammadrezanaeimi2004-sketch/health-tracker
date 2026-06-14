// ============================================
// Settings Page — theme, language, notifications & account
// ============================================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:health_tracker/core/theme/theme_provider.dart';
import 'package:health_tracker/core/localization/language_provider.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifications = true;
  bool _biometric = false;
  String _weightUnit = 'kg';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);
    final languageProvider = Provider.of<LanguageProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text(loc.get('settings'))),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        // Account
        _sectionHeader(loc.get('profile'), theme), const SizedBox(height: 8),
        _tile(loc.get('profile'), loc.get('edit_profile'), Icons.person_outline,
            onTap: () => Navigator.pushNamed(context, '/profile')),
        _tile(loc.get('change_password'), 'Update your password',
            Icons.lock_outline,
            onTap: () {}),
        _tile(loc.get('biometric_lock'), 'Use fingerprint or face',
            Icons.fingerprint,
            trailing: Switch(
                value: _biometric,
                onChanged: (v) => setState(() => _biometric = v))),
        const SizedBox(height: 28),

        // Appearance
        _sectionHeader(loc.get('dark_mode'), theme), const SizedBox(height: 8),
        Consumer<ThemeProvider>(
            builder: (context, provider, _) => _tile(loc.get('dark_mode'),
                'Switch between light and dark theme', Icons.dark_mode_outlined,
                trailing: Switch(
                    value: provider.isDark,
                    onChanged: (_) => provider.toggle()))),
        const SizedBox(height: 28),

        // Notifications
        _sectionHeader(loc.get('notifications'), theme),
        const SizedBox(height: 8),
        _tile(loc.get('reminders'), 'Injection & medication alerts',
            Icons.alarm_outlined,
            trailing: Switch(
                value: _notifications,
                onChanged: (v) => setState(() => _notifications = v))),
        _tile(loc.get('notification_sound'), 'Choose alert tone',
            Icons.music_note_outlined,
            onTap: () {}),
        const SizedBox(height: 28),

        // Preferences
        _sectionHeader(loc.get('preferences'), theme),
        const SizedBox(height: 8),
        _tile(
            loc.get('weight_unit'), _weightUnit, Icons.monitor_weight_outlined,
            trailing: DropdownButton<String>(
                value: _weightUnit,
                items: const [
                  DropdownMenuItem(value: 'kg', child: Text('kg')),
                  DropdownMenuItem(value: 'lb', child: Text('lb'))
                ],
                onChanged: (v) => setState(() => _weightUnit = v!),
                underline: const SizedBox())),
        _tile(
            loc.get('language'),
            languageProvider.locale.languageCode == 'en'
                ? 'English'
                : 'Persian',
            Icons.language_outlined,
            trailing: DropdownButton<String>(
                value: languageProvider.locale.languageCode,
                items: const [
                  DropdownMenuItem(value: 'en', child: Text('English')),
                  DropdownMenuItem(value: 'fa', child: Text('فارسی'))
                ],
                onChanged: (v) => languageProvider.setLocale(Locale(v!)),
                underline: const SizedBox())),
        const SizedBox(height: 28),

        // Data & Privacy
        _sectionHeader(loc.get('data_privacy'), theme),
        const SizedBox(height: 8),
        _tile(
            loc.get('backup_data'), 'Export all records', Icons.backup_outlined,
            onTap: () => Navigator.pushNamed(context, '/backup')),
        _tile(loc.get('calendar_view'), 'Injection timeline',
            Icons.calendar_month_outlined,
            onTap: () => Navigator.pushNamed(context, '/calendar')),
        _tile(loc.get('weekly_report'), 'Health summary',
            Icons.bar_chart_outlined,
            onTap: () => Navigator.pushNamed(context, '/weekly-report')),
        _tile(loc.get('delete_account'), 'Remove all data',
            Icons.delete_forever_outlined,
            textColor: Colors.red, onTap: () {}),
        const SizedBox(height: 28),

        // About
        _sectionHeader(loc.get('about'), theme), const SizedBox(height: 8),
        _tile(loc.get('version'), '2.0.0', Icons.tag_outlined),
        _tile(loc.get('developer'), 'Health Tracker Pro', Icons.code_outlined),
        _tile(loc.get('privacy_policy'), 'How we handle your data',
            Icons.privacy_tip_outlined,
            onTap: () {}),
        _tile(loc.get('terms'), 'Usage agreement', Icons.description_outlined,
            onTap: () {}),
        const SizedBox(height: 36),

        // Sign Out
        SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, '/login'),
              icon: const Icon(Icons.logout, size: 18),
              label: Text(loc.get('sign_out')),
              style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  padding: const EdgeInsets.all(14)),
            )),
        const SizedBox(height: 20),
      ]),
    );
  }

  Widget _sectionHeader(String title, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 4),
      child: Text(title,
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.primary,
              letterSpacing: 1.2)),
    );
  }

  Widget _tile(String title, String subtitle, IconData icon,
      {Widget? trailing, VoidCallback? onTap, Color? textColor}) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(16)),
        child: Row(children: [
          Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                  color: (textColor ?? theme.colorScheme.primary)
                      .withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12)),
              child: Icon(icon,
                  color: textColor ?? theme.colorScheme.primary, size: 22)),
          const SizedBox(width: 14),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(title,
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: textColor)),
                if (subtitle.isNotEmpty) const SizedBox(height: 2),
                if (subtitle.isNotEmpty)
                  Text(subtitle,
                      style:
                          theme.textTheme.bodyMedium?.copyWith(fontSize: 12)),
              ])),
          if (trailing != null) trailing,
        ]),
      ),
    );
  }
}
