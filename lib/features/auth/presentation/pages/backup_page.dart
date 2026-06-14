// ============================================
// Backup Page - Polished
// ============================================

import 'package:flutter/material.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';
import '../../../../core/network/api_client.dart';

class BackupPage extends StatefulWidget {
  const BackupPage({super.key});
  @override
  State<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends State<BackupPage> {
  final _dio = ApiClient().dio;
  Map _data = {};
  bool _loading = false;

  Future<void> _export() async {
    setState(() => _loading = true);
    try {
      final m = await _dio.get('/medications');
      final i = await _dio.get('/injections');
      final w = await _dio.get('/weights');
      final s = await _dio.get('/symptoms');
      setState(() {
        _data = {
          'medications': m.data['data'],
          'injections': i.data['data'],
          'weights': w.data['data'],
          'symptoms': s.data['data']
        };
        _loading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: const Text('Data exported'),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12))));
      }
    } catch (e) {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(loc.get('backup'))),
      body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            const Spacer(flex: 2),
            Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(24)),
                child: Icon(Icons.cloud_download_outlined,
                    size: 40, color: theme.colorScheme.primary)),
            const SizedBox(height: 24),
            Text(loc.get('export_data'), style: theme.textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(loc.get('export_sub'), style: theme.textTheme.bodyMedium),
            const SizedBox(height: 36),
            SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _loading ? null : _export,
                  icon: _loading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.download_outlined),
                  label: Text(
                      _loading ? loc.get('fetching') : loc.get('export_data')),
                )),
            const SizedBox(height: 28),
            if (_data.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16)),
                child: Column(children: [
                  _stat(loc.get('medications'),
                      _data['medications']?.length ?? 0, theme),
                  _stat(loc.get('injections'), _data['injections']?.length ?? 0,
                      theme),
                  _stat(
                      loc.get('weight'), _data['weights']?.length ?? 0, theme),
                  _stat(loc.get('symptoms'), _data['symptoms']?.length ?? 0,
                      theme),
                ]),
              ),
            const Spacer(flex: 2),
          ])),
    );
  }

  Widget _stat(String label, int count, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: theme.textTheme.bodyLarge),
        Text('$count',
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: theme.colorScheme.primary)),
      ]),
    );
  }
}
