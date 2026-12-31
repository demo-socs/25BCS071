import 'package:flutter/material.dart';

import '../core/score_manager.dart';
import '../theme/app_theme.dart';

class DailyPuzzleScreen extends StatefulWidget {
  const DailyPuzzleScreen({super.key});

  @override
  State<DailyPuzzleScreen> createState() => _DailyPuzzleScreenState();
}

class _DailyPuzzleScreenState extends State<DailyPuzzleScreen> {
  static const List<_DailyChallenge> _challenges = [
    _DailyChallenge(
      title: 'Number Jump',
      question: 'Complete the sequence: 4, 8, 16, ?, 64',
      options: ['24', '28', '32', '40'],
      correctIndex: 2,
      hint: 'Each number doubles the one before it!',
    ),
    _DailyChallenge(
      title: 'Brainy Riddle',
      question: 'What has one eye, but cannot see?',
      options: ['A needle', 'A cyclops', 'A camera', 'A button'],
      correctIndex: 0,
      hint: 'It is used for sewing clothes!',
    ),
    _DailyChallenge(
      title: 'Quick Logic',
      question:
          'If Maya is taller than Leo, and Leo is taller than Sam, who is the shortest?',
      options: ['Maya', 'Leo', 'Sam', 'All equal'],
      correctIndex: 2,
      hint: 'Line them up from tallest to shortest.',
    ),
    _DailyChallenge(
      title: 'Color Cycle',
      question: 'Gold, Silver, Bronze, Gold, Silver, ?',
      options: ['Gold', 'Silver', 'Bronze', 'Platinum'],
      correctIndex: 2,
      hint: 'Look at the repeating group of 3 medals.',
    ),
  ];

  int? _selectedOption;
  bool _completed = false;
  bool _showHint = false;

  _DailyChallenge get _today {
    final dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year)).inDays;
    return _challenges[dayOfYear % _challenges.length];
  }

  void _selectOption(int index) {
    if (_completed) return;
    setState(() {
      _selectedOption = index;
      if (index == _today.correctIndex) {
        _completed = true;
        scoreManager.awardPoints(
          50,
          puzzleCompleted: true,
          game: 'Daily Puzzle',
          difficulty: 'Bonus',
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final challenge = _today;
    final isAnswered = _selectedOption != null;
    final isCorrect = _selectedOption == challenge.correctIndex;

    return Scaffold(
      appBar: AppBar(title: const Text('Daily Puzzle')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Daily Bonus Banner
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.coralOrange, AppTheme.sunnyYellow],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.28),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        'TODAY’S BONUS • +50 XP',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      challenge.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      challenge.question,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        height: 1.35,
                      ),
                    ),
                    if (!_completed)
                      TextButton.icon(
                        onPressed: () {
                          setState(() => _showHint = !_showHint);
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.lightbulb_outline_rounded, size: 18),
                        label: Text(
                          _showHint ? challenge.hint : 'Show Strategy Hint',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Options
              for (var i = 0; i < challenge.options.length; i++) ...[
                Material(
                  color: isAnswered
                      ? (i == challenge.correctIndex
                          ? AppTheme.mintGreen
                          : (i == _selectedOption
                              ? AppTheme.coralOrange
                              : Colors.white))
                      : Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  child: InkWell(
                    onTap: () => _selectOption(i),
                    borderRadius: BorderRadius.circular(18),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 15,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              challenge.options[i],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: isAnswered &&
                                        (i == challenge.correctIndex ||
                                            i == _selectedOption)
                                    ? Colors.white
                                    : AppTheme.textDark,
                              ),
                            ),
                          ),
                          if (isAnswered && i == challenge.correctIndex)
                            const Icon(
                              Icons.check_circle_rounded,
                              color: Colors.white,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const Spacer(),

              if (isAnswered)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: (isCorrect ? AppTheme.mintGreen : AppTheme.coralOrange)
                        .withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    isCorrect
                        ? 'Daily Challenge Complete! You earned +50 bonus XP! 🎉'
                        : 'Good try! Tip: ${challenge.hint}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: isCorrect ? AppTheme.mintGreen : AppTheme.coralOrange,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DailyChallenge {
  const _DailyChallenge({
    required this.title,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.hint,
  });

  final String title;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String hint;
}
