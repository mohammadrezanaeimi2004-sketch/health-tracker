// ============================================
// Doctor Report — share health summary (Localized)
// ============================================

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/network/api_client.dart';
import 'pdf_report.dart';

class DoctorReportPage extends StatefulWidget {
  const DoctorReportPage({super.key});
  @override
  State<DoctorReportPage> createState() => _DoctorReportPageState();
}

class _DoctorReportPageState extends State<DoctorReportPage> {
  final _dio = ApiClient().dio;
  Map _summary = {};
  List _weights = [];
  List _injections = [];
  List _symptoms = [];
  bool _loading = true;
  String _range = 'month';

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
      final sy = await _dio.get('/symptoms');
      setState(() {
        _summary = s.data;
        _weights = List.from(w.data['data']);
        _injections = List.from(i.data['data']);
        _symptoms = List.from(sy.data['data']);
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
        title: Text(loc.get('doctor_report') ?? 'Doctor Report'),
        actions: [
          IconButton(icon: const Icon(Icons.share), onPressed: _shareReport),
          IconButton(
              icon: const Icon(Icons.picture_as_pdf_outlined),
              onPressed: () => PdfReport.generate()),
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        // Range selector
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          _rangeChip(loc.get('1_week') ?? '1 Week', 'week'),
          const SizedBox(width: 8),
          _rangeChip(loc.get('1_month') ?? '1 Month', 'month'),
          const SizedBox(width: 8),
          _rangeChip(loc.get('3_months') ?? '3 Months', '3months'),
        ]),
        const SizedBox(height: 20),

        // Summary card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [Color(0xFF5B9BD5), Color(0xFF3D7AB5)]),
              borderRadius: BorderRadius.circular(20)),
          child: Column(children: [
            Text(loc.get('health_summary') ?? 'Health Summary',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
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
        const SizedBox(height: 24),

        // Weight chart
        if (_weights.isNotEmpty) ...[
          Text(loc.get('weight_history') ?? 'Weight History',
              style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          Container(
            height: 200,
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
          const SizedBox(height: 24),
        ],

        // Injections
        if (_injections.isNotEmpty) ...[
          Text(loc.get('recent_injections'),
              style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          ..._injections.take(5).map((i) => _listTile(
              '💉 ${loc.get('injection') ?? 'Injection'} #${i[0]}',
              '${i[3]} — ${i[4]}',
              theme)),
          const SizedBox(height: 24),
        ],

        // Symptoms
        if (_symptoms.isNotEmpty) ...[
          Text(loc.get('symptoms_log') ?? 'Symptoms Log',
              style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          ..._symptoms.take(5).map((s) => _listTile('🤒 ${s[2]}',
              '${loc.get('severity')}: ${s[3]}/10 — ${s[4]}', theme)),
        ],

        const SizedBox(height: 30),
        // Share button
        SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
                onPressed: _shareReport,
                icon: const Icon(Icons.share),
                label:
                    Text(loc.get('share_with_doctor') ?? 'Share with Doctor'))),
      ]),
    );
  }

  Widget _rangeChip(String label, String value) {
    return ChoiceChip(
      label: Text(label),
      selected: _range == value,
      onSelected: (_) => setState(() => _range = value),
      selectedColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
    );
  }

  Widget _stat(String label, String value, IconData icon) {
    return Column(children: [
      Icon(icon, color: Colors.white70, size: 24),
      const SizedBox(height: 4),
      Text(value,
          style: const TextStyle(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11)),
    ]);
  }

  Widget _listTile(String title, String subtitle, ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: theme.cardTheme.color,
          borderRadius: BorderRadius.circular(16)),
      child: Row(children: [
        Expanded(
            child: Text(title,
                style: const TextStyle(fontWeight: FontWeight.w600))),
        Text(subtitle, style: theme.textTheme.bodyMedium)
      ]),
    );
  }

  void _shareReport() {
    final loc = AppLocalizations.of(context);
    final buffer = StringBuffer();
    buffer.writeln('🩺 ${loc.get('health_report') ?? 'Health Report'}');
    buffer.writeln('━━━━━━━━━━━━━━━━━━');
    buffer.writeln(
        '${loc.get('medications')}: ${_summary['total_medications'] ?? 0}');
    buffer.writeln(
        '${loc.get('injections')}: ${_summary['total_injections'] ?? 0}');
    buffer
        .writeln('${loc.get('weight')}: ${_summary['last_weight'] ?? '-'} kg');
    buffer
        .writeln('${loc.get('symptoms')}: ${_summary['total_symptoms'] ?? 0}');
    buffer.writeln('━━━━━━━━━━━━━━━━━━');
    buffer.writeln('Health Tracker Pro');
    Share.share(buffer.toString(),
        subject: loc.get('health_report') ?? 'Health Report');
  }
}
