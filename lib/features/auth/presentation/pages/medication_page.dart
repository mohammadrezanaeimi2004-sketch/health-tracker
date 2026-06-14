// ============================================
// Medications Page - Polished (Fixed)
// ============================================

import 'package:flutter/material.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';
import '../../../../core/network/api_client.dart';

class MedicationPage extends StatefulWidget {
  const MedicationPage({super.key});
  @override
  State<MedicationPage> createState() => _MedicationPageState();
}

class _MedicationPageState extends State<MedicationPage> {
  final _dio = ApiClient().dio;
  List _meds = [];
  List _filtered = [];
  bool _loading = true;
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final res = await _dio.get('/medications');
      setState(() {
        _meds = List.from(res.data['data']);
        _filtered = _meds;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  void _filter(String q) {
    setState(() => _filtered = _meds
        .where((m) => '${m[2]}'.toLowerCase().contains(q.toLowerCase()))
        .toList());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);
    if (_loading)
      return const Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      appBar: AppBar(title: Text(loc.get('medications'))),
      floatingActionButton: FloatingActionButton(
          onPressed: _addDialog, child: const Icon(Icons.add)),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            controller: _search,
            onChanged: _filter,
            decoration: InputDecoration(
                hintText: loc.get('search'),
                prefixIcon: const Icon(Icons.search_outlined),
                filled: true,
                fillColor: theme.inputDecorationTheme.fillColor,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none)),
          ),
        ),
        Expanded(
          child: _filtered.isEmpty
              ? Center(
                  child: Text(loc.get('no_data'),
                      style: theme.textTheme.bodyMedium))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _filtered.length,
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
                              color: const Color(0xFF5B9BD5).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.medication_outlined,
                              color: Color(0xFF5B9BD5), size: 24)),
                      title: Text('${_filtered[i][2]}',
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 15)),
                      subtitle: Text(
                          '${loc.get('dose')}: ${_filtered[i][3]} — ${_filtered[i][4]}x/day',
                          style: theme.textTheme.bodyMedium),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outlined,
                            color: Colors.red, size: 22),
                        onPressed: () async {
                          await _dio.delete('/medications/${_filtered[i][0]}');
                          _load();
                        },
                      ),
                    ),
                  ),
                ),
        ),
      ]),
    );
  }

  void _addDialog() async {
    final loc = AppLocalizations.of(context);
    final n = TextEditingController();
    final d = TextEditingController();
    final f = TextEditingController();
    final rt = TextEditingController(text: '08:00');
    final rd = TextEditingController(text: 'Everyday');
    await showDialog(
        context: context,
        builder: (c) => AlertDialog(
              title: Text(loc.get('add')),
              content: SingleChildScrollView(
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                TextField(
                    controller: n,
                    decoration:
                        InputDecoration(labelText: loc.get('medications'))),
                const SizedBox(height: 12),
                TextField(
                    controller: d,
                    decoration: InputDecoration(labelText: loc.get('dose'))),
                const SizedBox(height: 12),
                TextField(
                    controller: f,
                    decoration:
                        InputDecoration(labelText: loc.get('times_per_day'))),
                const SizedBox(height: 18),
                Text(loc.get('reminder'),
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14)),
                const SizedBox(height: 10),
                TextField(
                    controller: rt,
                    decoration: InputDecoration(
                        labelText: loc.get('time'),
                        prefixIcon: const Icon(Icons.access_time_outlined))),
                const SizedBox(height: 10),
                TextField(
                    controller: rd,
                    decoration: InputDecoration(
                        labelText: loc.get('days'),
                        prefixIcon: const Icon(Icons.calendar_today_outlined))),
              ])),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(c),
                    child: Text(loc.get('cancel'))),
                ElevatedButton(
                    onPressed: () async {
                      await _dio.post('/medications', data: {
                        'name': n.text,
                        'dosage': d.text,
                        'frequency': f.text,
                        'reminder_time': rt.text,
                        'reminder_days': rd.text
                      });
                      Navigator.pop(c);
                      _load();
                    },
                    child: Text(loc.get('save'))),
              ],
            ));
  }
}
