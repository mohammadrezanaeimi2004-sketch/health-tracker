// ============================================
// Symptoms Page - Polished
// ============================================

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:health_tracker/features/symptoms/presentation/bloc/symptom_bloc.dart';
import 'package:health_tracker/features/symptoms/presentation/bloc/symptom_event.dart';
import 'package:health_tracker/features/symptoms/presentation/bloc/symptom_state.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';

class SymptomPage extends StatefulWidget {
  const SymptomPage({super.key});
  @override
  State<SymptomPage> createState() => _SymptomPageState();
}

class _SymptomPageState extends State<SymptomPage> {
  String _filterDate = '';

  @override
  void initState() {
    super.initState();
    context.read<SymptomBloc>().add(LoadSymptoms());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.get('symptoms')),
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
      body: BlocBuilder<SymptomBloc, SymptomState>(
        builder: (context, state) {
          if (state is SymptomLoading)
            return const Center(child: CircularProgressIndicator());
          if (state is SymptomLoaded) {
            var list = state.symptoms;
            if (_filterDate.isNotEmpty)
              list = list.where((s) => '${s[4]}' == _filterDate).toList();
            if (list.isEmpty)
              return Center(
                  child: Text(loc.get('no_data'),
                      style: theme.textTheme.bodyMedium));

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
                              color: Colors.red.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.healing_outlined,
                              color: Colors.red, size: 24)),
                      title: Text('${list[i][2]}',
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 15)),
                      subtitle: Text(
                          '${loc.get('severity')}: ${list[i][3]}/10  •  ${list[i][4]}',
                          style: theme.textTheme.bodyMedium),
                      trailing: IconButton(
                          icon: const Icon(Icons.delete_outlined,
                              color: Colors.red, size: 22),
                          onPressed: () => context
                              .read<SymptomBloc>()
                              .add(DeleteSymptom(list[i][0]))),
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
    final n = TextEditingController();
    final s = TextEditingController();
    final d = TextEditingController(
        text:
            '${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}');
    final nt = TextEditingController();

    await showDialog(
        context: context,
        builder: (c) => AlertDialog(
              title: Text(loc.get('log_symptom')),
              content: Column(mainAxisSize: MainAxisSize.min, children: [
                TextField(
                    controller: n,
                    decoration:
                        InputDecoration(labelText: loc.get('symptoms'))),
                const SizedBox(height: 12),
                TextField(
                    controller: s,
                    decoration: InputDecoration(labelText: loc.get('severity')),
                    keyboardType: TextInputType.number),
                const SizedBox(height: 12),
                TextField(
                    controller: d,
                    decoration: InputDecoration(labelText: loc.get('date'))),
                const SizedBox(height: 12),
                TextField(
                    controller: nt,
                    decoration: InputDecoration(labelText: loc.get('note'))),
              ]),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(c),
                    child: Text(loc.get('cancel'))),
                ElevatedButton(
                    onPressed: () {
                      context.read<SymptomBloc>().add(AddSymptom({
                            'name': n.text,
                            'severity': int.tryParse(s.text) ?? 1,
                            'date': d.text,
                            'note': nt.text
                          }));
                      Navigator.pop(c);
                    },
                    child: Text(loc.get('save'))),
              ],
            ));
  }
}
