import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'sos_quick_screen.dart';

class FireSafetyScreen extends StatelessWidget {
  const FireSafetyScreen({super.key});

  Future<void> _copyNumber(BuildContext context, String label, String phone) async {
    await Clipboard.setData(ClipboardData(text: phone));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied $label: $phone')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final theme = Theme.of(context);

    final fireContacts = state.systemContacts
        .where((c) => c.phone == '101' || c.phone == '112' || c.phone == '108')
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fire Safety Guidelines'),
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
              // Emergency Fire Service Banner
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF991B1B), AppTheme.emergencyRed],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.local_fire_department_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Emergency Fire Services',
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
                      'Evacuate first, then call from a safe location outside. Tap a helpline below to copy.',
                      style: TextStyle(
                        color: Color(0xFFFEE2E2),
                        fontSize: 12.5,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final c in fireContacts)
                          ActionChip(
                            backgroundColor: Colors.white,
                            side: BorderSide.none,
                            avatar: const Icon(
                              Icons.call_rounded,
                              size: 16,
                              color: AppTheme.emergencyRed,
                            ),
                            label: Text(
                              '${c.name} (${c.phone})',
                              style: const TextStyle(
                                color: AppTheme.navyDark,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            onPressed: () => _copyNumber(context, c.name, c.phone),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const _GuidelineSectionCard(
                title: 'Fire Prevention',
                icon: Icons.verified_user_rounded,
                color: AppTheme.safeGreen,
                items: [
                  'Never leave cooking stoves, candles, or space heaters unattended.',
                  'Avoid overloading electrical outlets or running frayed power cords under rugs.',
                  'Store flammable liquids, aerosols, and matches away from heat sources and children.',
                  'Clean kitchen exhaust hoods, lint traps, and dry debris around your home regularly.',
                  'Keep an ABC-rated fire extinguisher accessible and learn the PASS method (Pull, Aim, Squeeze, Sweep).',
                ],
              ),
              const SizedBox(height: 12),
              const _GuidelineSectionCard(
                title: 'Fire Alarm Guidelines',
                icon: Icons.notifications_active_rounded,
                color: AppTheme.warningAmber,
                items: [
                  'Install smoke alarms inside every bedroom, outside sleeping areas, and on every floor.',
                  'Test smoke and carbon monoxide alarms once a month and replace batteries annually.',
                  'Never disable or remove batteries from an alarm due to cooking steam — use the hush button.',
                  'When an alarm sounds, treat it as a real fire: evacuate immediately without pausing to pack.',
                ],
              ),
              const SizedBox(height: 12),
              const _GuidelineSectionCard(
                title: 'Evacuation Procedures',
                icon: Icons.directions_run_rounded,
                color: AppTheme.navyPrimary,
                items: [
                  'Know two ways out of every room and keep hallways and exits completely clear.',
                  'Feel closed doors with the back of your hand before opening; if hot, use your second exit.',
                  'Always use stairs — never use elevators during a fire emergency.',
                  'Close doors behind you as you leave to slow the spread of fire and smoke.',
                  'Meet at your designated outside safe spot and never re-enter a burning building.',
                ],
              ),
              const SizedBox(height: 12),
              const _GuidelineSectionCard(
                title: 'Smoke Safety',
                icon: Icons.air_rounded,
                color: AppTheme.infoBlue,
                items: [
                  'Smoke and toxic gases rise; stay low and crawl on hands and knees below the smoke layer.',
                  'Cover your nose and mouth with a cloth or N95 mask if available while escaping.',
                  'If trapped in a room, close the door, seal cracks with wet towels, and signal from a window.',
                  'If clothing catches fire: Stop, Drop to the ground, and Roll to smother flames.',
                ],
              ),
              const SizedBox(height: 14),
              Card(
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.navyTint,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.info_outline_rounded,
                      color: AppTheme.navyPrimary,
                    ),
                  ),
                  title: Text(
                    'Reporting a Fire Clearly',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  subtitle: const Text(
                    'Give your exact street address, nearest landmark, floor/unit number, and whether anyone is trapped inside.',
                    style: TextStyle(fontSize: 12.5, height: 1.4),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GuidelineSectionCard extends StatelessWidget {
  const _GuidelineSectionCard({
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
