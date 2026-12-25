import 'package:material_ui/material_ui.dart';
import '../data/disasters_data.dart';
import '../data/quiz_data.dart';
import '../models/disaster_guide.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/disaster_illustration.dart';
import 'disaster_detail_screen.dart';
import 'quiz_screen.dart';

class LearningCenterScreen extends StatelessWidget {
  const LearningCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Learning Center'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Articles'),
              Tab(text: 'Tips & Quiz'),
              Tab(text: 'FAQs'),
            ],
          ),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: const TabBarView(
              children: [
                _ArticlesTab(),
                _TipsAndQuizTab(),
                _FaqsTab(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ArticlesTab extends StatelessWidget {
  const _ArticlesTab();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final articles = <(DisasterGuide, String, String)>[
      (
        kDisasterGuides[0],
        '4 min read',
        'Why most earthquake injuries happen from falling objects—and how securing furniture and practicing Drop, Cover & Hold On saves lives.',
      ),
      (
        kDisasterGuides[1],
        '3 min read',
        'Understanding flash floods, why 30 cm of moving water can sweep away a car, and how to read official Watch vs. Warning alerts.',
      ),
      (
        kDisasterGuides[2],
        '4 min read',
        'Creating defensible space around your home, why N95 masks beat cloth during smoke events, and early evacuation planning.',
      ),
      (
        kDisasterGuides[3],
        '3 min read',
        'Preparing 72-hour water and power reserves before cyclone landfall, and why you must stay indoors during the calm eye.',
      ),
    ];

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      itemCount: articles.length,
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final (guide, readTime, summary) = articles[index];
        return Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => DisasterDetailScreen(guide: guide),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                  child: DisasterIllustration(guide: guide, height: 132),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.navyTint,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              guide.category.label,
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.navyPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            readTime,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'Read guide →',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Understanding ${guide.title} Safety',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        summary,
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
        );
      },
    );
  }
}

class _TipsAndQuizTab extends StatelessWidget {
  const _TipsAndQuizTab();

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final theme = Theme.of(context);

    const myths = [
      (
        'Earthquake',
        'Myth: Stand in a doorway during an earthquake.',
        'Fact: Modern doorways are not stronger than walls. Drop, Cover under sturdy furniture, and Hold On.',
      ),
      (
        'Flood',
        'Myth: SUVs can safely drive through flowing floodwater.',
        'Fact: Just 30 cm (12 inches) of moving water can sweep away most vehicles. Turn around, don\'t drown.',
      ),
      (
        'Lightning',
        'Myth: Rubber tires protect you if you stand under a tree or bike.',
        'Fact: Only fully enclosed metal-roof vehicles or sturdy buildings offer reliable lightning protection.',
      ),
      (
        'Tsunami',
        'Myth: The first tsunami wave is always the largest.',
        'Fact: Later waves are often larger and arrive minutes to hours apart. Stay on high ground until official clearance.',
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.navyDark,
                AppTheme.navyPrimary,
                AppTheme.navyLight,
              ],
            ),
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(22),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const QuizScreen()),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.quiz_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Preparedness Quiz',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Best score: ${state.bestQuizScore}/${kQuizQuestions.length}  •  8 scenario questions',
                            style: const TextStyle(
                              color: Color(0xFFDBEAFE),
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Safety Tips: Myth vs. Fact',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        for (final item in myths) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.navyTint,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      item.$1,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.navyPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.close_rounded,
                        size: 17,
                        color: AppTheme.emergencyRed,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item.$2,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        size: 17,
                        color: AppTheme.safeGreen,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item.$3,
                          style: theme.textTheme.bodySmall?.copyWith(
                            height: 1.4,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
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

class _FaqsTab extends StatelessWidget {
  const _FaqsTab();

  static const _faqs = <(String, String)>[
    (
      'How much water should I pack in my Emergency Ready Bag?',
      'Pack at least 3 liters of drinking water per person per day for at least 3 days (9 liters per person). Replace bottled water every 6 months.',
    ),
    (
      'Which emergency number works across all of India?',
      '112 is India\'s unified 24x7 National Emergency Response Support System (ERSS) number for Police, Fire, Ambulance, and Disaster Rescue. You can also call 1078 for NDMA.',
    ),
    (
      'Should I run outside during an earthquake?',
      'No. Most injuries happen from falling glass and debris near building exits. Drop to your hands and knees, Cover your head under sturdy furniture, and Hold On until shaking stops.',
    ),
    (
      'Does Disaster Safety Guide work without internet?',
      'Yes. All disaster guides, illustrations, Ready Bag checklists, safety procedures, and saved contacts are stored locally on your device for 100% offline access.',
    ),
    (
      'How often should I update my Family Emergency Plan?',
      'Review your meeting spots, evacuation routes, medical notes, and out-of-town contact every 6 months or whenever someone moves or changes phone numbers.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      itemCount: _faqs.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final (q, a) = _faqs[index];
        return Card(
          clipBehavior: Clip.antiAlias,
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 4,
            ),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.navyTint,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.help_outline_rounded,
                color: AppTheme.navyPrimary,
                size: 20,
              ),
            ),
            title: Text(
              q,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            children: [
              Text(
                a,
                style: theme.textTheme.bodySmall?.copyWith(
                  height: 1.45,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
