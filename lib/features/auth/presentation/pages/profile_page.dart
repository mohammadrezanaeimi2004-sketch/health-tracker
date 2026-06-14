// ============================================
// Profile Page — avatar, stats, medical info & actions
// ============================================

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';
import '../../../../core/network/api_client.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _dio = ApiClient().dio;
  final _picker = ImagePicker();
  Map _profile = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  // Load user profile from API
  Future<void> _load() async {
    try {
      final res = await _dio.get('/profile');
      if (mounted)
        setState(() {
          _profile = res.data;
          _loading = false;
        });
    } catch (e) {
      if (mounted) setState(() => _loading = false);
    }
  }

  // Pick and upload avatar as base64
  Future<void> _pickImage() async {
    final picked =
        await _picker.pickImage(source: ImageSource.gallery, maxWidth: 400);
    if (picked != null) {
      final bytes = await picked.readAsBytes();
      final base64 = base64Encode(bytes);
      await _dio.put('/profile/avatar', data: {'avatar': base64});
      if (mounted) setState(() => _profile['avatar'] = base64);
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
        title: Text(loc.get('profile')),
        actions: [
          IconButton(
              icon: const Icon(Icons.settings_outlined),
              onPressed: () => Navigator.pushNamed(context, '/settings'))
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          // Avatar
          GestureDetector(
            onTap: _pickImage,
            child: Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color: theme.colorScheme.primary.withOpacity(0.3),
                    width: 3),
                image: _profile['avatar'] != null &&
                        '${_profile['avatar']}'.isNotEmpty
                    ? DecorationImage(
                        image:
                            MemoryImage(base64Decode('${_profile['avatar']}')),
                        fit: BoxFit.cover)
                    : null,
              ),
              child: (_profile['avatar'] == null ||
                      '${_profile['avatar']}'.isEmpty)
                  ? Icon(Icons.camera_alt_outlined,
                      size: 40, color: theme.colorScheme.primary)
                  : null,
            ),
          ),
          const SizedBox(height: 16),
          Text('${_profile['full_name'] ?? 'User'}',
              style: theme.textTheme.headlineMedium),
          Text('${_profile['email'] ?? ''}', style: theme.textTheme.bodyMedium),
          const SizedBox(height: 24),

          // Stats row (fixed width — no Expanded inside scroll)
          Row(children: [
            _statBox(loc.get('age'), '${_profile['age'] ?? '-'}',
                Icons.cake_outlined, theme),
            const SizedBox(width: 10),
            _statBox(loc.get('height'), '${_profile['height'] ?? '-'} cm',
                Icons.height_outlined, theme),
            const SizedBox(width: 10),
            _statBox(loc.get('weight'), '${_profile['weight'] ?? '-'} kg',
                Icons.monitor_weight_outlined, theme),
          ]),
          const SizedBox(height: 12),
          if (_profile['blood_type'] != null &&
              '${_profile['blood_type']}'.isNotEmpty)
            Row(children: [
              _statBox(loc.get('blood_type'), '${_profile['blood_type']}',
                  Icons.bloodtype_outlined, theme)
            ]),
          const SizedBox(height: 24),

          // Allergies
          if (_profile['allergies'] != null &&
              '${_profile['allergies']}'.isNotEmpty)
            _info(loc.get('allergies'), '${_profile['allergies']}',
                Icons.warning_amber_outlined, Colors.red, theme),
          // Medical notes
          if (_profile['medical_notes'] != null &&
              '${_profile['medical_notes']}'.isNotEmpty)
            _info(loc.get('medical_notes'), '${_profile['medical_notes']}',
                Icons.note_alt_outlined, theme.colorScheme.primary, theme),
          const SizedBox(height: 20),

          // Action buttons
          _action(loc.get('edit_profile'), Icons.edit_outlined,
              () => _editProfile(), theme),
          _action(loc.get('weight_goal'), Icons.flag_outlined,
              () => Navigator.pushNamed(context, '/weight-goal'), theme),
          _action(loc.get('backup_data'), Icons.backup_outlined,
              () => Navigator.pushNamed(context, '/backup'), theme),
          const SizedBox(height: 24),

          // Sign out
          SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, '/login'),
                icon: const Icon(Icons.logout, size: 18),
                label: Text(loc.get('sign_out')),
                style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    padding: const EdgeInsets.all(14)),
              )),
        ]),
      ),
    );
  }

  // Stat box with fixed width (avoids Expanded inside scroll)
  Widget _statBox(String label, String value, IconData icon, ThemeData theme) {
    return Container(
      width: (MediaQuery.of(context).size.width - 70) / 3,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
          color: theme.colorScheme.primary.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16)),
      child: Column(children: [
        Icon(icon, color: theme.colorScheme.primary, size: 24),
        const SizedBox(height: 6),
        Text(value,
            style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary)),
        const SizedBox(height: 2),
        Text(label, style: theme.textTheme.labelMedium),
      ]),
    );
  }

  // Info box (allergies / medical notes)
  Widget _info(String title, String content, IconData icon, Color color,
      ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16)),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(width: 12),
        Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style: TextStyle(fontWeight: FontWeight.w600, color: color)),
          const SizedBox(height: 4),
          Text(content, style: theme.textTheme.bodyMedium),
        ])),
      ]),
    );
  }

  // Action list item
  Widget _action(
      String title, IconData icon, VoidCallback onTap, ThemeData theme) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(16)),
        child: Row(children: [
          Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: theme.colorScheme.primary, size: 22)),
          const SizedBox(width: 14),
          Expanded(
              child: Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.w500, fontSize: 15))),
          Icon(Icons.chevron_right,
              color: Colors.grey.withOpacity(0.3), size: 20),
        ]),
      ),
    );
  }

  // Edit profile dialog
  Future<void> _editProfile() async {
    final loc = AppLocalizations.of(context);
    final age = TextEditingController(text: '${_profile['age'] ?? ''}');
    final weight = TextEditingController(text: '${_profile['weight'] ?? ''}');
    final height = TextEditingController(text: '${_profile['height'] ?? ''}');
    final blood =
        TextEditingController(text: '${_profile['blood_type'] ?? ''}');
    final allergies =
        TextEditingController(text: '${_profile['allergies'] ?? ''}');
    final notes =
        TextEditingController(text: '${_profile['medical_notes'] ?? ''}');

    await showDialog(
        context: context,
        builder: (c) => AlertDialog(
              title: Text(loc.get('edit_profile')),
              content: SingleChildScrollView(
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                TextField(
                    controller: age,
                    decoration: InputDecoration(labelText: loc.get('age')),
                    keyboardType: TextInputType.number),
                const SizedBox(height: 10),
                TextField(
                    controller: weight,
                    decoration: InputDecoration(labelText: loc.get('weight')),
                    keyboardType: TextInputType.number),
                const SizedBox(height: 10),
                TextField(
                    controller: height,
                    decoration: InputDecoration(labelText: loc.get('height')),
                    keyboardType: TextInputType.number),
                const SizedBox(height: 16),
                TextField(
                    controller: blood,
                    decoration:
                        InputDecoration(labelText: loc.get('blood_type'))),
                const SizedBox(height: 10),
                TextField(
                    controller: allergies,
                    maxLines: 2,
                    decoration:
                        InputDecoration(labelText: loc.get('allergies'))),
                const SizedBox(height: 10),
                TextField(
                    controller: notes,
                    maxLines: 3,
                    decoration:
                        InputDecoration(labelText: loc.get('medical_notes'))),
              ])),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(c),
                    child: Text(loc.get('cancel'))),
                ElevatedButton(
                    onPressed: () async {
                      await _dio.put('/profile', data: {
                        'age': int.tryParse(age.text),
                        'weight': double.tryParse(weight.text),
                        'height': double.tryParse(height.text),
                        'blood_type': blood.text,
                        'allergies': allergies.text,
                        'medical_notes': notes.text
                      });
                      Navigator.pop(c);
                      _load();
                    },
                    child: Text(loc.get('save'))),
              ],
            ));
  }
}
