import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'sos_quick_screen.dart';

class BeforeDuringAfterScreen extends StatelessWidget {
  const BeforeDuringAfterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Before, During & After'),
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
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Before'),
              Tab(text: 'During'),
              Tab(text: 'After'),
            ],
          ),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: const TabBarView(
              children: [
                _PhaseList(
                  heading: 'Before an Emergency — Prepare',
                  subtitle:
                      'Simple steps you can take today so your household is ready.',
                  color: AppTheme.navyPrimary,
                  icon: Icons.inventory_2_rounded,
                  steps: [
                    (
                      'Pack a Ready Bag',
                      'Keep 3 days of drinking water, dry food, first aid, flashlight, batteries, and medicines ready.',
                    ),
                    (
                      'Save Important Documents',
                      'Store ID copies, insurance papers, and emergency cash in a waterproof pouch.',
                    ),
                    (
                      'Agree on Meeting Spots',
                      'Pick one spot right outside your home and one neighborhood spot in case you get separated.',
                    ),
                    (
                      'Know Your Exits & Utilities',
                      'Learn two ways out of every room and how to shut off gas, water, and electricity.',
                    ),
                    (
                      'Save Emergency Numbers',
                      'Keep 112, 1078, 101, 108, and a family out-of-town contact saved offline and printed.',
                    ),
                  ],
                ),
                _PhaseList(
                  heading: 'During an Emergency — Stay Safe',
                  subtitle:
                      'Stay calm, protect yourself first, and follow official instructions.',
                  color: AppTheme.emergencyRed,
                  icon: Icons.shield_rounded,
                  steps: [
                    (
                      'Stay Calm & Assess',
                      'Take a breath, look around for immediate dangers (fire, glass, rising water, downed wires), and act.',
                    ),
                    (
                      'Follow Hazard Rules',
                      'Earthquake: Drop, Cover & Hold On. Fire: Stay low and exit fast. Flood: Move to higher ground.',
                    ),
                    (
                      'Grab Your Ready Bag',
                      'If ordered to evacuate and it is safe to do so, take your Ready Bag, phone, and sturdy shoes.',
                    ),
                    (
                      'Avoid Dangerous Shortcuts',
                      'Never use elevators during fires or earthquakes, and never walk or drive through floodwater.',
                    ),
                    (
                      'Listen to Official Alerts',
                      'Follow directions from local emergency responders, sirens, and weather/NDMA broadcasts.',
                    ),
                  ],
                ),
                _PhaseList(
                  heading: 'After an Emergency — Recover',
                  subtitle:
                      'Check for injuries, avoid hidden hazards, and reconnect safely.',
                  color: AppTheme.safeGreen,
                  icon: Icons.health_and_safety_rounded,
                  steps: [
                    (
                      'Check for Injuries First',
                      'Give basic first aid to yourself and others; call 112/108 for serious injuries.',
                    ),
                    (
                      'Watch for Secondary Hazards',
                      'Be alert for aftershocks, gas leaks, structural cracks, contaminated water, and loose power lines.',
                    ),
                    (
                      'Text Instead of Calling',
                      'Send short SMS messages to family so phone networks stay open for emergency responders.',
                    ),
                    (
                      'Wait for Official Clearance',
                      'Do not re-enter damaged buildings or flooded zones until authorities declare them safe.',
                    ),
                    (
                      'Restock & Review',
                      'Replace used water, batteries, and first aid supplies, and update your family plan.',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PhaseList extends StatelessWidget {
  const _PhaseList({
    required this.heading,
    required this.subtitle,
    required this.color,
    required this.icon,
    required this.steps,
  });

  final String heading;
  final String subtitle;
  final Color color;
  final IconData icon;
  final List<(String, String)> steps;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: color.withValues(alpha: 0.28)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      heading,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: color,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < steps.length; i++) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: color,
                    foregroundColor: Colors.white,
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          steps[i].$1,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          steps[i].$2,
                          style: theme.textTheme.bodySmall?.copyWith(
                            height: 1.42,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
