import 'package:flutter/material.dart';

import '../core/score_manager.dart';
import '../theme/app_theme.dart';
import '../widgets/common/difficulty_selector.dart';

class PatternPuzzleScreen extends StatefulWidget {
  const PatternPuzzleScreen({super.key});

  @override
  State<PatternPuzzleScreen> createState() => _PatternPuzzleScreenState();
}

class _PatternPuzzleScreenState extends State<PatternPuzzleScreen> {
  static const Map<DifficultyLevel, List<_PatternQuestion>> _bank = {
    DifficultyLevel.easy: [
      _PatternQuestion(
        category: 'Numbers',
        prompt: 'Find the missing number in the sequence:',
        items: ['2', '4', '6', '?', '10'],
        options: ['7', '8', '9', '12'],
        correctIndex: 1,
        accentColor: AppTheme.primaryBlue,
        hint: 'Check how much you add to get from one number to the next.',
      ),
      _PatternQuestion(
        category: 'Shapes',
        prompt: 'Which shape comes next in the pattern?',
        items: ['●', '■', '●', '■', '?'],
        options: ['▲', '■', '◆', '●'],
        correctIndex: 3,
        accentColor: AppTheme.softPurple,
        hint: 'Read the shapes out loud to spot the repeating pair.',
      ),
    ],
    DifficultyLevel.medium: [
      _PatternQuestion(
        category: 'Colors',
        prompt: 'Pick the missing color to complete the pattern:',
        items: ['Red', 'Blue', 'Green', 'Red', 'Blue', '?'],
        options: ['Yellow', 'Red', 'Green', 'Purple'],
        correctIndex: 2,
        accentColor: AppTheme.coralOrange,
        hint: 'Look at the first three colors — notice how the group repeats.',
        colorMap: {
          'Red': Color(0xFFEF4444),
          'Blue': Color(0xFF3B82F6),
          'Green': Color(0xFF10B981),
          'Yellow': Color(0xFFFBBF24),
          'Purple': Color(0xFF8B5CF6),
        },
      ),
      _PatternQuestion(
        category: 'Numbers',
        prompt: 'What number completes the skip-counting pattern?',
        items: ['5', '10', '?', '20', '25'],
        options: ['12', '14', '15', '18'],
        correctIndex: 2,
        accentColor: AppTheme.mintGreen,
        hint: 'Find the gap between 5 and 10, then apply the same jump.',
      ),
    ],
    DifficultyLevel.hard: [
      _PatternQuestion(
        category: 'Numbers',
        prompt: 'Each number doubles! Find the missing number:',
        items: ['3', '6', '12', '?', '48'],
        options: ['18', '20', '24', '36'],
        correctIndex: 2,
        accentColor: AppTheme.coralOrange,
        hint: 'Multiply the number right before the ? by 2.',
      ),
      _PatternQuestion(
        category: 'Shapes',
        prompt: 'Spot the 3-shape repeating cycle:',
        items: ['●', '■', '▲', '●', '?', '▲'],
        options: ['▲', '■', '◆', '●'],
        correctIndex: 1,
        accentColor: AppTheme.softPurple,
        hint: 'Compare the first group of 3 shapes with the second group.',
      ),
    ],
  };

  DifficultyLevel _level = DifficultyLevel.easy;
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;

  List<_PatternQuestion> get _questions => _bank[_level]!;
  _PatternQuestion get _question => _questions[_currentIndex];

  void _switchLevel(DifficultyLevel level) {
    if (_level == level) return;
    setState(() {
      _level = level;
      _currentIndex = 0;
      _selectedOption = null;
    });
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == _question.correctIndex) {
        _score += 10;
        scoreManager.awardPoints(
          10,
          puzzleCompleted: true,
          game: 'Pattern Puzzle',
          difficulty: _level.label,
        );
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentIndex < _questions.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
        _score = 0;
      }
      _selectedOption = null;
    });
  }

  void _showHint() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Hint: ${_question.hint}'),
        backgroundColor: AppTheme.softPurple,
        duration: const Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = _question;
    final isAnswered = _selectedOption != null;
    final isCorrect = _selectedOption == q.correctIndex;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pattern Puzzles'),
        actions: [
          TextButton.icon(
            onPressed: _showHint,
            icon: const Icon(Icons.lightbulb_outline_rounded, size: 20),
            label: const Text(
              'Hint',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DifficultySelector(
                selected: _level,
                onChanged: _switchLevel,
              ),
              const SizedBox(height: 14),
              // Progress & Score row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: q.accentColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${q.category} • ${_currentIndex + 1}/${_questions.length}',
                      style: TextStyle(
                        color: q.accentColor,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.sunnyYellow.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'Score: $_score XP',
                      style: const TextStyle(
                        color: AppTheme.textDark,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Prompt Card
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  children: [
                    Text(
                      q.prompt,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 22),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      alignment: WrapAlignment.center,
                      children: q.items.map((item) {
                        final isMissing = item == '?';
                        final swatch = q.colorMap?[item];

                        return Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: isMissing
                                ? AppTheme.sunnyYellow.withValues(alpha: 0.35)
                                : swatch ??
                                    q.accentColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(18),
                            border: isMissing
                                ? Border.all(
                                    color: AppTheme.sunnyYellow,
                                    width: 2.5,
                                  )
                                : null,
                          ),
                          child: Center(
                            child: Text(
                              swatch != null && !isMissing ? '' : item,
                              style: TextStyle(
                                fontSize: isMissing ? 28 : 22,
                                fontWeight: FontWeight.w900,
                                color: isMissing
                                    ? AppTheme.textDark
                                    : q.accentColor,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Options Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: q.options.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2.2,
                ),
                itemBuilder: (context, index) {
                  final option = q.options[index];
                  final swatch = q.colorMap?[option];
                  Color bg = Colors.white;
                  Color fg = AppTheme.textDark;

                  if (isAnswered) {
                    if (index == q.correctIndex) {
                      bg = AppTheme.mintGreen;
                      fg = Colors.white;
                    } else if (index == _selectedOption) {
                      bg = AppTheme.coralOrange;
                      fg = Colors.white;
                    }
                  }

                  return Material(
                    color: bg,
                    borderRadius: BorderRadius.circular(20),
                    child: InkWell(
                      onTap: () => _selectOption(index),
                      borderRadius: BorderRadius.circular(20),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (swatch != null) ...[
                              Container(
                                width: 18,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: swatch,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                            ],
                            Text(
                              option,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: fg,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              const Spacer(),

              if (isAnswered) ...[
                Text(
                  isCorrect
                      ? 'Awesome! You found the pattern! 🎉'
                      : 'Nice try! Tip: ${q.hint}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: isCorrect ? AppTheme.mintGreen : AppTheme.coralOrange,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: Text(
                    _currentIndex < _questions.length - 1
                        ? 'Next Puzzle'
                        : 'Play Again',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PatternQuestion {
  const _PatternQuestion({
    required this.category,
    required this.prompt,
    required this.items,
    required this.options,
    required this.correctIndex,
    required this.accentColor,
    required this.hint,
    this.colorMap,
  });

  final String category;
  final String prompt;
  final List<String> items;
  final List<String> options;
  final int correctIndex;
  final Color accentColor;
  final String hint;
  final Map<String, Color>? colorMap;
}
