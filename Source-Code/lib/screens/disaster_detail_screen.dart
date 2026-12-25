import 'package:material_ui/material_ui.dart';
import '../models/disaster_guide.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/disaster_illustration.dart';

class DisasterDetailScreen extends StatelessWidget {
  const DisasterDetailScreen({super.key, required this.guide});

  final DisasterGuide guide;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final theme = Theme.of(context);
    final isBookmarked = state.isBookmarked(guide.id);
    final completed = state.completedStepsForGuide(guide);

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(guide.title),
          actions: [
            IconButton(
              tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark guide',
              icon: Icon(
                isBookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_outline_rounded,
              ),
              onPressed: () => state.toggleBookmark(guide.id),
            ),
          ],
          bottom: TabBar(
            isScrollable: false,
            labelColor: guide.accentColor,
            indicatorColor: guide.accentColor,
            tabs: const [
              Tab(text: 'Overview'),
              Tab(text: 'Before'),
              Tab(text: 'During'),
              Tab(text: 'After'),
            ],
          ),
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: guide.accentColor.withValues(alpha: 0.1),
              child: Row(
                children: [
                  Icon(guide.icon, color: guide.accentColor, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${guide.category.label}  •  Risk Level: ${guide.riskLevel}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: guide.accentColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$completed of ${guide.totalSteps} procedure steps checked',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _OverviewTab(guide: guide),
                  _ChecklistPhaseTab(
                    guideId: guide.id,
                    phaseKey: 'before',
                    heading: 'Before It Happens — Prepare',
                    accentColor: guide.accentColor,
                    steps: guide.beforeSteps,
                  ),
                  _ChecklistPhaseTab(
                    guideId: guide.id,
                    phaseKey: 'during',
                    heading: 'During the Event — Stay Safe',
                    accentColor: guide.accentColor,
                    steps: guide.duringSteps,
                  ),
                  _ChecklistPhaseTab(
                    guideId: guide.id,
                    phaseKey: 'after',
                    heading: 'After It Passes — Recover Safely',
                    accentColor: guide.accentColor,
                    steps: guide.afterSteps,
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

class _OverviewTab extends StatelessWidget {
  const _OverviewTab({required this.guide});

  final DisasterGuide guide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        DisasterIllustration(guide: guide),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Understand This Hazard',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  guide.overview,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      color: AppTheme.warningAmber,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Early Warning Signs',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                for (final sign in guide.warningSigns)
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
                            color: AppTheme.warningAmber,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            sign,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            color: AppTheme.safeGreen,
                            size: 18,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'Do',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppTheme.safeGreen,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      for (final item in guide.dos)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            '• $item',
                            style: theme.textTheme.bodySmall?.copyWith(
                              height: 1.35,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.cancel_rounded,
                            color: AppTheme.emergencyRed,
                            size: 18,
                          ),
                          SizedBox(width: 6),
                          Text(
                            "Don't",
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppTheme.emergencyRed,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      for (final item in guide.donts)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            '• $item',
                            style: theme.textTheme.bodySmall?.copyWith(
                              height: 1.35,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ChecklistPhaseTab extends StatelessWidget {
  const _ChecklistPhaseTab({
    required this.guideId,
    required this.phaseKey,
    required this.heading,
    required this.accentColor,
    required this.steps,
  });

  final String guideId;
  final String phaseKey;
  final String heading;
  final Color accentColor;
  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          heading,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Tap each step as you review or practice it. Progress is saved offline.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        for (var i = 0; i < steps.length; i++) ...[
          Builder(
            builder: (context) {
              final key = '$guideId:$phaseKey:$i';
              final done = state.isGuideStepDone(key);
              return Card(
                clipBehavior: Clip.antiAlias,
                child: CheckboxListTile(
                  value: done,
                  activeColor: accentColor,
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (_) => state.toggleGuideStep(key),
                  title: Text(
                    steps[i],
                    style: theme.textTheme.bodyMedium?.copyWith(
                      decoration: done ? TextDecoration.lineThrough : null,
                      color: done
                          ? theme.colorScheme.onSurfaceVariant
                          : theme.colorScheme.onSurface,
                      height: 1.35,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}
