// ============================================
// Weight Page — chart with goal line + touch tooltip
// ============================================

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';
import '../bloc/weight_bloc.dart';
import '../bloc/weight_event.dart';
import '../bloc/weight_state.dart';

class WeightPage extends StatefulWidget {
  const WeightPage({super.key});
  @override
  State<WeightPage> createState() => _WeightPageState();
}

class _WeightPageState extends State<WeightPage> {
  String _filterDate = '';

  @override
  void initState() {
    super.initState();
    context.read<WeightBloc>().add(LoadWeights());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);

    // Read weight goal from Hive
    final goalBox = Hive.box('auth');
    final goalStr = goalBox.get('weight_goal', defaultValue: '');
    final goal = double.tryParse(goalStr is String ? goalStr : '') ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.get('weight')),
        actions: [
          if (_filterDate.isNotEmpty)
            IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => setState(() => _filterDate = '')),
          IconButton(
              icon: const Icon(Icons.calendar_today_outlined),
              onPressed: () async {
                final d = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030));
                if (d != null)
                  setState(() => _filterDate =
                      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}');
              }),
          IconButton(
              icon: const Icon(Icons.flag_outlined),
              onPressed: () => Navigator.pushNamed(context, '/weight-goal')),
        ],
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: _addDialog, child: const Icon(Icons.add)),
      body: BlocBuilder<WeightBloc, WeightState>(
        builder: (context, state) {
          if (state is WeightLoading)
            return const Center(child: CircularProgressIndicator());
          if (state is WeightLoaded) {
            var list = state.weights;
            if (_filterDate.isNotEmpty)
              list = list.where((w) => '${w[3]}' == _filterDate).toList();
            if (list.isEmpty)
              return Center(
                  child: Text(loc.get('no_data'),
                      style: theme.textTheme.bodyMedium));

            final spots = list
                .asMap()
                .entries
                .map((e) =>
                    FlSpot(e.key.toDouble(), (e.value[2] as num).toDouble()))
                .toList();
            final maxIndex = (spots.length - 1).toDouble();

            return Column(children: [
              if (_filterDate.isNotEmpty)
                Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    color: theme.colorScheme.primary.withOpacity(0.06),
                    child: Text('${loc.get('filter')}: $_filterDate',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w500))),
              SizedBox(
                height: 200,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: LineChart(LineChartData(
                    gridData: const FlGridData(show: false),
                    titlesData: const FlTitlesData(show: false),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      // Weight trend
                      LineChartBarData(
                          spots: spots,
                          isCurved: true,
                          color: theme.colorScheme.primary,
                          barWidth: 2.5,
                          dotData: const FlDotData(show: false),
                          belowBarData: BarAreaData(
                              show: true,
                              color:
                                  theme.colorScheme.primary.withOpacity(0.05))),
                      // Dashed goal line
                      if (goal > 0)
                        LineChartBarData(
                            spots: [FlSpot(0, goal), FlSpot(maxIndex, goal)],
                            isCurved: false,
                            color: Colors.red,
                            barWidth: 2,
                            dashArray: const [8, 4],
                            dotData: const FlDotData(show: false)),
                    ],
                    // Touch tooltip showing weight + date
                    lineTouchData: LineTouchData(
                      touchTooltipData: LineTouchTooltipData(
                        getTooltipItems: (touched) => touched.map((s) {
                          final date = list[s.spotIndex][3];
                          return LineTooltipItem(
                              '${s.y.toStringAsFixed(1)} kg',
                              const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14),
                              children: [
                                TextSpan(
                                    text: '\n$date',
                                    style: const TextStyle(
                                        color: Colors.white70, fontSize: 11))
                              ]);
                        }).toList(),
                      ),
                    ),
                  )),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: list.length,
                  itemBuilder: (c, i) => Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                        color: theme.cardTheme.color,
                        borderRadius: BorderRadius.circular(16)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      leading: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                              color: const Color(0xFFE67E22).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.monitor_weight_outlined,
                              color: Color(0xFFE67E22), size: 24)),
                      title: Text('${list[i][2]} kg',
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 15)),
                      subtitle: Text('${list[i][3]}',
                          style: theme.textTheme.bodyMedium),
                      trailing: IconButton(
                          icon: const Icon(Icons.delete_outlined,
                              color: Colors.red, size: 22),
                          onPressed: () => context
                              .read<WeightBloc>()
                              .add(DeleteWeight(list[i][0]))),
                    ),
                  ),
                ),
              ),
            ]);
          }
          return const SizedBox();
        },
      ),
    );
  }

  void _addDialog() async {
    final loc = AppLocalizations.of(context);
    final w = TextEditingController();
    final d = TextEditingController(
        text:
            '${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}');
    final n = TextEditingController();
    await showDialog(
        context: context,
        builder: (c) => AlertDialog(
              title: Text(loc.get('log_weight')),
              content: Column(mainAxisSize: MainAxisSize.min, children: [
                TextField(
                    controller: w,
                    decoration: InputDecoration(labelText: loc.get('weight')),
                    keyboardType: TextInputType.number),
                const SizedBox(height: 12),
                TextField(
                    controller: d,
                    decoration: InputDecoration(labelText: loc.get('date'))),
                const SizedBox(height: 12),
                TextField(
                    controller: n,
                    decoration: InputDecoration(labelText: loc.get('note'))),
              ]),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(c),
                    child: Text(loc.get('cancel'))),
                ElevatedButton(
                    onPressed: () {
                      context.read<WeightBloc>().add(AddWeight({
                            'weight': double.tryParse(w.text) ?? 0,
                            'date': d.text,
                            'note': n.text
                          }));
                      Navigator.pop(c);
                    },
                    child: Text(loc.get('save'))),
              ],
            ));
  }
}
