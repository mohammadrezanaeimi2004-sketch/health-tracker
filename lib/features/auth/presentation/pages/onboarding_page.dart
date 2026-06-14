// ============================================
// Onboarding - Modern & Unique
// ============================================

import 'package:flutter/material.dart';
import 'package:health_tracker/core/localization/app_localizations.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});
  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _current = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);

    final pages = [
      _PageData(
          icon: Icons.health_and_safety_outlined,
          title: loc.get('welcome'),
          subtitle: loc.get('welcome_sub'),
          color: const Color(0xFF5B9BD5)),
      _PageData(
          icon: Icons.notifications_outlined,
          title: loc.get('never_miss'),
          subtitle: loc.get('never_miss_sub'),
          color: const Color(0xFF009688)),
      _PageData(
          icon: Icons.show_chart,
          title: loc.get('track_progress'),
          subtitle: loc.get('track_progress_sub'),
          color: const Color(0xFFE67E22)),
    ];

    void _next() {
      if (_current == 2) {
        Navigator.pushReplacementNamed(context, '/login');
      } else {
        _controller.nextPage(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut);
      }
    }

    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Align(
            alignment: Alignment.topRight,
            child: TextButton(
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, '/login'),
              child: Text(loc.get('skip'),
                  style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600)),
            ),
          ),
          Expanded(
            child: PageView.builder(
              controller: _controller,
              onPageChanged: (i) => setState(() => _current = i),
              itemCount: 3,
              itemBuilder: (c, i) => _buildPage(pages[i], theme),
            ),
          ),
          // Dots
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              _dot(0),
              const SizedBox(width: 10),
              _dot(1),
              const SizedBox(width: 10),
              _dot(2),
            ]),
          ),
          // Button
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _next,
                child: Text(
                    _current == 2 ? loc.get('get_started') : loc.get('next')),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _buildPage(_PageData data, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            color: data.color.withOpacity(0.08),
            shape: BoxShape.circle,
            border: Border.all(color: data.color.withOpacity(0.15), width: 2),
          ),
          child: Icon(data.icon, size: 64, color: data.color),
        ),
        const SizedBox(height: 48),
        Text(data.title,
            style: theme.textTheme.headlineMedium?.copyWith(fontSize: 24),
            textAlign: TextAlign.center),
        const SizedBox(height: 14),
        Text(data.subtitle,
            style: theme.textTheme.bodyLarge
                ?.copyWith(color: theme.textTheme.bodyMedium?.color),
            textAlign: TextAlign.center),
      ]),
    );
  }

  Widget _dot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: _current == index ? 28 : 10,
      height: 10,
      decoration: BoxDecoration(
        color: _current == index
            ? const Color(0xFF5B9BD5)
            : Colors.grey.withOpacity(0.25),
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}

class _PageData {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  const _PageData(
      {required this.icon,
      required this.title,
      required this.subtitle,
      required this.color});
}
