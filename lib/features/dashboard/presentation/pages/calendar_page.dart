// ============================================
// Calendar Page - Polished
// ============================================

import 'package:flutter/material.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';
import '../../../../core/network/api_client.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});
  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  final _dio = ApiClient().dio;
  Map<String, List> _events = {};
  DateTime _selectedDate = DateTime.now();
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final i = await _dio.get('/injections');
      for (var inj in List.from(i.data['data'])) {
        final date = '${inj[3]}';
        _events[date] = [...(_events[date] ?? []), '💉 Injection #${inj[0]}'];
      }
      setState(() => _loading = false);
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  String _dateKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);
    if (_loading)
      return const Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      appBar: AppBar(title: Text(loc.get('calendar'))),
      body: Column(children: [
        CalendarDatePicker(
            initialDate: _selectedDate,
            firstDate: DateTime(2020),
            lastDate: DateTime(2030),
            onDateChanged: (d) => setState(() => _selectedDate = d)),
        const Divider(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(children: [
            Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12)),
                child: Icon(Icons.today,
                    color: theme.colorScheme.primary, size: 22)),
            const SizedBox(width: 12),
            Text(_dateKey(_selectedDate), style: theme.textTheme.titleMedium),
          ]),
        ),
        Expanded(
          child: _events[_dateKey(_selectedDate)] == null
              ? Center(
                  child: Text(loc.get('no_data'),
                      style: theme.textTheme.bodyMedium))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _events[_dateKey(_selectedDate)]!.length,
                  itemBuilder: (c, i) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                        color: theme.cardTheme.color,
                        borderRadius: BorderRadius.circular(16)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 4),
                      leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                              color: theme.colorScheme.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12)),
                          child: Icon(Icons.event,
                              color: theme.colorScheme.primary, size: 22)),
                      title: Text(_events[_dateKey(_selectedDate)]![i],
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500)),
                    ),
                  ),
                ),
        ),
      ]),
    );
  }
}
