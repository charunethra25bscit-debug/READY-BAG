import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'sos_quick_screen.dart';

class EarthquakeSafetyScreen extends StatelessWidget {
  const EarthquakeSafetyScreen({super.key});

  Future<void> _copyNumber(
    BuildContext context,
    String label,
    String phone,
  ) async {
    await Clipboard.setData(ClipboardData(text: phone));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied $label: $phone')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final quakeContacts = state.systemContacts
        .where((c) => c.phone == '1078' || c.phone == '112' || c.phone == '108')
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Earthquake Safety'),
        actions: [
          IconButton(
            tooltip: 'Quick SOS',
            icon: const Icon(Icons.sos_rounded, color: AppTheme.emergencyRed),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SosQuickScreen()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
            children: [
              // Drop, Cover, Hold On Hero Banner
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF78350F), Color(0xFFB45309)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.public_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Drop, Cover & Hold On',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Stay indoors until shaking stops. Tap a helpline below to copy.',
                      style: TextStyle(
                        color: Color(0xFFFEF3C7),
                        fontSize: 12.5,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final c in quakeContacts)
                          ActionChip(
                            backgroundColor: Colors.white,
                            side: BorderSide.none,
                            avatar: const Icon(
                              Icons.call_rounded,
                              size: 16,
                              color: Color(0xFFB45309),
                            ),
                            label: Text(
                              '${c.name} (${c.phone})',
                              style: const TextStyle(
                                color: AppTheme.navyDark,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            onPressed: () =>
                                _copyNumber(context, c.name, c.phone),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const _QuakeSectionCard(
                title: 'Before an Earthquake (Preparedness)',
                icon: Icons.build_circle_rounded,
                color: AppTheme.navyPrimary,
                items: [
                  'Anchor heavy bookshelves, mirrors, TVs, and water heaters securely to wall studs.',
                  'Identify safe spots in every room: under sturdy desks/tables or against interior walls away from glass.',
                  'Keep a flashlight, sturdy shoes, and a whistle beside every bed.',
                  'Learn how to shut off your home\'s main gas, electricity, and water valves.',
                  'Practice Drop, Cover, and Hold On drills with your family twice a year.',
                ],
              ),
              const SizedBox(height: 12),
              const _QuakeSectionCard(
                title: 'During Shaking: Drop, Cover & Hold On',
                icon: Icons.accessibility_new_rounded,
                color: AppTheme.warningAmber,
                items: [
                  'DROP down to your hands and knees immediately before shaking knocks you over.',
                  'COVER your head and neck under a sturdy table or desk; stay away from windows and glass.',
                  'HOLD ON to your shelter tightly until all shaking completely stops.',
                  'If outdoors, move to a clear open area away from buildings, trees, streetlights, and power lines.',
                  'If driving, pull over safely away from bridges, overpasses, and utility poles, and stay inside.',
                ],
              ),
              const SizedBox(height: 12),
              const _QuakeSectionCard(
                title: 'Precautions After an Earthquake',
                icon: Icons.health_and_safety_rounded,
                color: AppTheme.safeGreen,
                items: [
                  'Expect aftershocks and be ready to Drop, Cover, and Hold On again.',
                  'Check yourself and others for injuries before moving debris; do not move seriously injured people unless in immediate danger.',
                  'Smell for gas leaks or listen for hissing; if suspected, leave immediately, shut off the main valve, and do not light matches.',
                  'Never use elevators — use stairs and watch for cracked walls, broken glass, and downed power lines.',
                  'Send SMS text messages instead of voice calls to keep emergency phone networks clear.',
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuakeSectionCard extends StatelessWidget {
  const _QuakeSectionCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.items,
  });

  final String title;
  final IconData icon;
  final Color color;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 21),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (final item in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 6),
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item,
                        style: theme.textTheme.bodySmall?.copyWith(
                          height: 1.42,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
