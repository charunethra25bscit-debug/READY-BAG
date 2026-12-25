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

    final bookmarkedList = kDisasterGuides
        .where((g) => state.isBookmarked(g.id))
        .toList();
    final featured = bookmarkedList.isNotEmpty
        ? bookmarkedList.take(3).toList()
        : kDisasterGuides.take(3).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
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
        // Immediate SOS banner
        Material(
          color: AppTheme.emergencyRed.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SosQuickScreen()),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: AppTheme.emergencyRed.withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.emergencyRed,
                      borderRadius: BorderRadius.circular(12),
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
                          'Instant emergency numbers, visual beacon & signal guide.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppTheme.emergencyRed,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const SectionHeader(title: 'Quick Actions'),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _QuickActionTile(
                icon: Icons.menu_book_rounded,
                label: 'Safety Guides',
                color: const Color(0xFF1D4ED8),
                onTap: () => onNavigateTab(1),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _QuickActionTile(
                icon: Icons.medical_services_rounded,
                label: 'Procedures',
                color: const Color(0xFFB45309),
                onTap: () => onNavigateTab(3),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _QuickActionTile(
                icon: Icons.quiz_rounded,
                label: 'Safety Quiz',
                color: const Color(0xFF7C3AED),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const QuizScreen()),
                  );
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _QuickActionTile(
                icon: Icons.call_rounded,
                label: 'Contacts',
                color: const Color(0xFF0F766E),
                onTap: () => onNavigateTab(4),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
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
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.warningAmber.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.lightbulb_rounded,
                    color: AppTheme.warningAmber,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Preparedness Tip',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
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
        const SizedBox(height: 14),
        Card(
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.offline_pin_rounded,
                color: theme.colorScheme.primary,
              ),
            ),
            title: const Text(
              '100% Offline Ready',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
            ),
            subtitle: const Text(
              'All guides, checklists, procedures, and contacts work without internet access.',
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
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
