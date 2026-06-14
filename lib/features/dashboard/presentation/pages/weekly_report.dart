// ============================================
// Weekly Report - Polished
// ============================================

import 'package:flutter/material.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';
import '../../../../core/network/api_client.dart';

class WeeklyReportPage extends StatefulWidget {
  const WeeklyReportPage({super.key});
  @override
  State<WeeklyReportPage> createState() => _WeeklyReportPageState();
}

class _WeeklyReportPageState extends State<WeeklyReportPage> {
  final _dio = ApiClient().dio;
  Map _summary = {};
  List _weights = [];
  List _injections = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final s = await _dio.get('/report/summary');
      final w = await _dio.get('/weights');
      final i = await _dio.get('/injections');
      setState(() {
        _summary = s.data;
        _weights = w.data['data'];
        _injections = i.data['data'];
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);
    if (_loading)
      return const Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      appBar: AppBar(title: Text(loc.get('weekly_report'))),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [Color(0xFF5B9BD5), Color(0xFF3D7AB5)]),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                    color: const Color(0xFF5B9BD5).withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8))
              ]),
          child: Column(children: [
            Text(loc.get('weekly_summary'),
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 20),
            Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              _stat(
                  loc.get('medications'),
                  '${_summary['total_medications'] ?? 0}',
                  Icons.medication_outlined),
              _stat(
                  loc.get('injections'),
                  '${_summary['total_injections'] ?? 0}',
                  Icons.vaccines_outlined),
              _stat(loc.get('weight'), '${_summary['last_weight'] ?? '-'}',
                  Icons.monitor_weight_outlined),
              _stat(loc.get('symptoms'), '${_summary['total_symptoms'] ?? 0}',
                  Icons.healing_outlined),
            ]),
          ]),
        ),
        const SizedBox(height: 28),
        Text(loc.get('recent_injections'), style: theme.textTheme.titleMedium),
        const SizedBox(height: 12),
        if (_injections.isEmpty)
          _empty(loc.get('no_injections'), theme)
        else
          ..._injections.take(5).map((i) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                    color: theme.cardTheme.color,
                    borderRadius: BorderRadius.circular(16)),
                child: Row(children: [
                  Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                          color: const Color(0xFF009688).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.vaccines_outlined,
                          color: Color(0xFF009688), size: 24)),
                  const SizedBox(width: 14),
                  Expanded(
                      child: Text('${loc.get('injections')} #${i[0]}',
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 14))),
                  Text('${i[3]}  •  ${i[4]}',
                      style: theme.textTheme.bodyMedium),
                ]),
              )),
        const SizedBox(height: 24),
        Text(loc.get('recent_weights'), style: theme.textTheme.titleMedium),
        const SizedBox(height: 12),
        if (_weights.isEmpty)
          _empty(loc.get('no_weights'), theme)
        else
          ..._weights.take(5).map((w) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                    color: theme.cardTheme.color,
                    borderRadius: BorderRadius.circular(16)),
                child: Row(children: [
                  Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                          color: const Color(0xFFE67E22).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.monitor_weight_outlined,
                          color: Color(0xFFE67E22), size: 24)),
                  const SizedBox(width: 14),
                  Expanded(
                      child: Text('${w[2]} kg',
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 14))),
                  Text('${w[3]}', style: theme.textTheme.bodyMedium),
                ]),
              )),
      ]),
    );
  }

  Widget _stat(String label, String value, IconData icon) {
    return Column(children: [
      Icon(icon, color: Colors.white70, size: 26),
      const SizedBox(height: 6),
      Text(value,
          style: const TextStyle(
              color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
      Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11)),
    ]);
  }

  Widget _empty(String text, ThemeData theme) {
    return Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(16)),
        child: Center(child: Text(text, style: theme.textTheme.bodyMedium)));
  }
}
