// ============================================
// Weight Goal Page - Polished
// ============================================

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';

class WeightGoalPage extends StatefulWidget {
  const WeightGoalPage({super.key});
  @override
  State<WeightGoalPage> createState() => _WeightGoalPageState();
}

class _WeightGoalPageState extends State<WeightGoalPage> {
  final _box = Hive.box('auth');
  late TextEditingController _goal;

  @override
  void initState() {
    super.initState();
    _goal = TextEditingController(
        text: '${_box.get('weight_goal', defaultValue: '')}');
  }

  void _save() {
    _box.put('weight_goal', _goal.text);
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Weight goal saved')));
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(loc.get('weight_goal'))),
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
            child: Icon(Icons.flag_outlined,
                size: 40, color: theme.colorScheme.primary),
          ),
          const SizedBox(height: 24),
          Text(loc.get('target_weight'), style: theme.textTheme.headlineMedium),
          const SizedBox(height: 24),
          TextField(
            controller: _goal,
            decoration: InputDecoration(
                labelText: loc.get('target_weight_label'),
                prefixIcon: const Icon(Icons.monitor_weight_outlined)),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: _save,
            icon: const Icon(Icons.save_outlined),
            label: Text(loc.get('save_goal')),
          ),
          const Spacer(flex: 2),
        ]),
      ),
    );
  }

  @override
  void dispose() {
    _goal.dispose();
    super.dispose();
  }
}
