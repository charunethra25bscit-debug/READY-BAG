import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'sos_quick_screen.dart';

enum _AlertFilter { all, official, reminders, critical, warning }

enum _AlertKind { official, reminder }

class _DisasterAlert {
  const _DisasterAlert({
    required this.title,
    required this.region,
    required this.kind,
    required this.severityLevel,
    required this.warningDate,
    required this.source,
    required this.summary,
    required this.action,
    required this.icon,
  });

  final String title;
  final String region;
  final _AlertKind kind;
  final String severityLevel; // 'CRITICAL', 'WARNING', 'REMINDER'
  final String warningDate;
  final String source;
  final String summary;
  final String action;
  final IconData icon;

  Color get color => switch (severityLevel) {
    'CRITICAL' => AppTheme.emergencyRed,
    'WARNING' => AppTheme.warningAmber,
    _ => AppTheme.navyPrimary,
  };
}

const List<_DisasterAlert> _alertsAndReminders = [
  _DisasterAlert(
    title: 'Heavy Rainfall & Flash Flood Watch',
    region: 'Coastal & Low-Lying Zones',
    kind: _AlertKind.official,
    severityLevel: 'CRITICAL',
    warningDate: '25 Dec 2026 • 21:30 IST',
    source: 'IMD (India Meteorological Department)',
    summary:
        'Intense rainfall expected over the next 12 hours. Low-lying roads and underpasses may flood rapidly.',
    action: 'Avoid driving through water and keep your Ready Bag accessible.',
    icon: Icons.flood_rounded,
  ),
  _DisasterAlert(
    title: 'Cyclone & Coastal Wind Advisory',
    region: 'Eastern Coastal Belt',
    kind: _AlertKind.official,
    severityLevel: 'WARNING',
    warningDate: '25 Dec 2026 • 18:00 IST',
    source: 'NDMA & INCOIS',
    summary:
        'Gusty winds up to 65 km/h and rough sea conditions expected along coastal districts.',
    action: 'Secure loose outdoor items, charge power banks, and monitor 1078.',
    icon: Icons.cyclone_rounded,
  ),
  _DisasterAlert(
    title: 'Heatwave Advisory (40°C+)',
    region: 'Inland & Urban Districts',
    kind: _AlertKind.official,
    severityLevel: 'WARNING',
    warningDate: '25 Dec 2026 • 14:15 IST',
    source: 'IMD Heat Action Bulletin',
    summary:
        'High daytime temperatures and humidity expected between 11:00 AM and 4:00 PM.',
    action: 'Hydrate regularly, carry ORS packets, and limit outdoor exposure.',
    icon: Icons.wb_sunny_rounded,
  ),
  _DisasterAlert(
    title: 'Monthly Ready Bag Inspection',
    region: 'Household Reminder',
    kind: _AlertKind.reminder,
    severityLevel: 'REMINDER',
    warningDate: '25 Dec 2026 • Scheduled',
    source: 'Disaster Safety Guide',
    summary:
        'Check bottled water expiry, flashlight batteries, prescription medicines, and printed emergency contact cards.',
    action: 'Open the Ready Bag checklist to verify your essential items.',
    icon: Icons.backpack_rounded,
  ),
  _DisasterAlert(
    title: 'Smoke Alarm & Family Drill Reminder',
    region: 'Household Reminder',
    kind: _AlertKind.reminder,
    severityLevel: 'REMINDER',
    warningDate: '01 Jan 2027 • Upcoming',
    source: 'Disaster Safety Guide',
    summary:
        'Test smoke alarms monthly and review your two home exit routes and outside meeting spot.',
    action: 'Practice Drop, Cover & Hold On and review your Family Plan.',
    icon: Icons.notifications_active_rounded,
  ),
];

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  _AlertFilter _filter = _AlertFilter.all;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _alertsAndReminders.where((a) {
      return switch (_filter) {
        _AlertFilter.all => true,
        _AlertFilter.official => a.kind == _AlertKind.official,
        _AlertFilter.reminders => a.kind == _AlertKind.reminder,
        _AlertFilter.critical => a.severityLevel == 'CRITICAL',
        _AlertFilter.warning => a.severityLevel == 'WARNING',
      };
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alerts & Reminders'),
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
                            Icons.verified_rounded,
                            color: AppTheme.navyPrimary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Official disaster alerts and preparedness reminders with warning dates and verified sources.',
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
                      (_AlertFilter.all, 'All'),
                      (_AlertFilter.official, 'Official Alerts'),
                      (_AlertFilter.reminders, 'Reminders'),
                      (_AlertFilter.critical, 'Critical'),
                      (_AlertFilter.warning, 'Warning'),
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
                                        alert.region,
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
                                    alert.severityLevel,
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
                            // Warning Date & Information Source metadata
                            Wrap(
                              spacing: 12,
                              runSpacing: 6,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.calendar_today_rounded,
                                      size: 13.5,
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      alert.warningDate,
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.source_rounded,
                                      size: 14,
                                      color: theme.colorScheme.primary,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      alert.source,
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: theme.colorScheme.primary,
                                          ),
                                    ),
                                  ],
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
