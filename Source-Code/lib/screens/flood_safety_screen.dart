import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'sos_quick_screen.dart';

class FloodSafetyScreen extends StatelessWidget {
  const FloodSafetyScreen({super.key});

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
    final floodContacts = state.systemContacts
        .where((c) => c.phone == '1078' || c.phone == '112' || c.phone == '108')
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flood Safety Guidelines'),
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
              // Flood Emergency Banner
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1E3A8A), AppTheme.infoBlue],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.flood_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Turn Around, Don\'t Drown',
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
                      'Never walk, swim, or drive through floodwater. Tap a helpline below to copy.',
                      style: TextStyle(
                        color: Color(0xFFDBEAFE),
                        fontSize: 12.5,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final c in floodContacts)
                          ActionChip(
                            backgroundColor: Colors.white,
                            side: BorderSide.none,
                            avatar: const Icon(
                              Icons.call_rounded,
                              size: 16,
                              color: AppTheme.infoBlue,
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
              const _FloodSectionCard(
                title: 'Flood Preparedness',
                icon: Icons.inventory_2_rounded,
                color: AppTheme.navyPrimary,
                items: [
                  'Store drinking water, dry food, flashlights, and medications in your Ready Bag.',
                  'Keep IDs, property papers, and cash inside sealed waterproof pouches on upper shelves.',
                  'Clear gutters, storm drains, and yard channels before monsoon or heavy rain seasons.',
                  'Identify two evacuation routes leading to higher ground and charge power banks early.',
                ],
              ),
              const SizedBox(height: 12),
              const _FloodSectionCard(
                title: 'Following Official Warnings',
                icon: Icons.campaign_rounded,
                color: AppTheme.warningAmber,
                items: [
                  'Flood Watch: Conditions are favorable for flooding — prepare your bag and monitor alerts.',
                  'Flood Warning: Flooding is imminent or occurring — move valuables up and get ready to leave.',
                  'Flash Flood Emergency: Life-threatening water is rising fast — evacuate to higher ground immediately.',
                  'Rely on official weather/NDMA broadcasts and battery radio; avoid unverified rumors.',
                ],
              ),
              const SizedBox(height: 12),
              const _FloodSectionCard(
                title: 'How to Avoid Floodwater',
                icon: Icons.do_not_step_rounded,
                color: AppTheme.emergencyRed,
                items: [
                  'Just 15 cm (6 inches) of fast-moving water can knock an adult off their feet.',
                  'Just 30 cm (12 inches) of moving water can float and sweep away most cars and SUVs.',
                  'Never drive around road barricades or through flooded underpasses and bridges.',
                  'Stay away from standing floodwater — it may hide open manholes, sharp debris, sewage, or live downed power lines.',
                ],
              ),
              const SizedBox(height: 12),
              const _FloodSectionCard(
                title: 'Evacuation & Safe Return',
                icon: Icons.directions_run_rounded,
                color: AppTheme.safeGreen,
                items: [
                  'Evacuate early when instructed; do not wait until roads are cut off by rising water.',
                  'Shut off main electricity and gas only if you can do so while standing completely dry.',
                  'If trapped inside a rising flood, move to the highest level or roof and signal rescuers — avoid closed attics.',
                  'Return home only after authorities declare the area safe; boil or purify tap water until tested.',
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FloodSectionCard extends StatelessWidget {
  const _FloodSectionCard({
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
