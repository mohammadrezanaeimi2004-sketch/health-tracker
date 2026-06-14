// ============================================
// Dashboard — stats overview + weight trend chart
// ============================================

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';
import '../../../../core/network/api_client.dart';
import 'pdf_report.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final _dio = ApiClient().dio;
  Map _summary = {};
  List _weights = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    try {
      final s = await _dio.get('/report/summary');
      final w = await _dio.get('/weights');
      setState(() {
        _summary = s.data;
        _weights = List.from(w.data['data']);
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
      appBar: AppBar(
        title: Text(loc.get('my_health')),
        actions: [
          IconButton(
              icon: const Icon(Icons.local_hospital_outlined),
              onPressed: () => Navigator.pushNamed(context, '/doctor-report')),
          IconButton(
              icon: const Icon(Icons.picture_as_pdf_outlined),
              onPressed: () => PdfReport.generate()),
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Row(children: [
          _stat(loc.get('medications'), '${_summary['total_medications'] ?? 0}',
              Icons.medication_outlined, const Color(0xFF5B9BD5), theme),
          const SizedBox(width: 10),
          _stat(loc.get('injections'), '${_summary['total_injections'] ?? 0}',
              Icons.vaccines_outlined, const Color(0xFF009688), theme),
          const SizedBox(width: 10),
          _stat(loc.get('weight'), '${_summary['last_weight'] ?? '-'}',
              Icons.monitor_weight_outlined, const Color(0xFFE67E22), theme),
          const SizedBox(width: 10),
          _stat(loc.get('symptoms'), '${_summary['total_symptoms'] ?? 0}',
              Icons.healing_outlined, const Color(0xFFE74C3C), theme),
        ]),
        const SizedBox(height: 24),
        if (_weights.length >= 2) ...[
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(loc.get('weight_trend'), style: theme.textTheme.titleMedium),
            Icon(Icons.chevron_right,
                size: 20, color: theme.textTheme.bodyMedium?.color),
          ]),
          const SizedBox(height: 12),
          Container(
            height: 180,
            decoration: BoxDecoration(
                color: theme.cardTheme.color,
                borderRadius: BorderRadius.circular(20)),
            padding: const EdgeInsets.all(16),
            child: LineChart(LineChartData(
              gridData: const FlGridData(show: false),
              titlesData: const FlTitlesData(show: false),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                    spots: _weights
                        .asMap()
                        .entries
                        .map((e) => FlSpot(
                            e.key.toDouble(), (e.value[2] as num).toDouble()))
                        .toList(),
                    isCurved: true,
                    color: const Color(0xFF5B9BD5),
                    barWidth: 2.5,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                        show: true,
                        color: const Color(0xFF5B9BD5).withOpacity(0.06)))
              ],
            )),
          ),
        ],
      ]),
    );
  }

  Widget _stat(
      String label, String value, IconData icon, Color color, ThemeData theme) {
    final loc = AppLocalizations.of(context);
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (label == loc.get('medications'))
            Navigator.pushNamed(context, '/medications');
          else if (label == loc.get('injections'))
            Navigator.pushNamed(context, '/injections');
          else if (label == loc.get('weight'))
            Navigator.pushNamed(context, '/weight');
          else if (label == loc.get('symptoms'))
            Navigator.pushNamed(context, '/symptoms');
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
              color: color.withOpacity(0.06),
              borderRadius: BorderRadius.circular(16)),
          child: Column(children: [
            Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: color, size: 22)),
            const SizedBox(height: 10),
            Text(value,
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 4),
            Text(label, style: theme.textTheme.labelMedium),
          ]),
        ),
      ),
    );
  }
}
