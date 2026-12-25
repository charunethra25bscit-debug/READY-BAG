import 'package:material_ui/material_ui.dart';
import '../data/disasters_data.dart';
import '../data/quiz_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import 'disaster_detail_screen.dart';
import 'quiz_screen.dart';

class LearningCenterScreen extends StatelessWidget {
  const LearningCenterScreen({super.key});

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

    return Scaffold(
      appBar: AppBar(title: const Text('Learning Center')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
            children: [
              // Interactive Quiz Banner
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
                'Myth vs. Fact',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Correct common misconceptions to make safer decisions under pressure.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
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
              const SizedBox(height: 10),
              Text(
                'Quick Study Manuals',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final guide in kDisasterGuides)
                    ActionChip(
                      avatar: Icon(
                        guide.icon,
                        size: 16,
                        color: guide.accentColor,
                      ),
                      label: Text(guide.title),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => DisasterDetailScreen(guide: guide),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
