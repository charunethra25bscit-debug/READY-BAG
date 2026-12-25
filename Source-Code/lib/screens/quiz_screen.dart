import 'package:material_ui/material_ui.dart';
import '../data/quiz_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;

  void _selectOption(int optionIndex) {
    if (_selectedOption != null) return;
    final question = kQuizQuestions[_index];
    setState(() {
      _selectedOption = optionIndex;
      if (optionIndex == question.correctIndex) {
        _score++;
      }
    });
  }

  Future<void> _next() async {
    if (_index < kQuizQuestions.length - 1) {
      setState(() {
        _index++;
        _selectedOption = null;
      });
    } else {
      await AppStateScope.of(context).recordQuizScore(_score);
      if (mounted) {
        setState(() => _finished = true);
      }
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Safety Knowledge Quiz')),
      body: _finished
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          radius: 36,
                          backgroundColor: theme.colorScheme.primaryContainer,
                          child: Icon(
                            _score >= 6
                                ? Icons.emoji_events_rounded
                                : Icons.school_rounded,
                            size: 38,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'You scored $_score / ${kQuizQuestions.length}',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _score >= 7
                              ? 'Excellent! You know key disaster response procedures.'
                              : _score >= 5
                                  ? 'Solid awareness! Review the guides to boost your score.'
                                  : 'Keep practicing! Open the Disaster Guides to review key steps.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 22),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Done'),
                            ),
                            const SizedBox(width: 12),
                            FilledButton.icon(
                              onPressed: _restart,
                              icon: const Icon(Icons.replay_rounded),
                              label: const Text('Try Again'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          : Builder(
              builder: (context) {
                final question = kQuizQuestions[_index];
                final answered = _selectedOption != null;
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Row(
                      children: [
                        Text(
                          'Question ${_index + 1} of ${kQuizQuestions.length}',
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Spacer(),
                        Chip(
                          label: Text(
                            question.topic,
                            style: const TextStyle(fontSize: 11.5),
                          ),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        value: (_index + 1) / kQuizQuestions.length,
                        minHeight: 6,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Text(
                          question.question,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    for (var i = 0; i < question.options.length; i++) ...[
                      Builder(
                        builder: (context) {
                          final isSelected = _selectedOption == i;
                          final isCorrect = i == question.correctIndex;
                          Color? borderColor;
                          Color? bgColor;
                          if (answered) {
                            if (isCorrect) {
                              borderColor = AppTheme.safeGreen;
                              bgColor = AppTheme.safeGreen.withValues(
                                alpha: 0.12,
                              );
                            } else if (isSelected) {
                              borderColor = AppTheme.emergencyRed;
                              bgColor = AppTheme.emergencyRed.withValues(
                                alpha: 0.12,
                              );
                            }
                          }
                          return Card(
                            color: bgColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: BorderSide(
                                color: borderColor ??
                                    theme.colorScheme.outlineVariant,
                                width: answered && (isCorrect || isSelected)
                                    ? 1.6
                                    : 1,
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: ListTile(
                              onTap: () => _selectOption(i),
                              leading: CircleAvatar(
                                radius: 14,
                                child: Text(
                                  String.fromCharCode(65 + i),
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              title: Text(question.options[i]),
                              trailing: answered
                                  ? isCorrect
                                      ? const Icon(
                                          Icons.check_circle_rounded,
                                          color: AppTheme.safeGreen,
                                        )
                                      : isSelected
                                          ? const Icon(
                                              Icons.cancel_rounded,
                                              color: AppTheme.emergencyRed,
                                            )
                                          : null
                                  : null,
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 8),
                    ],
                    if (answered) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer.withValues(
                            alpha: 0.55,
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          question.explanation,
                          style: theme.textTheme.bodySmall?.copyWith(
                            height: 1.45,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        onPressed: _next,
                        icon: Icon(
                          _index < kQuizQuestions.length - 1
                              ? Icons.arrow_forward_rounded
                              : Icons.check_rounded,
                        ),
                        label: Text(
                          _index < kQuizQuestions.length - 1
                              ? 'Next Question'
                              : 'See Results',
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
    );
  }
}
