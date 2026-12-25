import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'sos_quick_screen.dart';

enum _AlertSeverity { all, critical, warning, advisory }

class _DisasterAlert {
  const _DisasterAlert({
    required this.title,
    required this.region,
    required this.severity,
    required this.timeAgo,
    required this.summary,
    required this.action,
    required this.icon,
  });

  final String title;
  final String region;
  final _AlertSeverity severity;
  final String timeAgo;
  final String summary;
  final String action;
  final IconData icon;

  Color get color => switch (severity) {
    _AlertSeverity.critical => AppTheme.emergencyRed,
    _AlertSeverity.warning => AppTheme.warningAmber,
    _AlertSeverity.advisory => AppTheme.infoBlue,
    _AlertSeverity.all => AppTheme.navyPrimary,
  };

  String get badgeLabel => switch (severity) {
    _AlertSeverity.critical => 'CRITICAL',
    _AlertSeverity.warning => 'WARNING',
    _AlertSeverity.advisory => 'ADVISORY',
    _AlertSeverity.all => 'INFO',
  };
}

const List<_DisasterAlert> _sampleAlerts = [
  _DisasterAlert(
    title: 'Heavy Rainfall & Flash Flood Watch',
    region: 'Coastal & Low-Lying Zones',
    severity: _AlertSeverity.critical,
    timeAgo: '15 min ago',
    summary:
        'Intense rainfall expected over the next 12 hours. Low-lying roads and underpasses may flood rapidly.',
    action: 'Avoid driving through water and keep your Ready Bag accessible.',
    icon: Icons.flood_rounded,
  ),
  _DisasterAlert(
    title: 'Heatwave Advisory (40°C+)',
    region: 'Inland & Urban Districts',
    severity: _AlertSeverity.warning,
    timeAgo: '1 hr ago',
    summary:
        'High daytime temperatures and humidity expected between 11:00 AM and 4:00 PM.',
    action: 'Hydrate regularly, carry ORS packets, and limit outdoor exposure.',
    icon: Icons.wb_sunny_rounded,
  ),
  _DisasterAlert(
    title: 'Strong Wind & Thunderstorm Alert',
    region: 'Regional Plains',
    severity: _AlertSeverity.warning,
    timeAgo: '2 hrs ago',
    summary:
        'Gusty winds up to 60 km/h with isolated lightning activity forecast this evening.',
    action: 'Secure loose outdoor items and shelter indoors during thunder.',
    icon: Icons.thunderstorm_rounded,
  ),
  _DisasterAlert(
    title: 'Preparedness Drill Reminder',
    region: 'All Households',
    severity: _AlertSeverity.advisory,
    timeAgo: 'Today',
    summary:
        'Monthly check: inspect bottled water expiry, flashlight batteries, and emergency contact cards.',
    action: 'Open the Ready Bag checklist to verify your essential items.',
    icon: Icons.notifications_active_rounded,
  ),
];

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  _AlertSeverity _filter = _AlertSeverity.all;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _filter == _AlertSeverity.all
        ? _sampleAlerts
        : _sampleAlerts.where((a) => a.severity == _filter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Alerts'),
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
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: AppTheme.navyTint,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.offline_bolt_rounded,
                            color: AppTheme.navyPrimary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Offline advisory demo feed. In a live deployment, alerts sync with NDMA/local authorities.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 46,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    for (final entry in const [
                      (_AlertSeverity.all, 'All'),
                      (_AlertSeverity.critical, 'Critical'),
                      (_AlertSeverity.warning, 'Warning'),
                      (_AlertSeverity.advisory, 'Advisory'),
                    ])
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(entry.$2),
                          selected: _filter == entry.$1,
                          onSelected: (_) =>
                              setState(() => _filter = entry.$1),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final alert = filtered[index];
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
                                    color: alert.color.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    alert.icon,
                                    color: alert.color,
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        alert.title,
                                        style: theme.textTheme.titleSmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.w800,
                                            ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${alert.region}  •  ${alert.timeAgo}',
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                              color: theme
                                                  .colorScheme
                                                  .onSurfaceVariant,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: alert.color.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                  child: Text(
                                    alert.badgeLabel,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      color: alert.color,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              alert.summary,
                              style: theme.textTheme.bodySmall?.copyWith(
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: alert.color.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.shield_outlined,
                                    size: 16,
                                    color: alert.color,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Recommended: ${alert.action}',
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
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
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
