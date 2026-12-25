import 'package:material_ui/material_ui.dart';
import '../data/disasters_data.dart';
import '../models/disaster_guide.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/disaster_card.dart';
import '../widgets/readiness_card.dart';
import '../widgets/section_header.dart';
import 'disaster_detail_screen.dart';
import 'quiz_screen.dart';
import 'sos_quick_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onNavigateTab});

  final ValueChanged<int> onNavigateTab;

  void _openGuide(BuildContext context, DisasterGuide guide) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DisasterDetailScreen(guide: guide)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bookmarkedList = kDisasterGuides
        .where((g) => state.isBookmarked(g.id))
        .toList();
    final featured = bookmarkedList.isNotEmpty
        ? bookmarkedList.take(3).toList()
        : kDisasterGuides.take(3).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        ReadinessCard(
          score: state.readinessScore,
          packedCount: state.packedKitCount,
          totalKitCount: state.kitItems.length,
          planFilledCount: state.familyPlan.filledCount,
          contactsCount: state.personalContacts.length,
          onOpenKit: () => onNavigateTab(2),
        ),
        const SizedBox(height: 16),
        // High-contrast SOS alert card
        Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2B1418) : AppTheme.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppTheme.emergencyRed.withValues(alpha: 0.35),
            ),
            boxShadow: [
              if (!isDark)
                BoxShadow(
                  color: AppTheme.emergencyRed.withValues(alpha: 0.06),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SosQuickScreen()),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: AppTheme.emergencyRed,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.sos_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Active Emergency? Quick SOS',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppTheme.emergencyRed,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Instant helplines, visual beacon & distress signals.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppTheme.emergencyRed.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_forward_rounded,
                        size: 16,
                        color: AppTheme.emergencyRed,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),
        const SectionHeader(title: 'Quick Actions'),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 520 ? 4 : 2;
            final tiles = [
              _QuickActionTile(
                icon: Icons.menu_book_rounded,
                label: 'Safety Guides',
                subtitle: '8 hazard manuals',
                onTap: () => onNavigateTab(1),
              ),
              _QuickActionTile(
                icon: Icons.medical_services_rounded,
                label: 'Procedures',
                subtitle: 'First aid & drills',
                onTap: () => onNavigateTab(3),
              ),
              _QuickActionTile(
                icon: Icons.quiz_rounded,
                label: 'Safety Quiz',
                subtitle: 'Test knowledge',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const QuizScreen()),
                  );
                },
              ),
              _QuickActionTile(
                icon: Icons.call_rounded,
                label: 'Contacts',
                subtitle: 'Plan & helplines',
                onTap: () => onNavigateTab(4),
              ),
            ];
            return GridView.count(
              crossAxisCount: columns,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: columns == 4 ? 1.05 : 1.72,
              children: tiles,
            );
          },
        ),
        const SizedBox(height: 24),
        SectionHeader(
          title: bookmarkedList.isNotEmpty
              ? 'Bookmarked Guides'
              : 'Essential Guides',
          actionLabel: 'View all',
          onAction: () => onNavigateTab(1),
        ),
        const SizedBox(height: 10),
        for (final guide in featured) ...[
          DisasterCard(
            guide: guide,
            completedSteps: state.completedStepsForGuide(guide),
            isBookmarked: state.isBookmarked(guide.id),
            onTap: () => _openGuide(context, guide),
            onToggleBookmark: () => state.toggleBookmark(guide.id),
          ),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 10),
        // Preparedness Tip Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.navyTint,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.lightbulb_rounded,
                    color: AppTheme.navyPrimary,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Daily Preparedness Tip',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Keep at least 3 days of drinking water (3L per person daily), a flashlight, N95 masks, and waterproof copies of IDs in an easy-to-grab Ready Bag near an exit.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          height: 1.45,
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
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 4,
            ),
            leading: Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: AppTheme.safeGreen.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.offline_pin_rounded,
                color: AppTheme.safeGreen,
                size: 22,
              ),
            ),
            title: const Text(
              '100% Offline Ready',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
            ),
            subtitle: const Text(
              'Guides, checklists, procedures, and contacts work without internet.',
              style: TextStyle(fontSize: 12.5),
            ),
          ),
        ),
      ],
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF12233A) : AppTheme.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark ? const Color(0xFF24344B) : AppTheme.lightGreyBorder,
        ),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: AppTheme.navyDark.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF1E3A5F)
                        : AppTheme.navyTint,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(
                    icon,
                    color: isDark
                        ? const Color(0xFF93C5FD)
                        : AppTheme.navyPrimary,
                    size: 22,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontSize: 10.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
