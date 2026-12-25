import 'package:material_ui/material_ui.dart';
import '../data/disasters_data.dart';
import '../data/procedures_data.dart';
import '../data/quiz_data.dart';
import '../models/disaster_guide.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/disaster_card.dart';
import '../widgets/readiness_card.dart';
import '../widgets/section_header.dart';
import 'alerts_screen.dart';
import 'disaster_detail_screen.dart';
import 'learning_center_screen.dart';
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
        ? bookmarkedList.take(2).toList()
        : kDisasterGuides.take(2).toList();

    final modules = [
      _DashboardModuleTile(
        icon: Icons.backpack_rounded,
        title: 'Emergency Bag',
        subtitle: '${state.packedKitCount}/${state.kitItems.length} packed',
        badgeColor: AppTheme.navyPrimary,
        onTap: () => onNavigateTab(2),
      ),
      _DashboardModuleTile(
        icon: Icons.public_rounded,
        title: 'Disaster Awareness',
        subtitle: '${kDisasterGuides.length} hazard guides',
        badgeColor: AppTheme.infoBlue,
        onTap: () => onNavigateTab(1),
      ),
      _DashboardModuleTile(
        icon: Icons.health_and_safety_rounded,
        title: 'Safety Guidelines',
        subtitle: '${kSafetyProcedures.length} action drills',
        badgeColor: AppTheme.safeGreen,
        onTap: () => onNavigateTab(3),
      ),
      _DashboardModuleTile(
        icon: Icons.contacts_rounded,
        title: 'Emergency Contacts',
        subtitle:
            '${state.systemContacts.length} helplines • ${state.personalContacts.length} saved',
        badgeColor: const Color(0xFF0F766E),
        onTap: () => onNavigateTab(4),
      ),
      _DashboardModuleTile(
        icon: Icons.notifications_active_rounded,
        title: 'Emergency Alerts',
        subtitle: '4 active advisories',
        badgeColor: AppTheme.emergencyRed,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AlertsScreen()),
          );
        },
      ),
      _DashboardModuleTile(
        icon: Icons.school_rounded,
        title: 'Learning Center',
        subtitle: 'Quiz: ${state.bestQuizScore}/${kQuizQuestions.length} best',
        badgeColor: AppTheme.warningAmber,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const LearningCenterScreen()),
          );
        },
      ),
    ];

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
        const SizedBox(height: 14),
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
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTheme.emergencyRed,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: const Icon(
                        Icons.sos_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 13),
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
        const SectionHeader(title: 'Safety Modules'),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 560 ? 3 : 2;
            return GridView.count(
              crossAxisCount: columns,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: columns == 3 ? 1.32 : 1.28,
              children: modules,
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
        const SizedBox(height: 6),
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
              'All guides, checklists, guidelines, and contacts work offline.',
              style: TextStyle(fontSize: 12.5),
            ),
          ),
        ),
      ],
    );
  }
}

class _DashboardModuleTile extends StatelessWidget {
  const _DashboardModuleTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.badgeColor,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color badgeColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF12233A) : AppTheme.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? const Color(0xFF24344B) : AppTheme.lightGreyBorder,
        ),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: AppTheme.navyDark.withValues(alpha: 0.045),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(
                          alpha: isDark ? 0.22 : 0.12,
                        ),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Icon(
                        icon,
                        color: isDark ? const Color(0xFFDBEAFE) : badgeColor,
                        size: 21,
                      ),
                    ),
                    Icon(
                      Icons.arrow_outward_rounded,
                      size: 16,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontSize: 11.5,
                      ),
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
