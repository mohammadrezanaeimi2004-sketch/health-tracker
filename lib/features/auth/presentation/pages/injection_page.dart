// ============================================
// Injections Page - Polished
// ============================================

import 'package:flutter/material.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/notification_service.dart';

class InjectionPage extends StatefulWidget {
  const InjectionPage({super.key});
  @override
  State<InjectionPage> createState() => _InjectionPageState();
}

class _InjectionPageState extends State<InjectionPage> {
  final _dio = ApiClient().dio;
  List _injections = [];
  List _meds = [];
  bool _loading = true;
  int? _selectedMedId;
  String _filterDate = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final iRes = await _dio.get('/injections');
      final mRes = await _dio.get('/medications');
      setState(() {
        _injections = List.from(iRes.data['data']);
        _meds = List.from(mRes.data['data']);
        if (_meds.isNotEmpty) _selectedMedId = _meds[0][0];
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  List get _filteredList => _filterDate.isEmpty
      ? _injections
      : _injections.where((i) => '${i[3]}' == _filterDate).toList();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);
    final list = _filteredList;

    if (_loading)
      return const Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.get('injections')),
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
        ],
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: _addDialog, child: const Icon(Icons.add)),
      body: Column(children: [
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
        Expanded(
          child: list.isEmpty
              ? Center(
                  child: Text(loc.get('no_data'),
                      style: theme.textTheme.bodyMedium))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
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
                              color: const Color(0xFF009688).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.vaccines_outlined,
                              color: Color(0xFF009688), size: 24)),
                      title: Text('${loc.get('injections')} #${list[i][0]}',
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 15)),
                      subtitle: Text('${list[i][3]}  •  ${list[i][4]}',
                          style: theme.textTheme.bodyMedium),
                      trailing: IconButton(
                          icon: const Icon(Icons.delete_outlined,
                              color: Colors.red, size: 22),
                          onPressed: () async {
                            await _dio.delete('/injections/${list[i][0]}');
                            _load();
                          }),
                    ),
                  ),
                ),
        ),
      ]),
    );
  }

  void _addDialog() async {
    final loc = AppLocalizations.of(context);
    final d = TextEditingController(
        text:
            '${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}');
    final t = TextEditingController(text: '08:00');
    final s = TextEditingController();
    final n = TextEditingController();
    int medId = _selectedMedId ?? 0;

    await showDialog(
        context: context,
        builder: (c) => StatefulBuilder(
            builder: (c, setSt) => AlertDialog(
                  title: Text(loc.get('log_injection')),
                  content: SingleChildScrollView(
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                    DropdownButtonFormField<int>(
                        value: medId,
                        items: _meds
                            .map((m) => DropdownMenuItem<int>(
                                value: m[0], child: Text('${m[2]}')))
                            .toList(),
                        onChanged: (v) => setSt(() => medId = v!),
                        decoration:
                            InputDecoration(labelText: loc.get('medications'))),
                    const SizedBox(height: 14),
                    TextField(
                        controller: d,
                        decoration:
                            InputDecoration(labelText: loc.get('date'))),
                    const SizedBox(height: 14),
                    TextField(
                        controller: t,
                        decoration:
                            InputDecoration(labelText: loc.get('time'))),
                    const SizedBox(height: 14),
                    TextField(
                        controller: s,
                        decoration:
                            InputDecoration(labelText: loc.get('site'))),
                    const SizedBox(height: 14),
                    TextField(
                        controller: n,
                        decoration:
                            InputDecoration(labelText: loc.get('note'))),
                  ])),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(c),
                        child: Text(loc.get('cancel'))),
                    ElevatedButton(
                        onPressed: () async {
                          await _dio.post('/injections', data: {
                            'med_id': medId,
                            'date': d.text,
                            'time': t.text,
                            'site': s.text,
                            'note': n.text
                          });
                          Navigator.pop(c);
                          _load();
                          final parts = t.text.split(':');
                          if (parts.length == 2) {
                            NotificationService.scheduleReminder(
                                DateTime.now().millisecondsSinceEpoch.hashCode,
                                loc.get('injection_reminder'),
                                loc.get('time_to_inject'),
                                int.tryParse(parts[0]) ?? 8,
                                int.tryParse(parts[1]) ?? 0);
                          }
                        },
                        child: Text(loc.get('save'))),
                  ],
                )));
  }
}
