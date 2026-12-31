import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class PatternPuzzleScreen extends StatefulWidget {
  const PatternPuzzleScreen({super.key});

  @override
  State<PatternPuzzleScreen> createState() => _PatternPuzzleScreenState();
}

class _PatternPuzzleScreenState extends State<PatternPuzzleScreen> {
  static const List<_PatternQuestion> _questions = [
    // Number pattern
    _PatternQuestion(
      category: 'Numbers',
      prompt: 'Find the missing number in the sequence:',
      items: ['2', '4', '6', '?', '10'],
      options: ['7', '8', '9', '12'],
      correctIndex: 1,
      accentColor: AppTheme.primaryBlue,
    ),
    // Shape pattern
    _PatternQuestion(
      category: 'Shapes',
      prompt: 'Which shape comes next in the pattern?',
      items: ['●', '■', '▲', '●', '?'],
      options: ['▲', '■', '◆', '●'],
      correctIndex: 1,
      accentColor: AppTheme.softPurple,
    ),
    // Color pattern
    _PatternQuestion(
      category: 'Colors',
      prompt: 'Pick the missing color to complete the pattern:',
      items: ['Red', 'Blue', 'Green', 'Red', 'Blue', '?'],
      options: ['Yellow', 'Red', 'Green', 'Purple'],
      correctIndex: 2,
      accentColor: AppTheme.coralOrange,
      colorMap: {
        'Red': Color(0xFFEF4444),
        'Blue': Color(0xFF3B82F6),
        'Green': Color(0xFF10B981),
        'Yellow': Color(0xFFFBBF24),
        'Purple': Color(0xFF8B5CF6),
      },
    ),
    // Number pattern 2
    _PatternQuestion(
      category: 'Numbers',
      prompt: 'What number completes the skip-counting pattern?',
      items: ['5', '10', '?', '20', '25'],
      options: ['12', '14', '15', '18'],
      correctIndex: 2,
      accentColor: AppTheme.mintGreen,
    ),
  ];

  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;

  _PatternQuestion get _question => _questions[_currentIndex];

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == _question.correctIndex) {
        _score += 10;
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

  @override
  Widget build(BuildContext context) {
    final q = _question;
    final isAnswered = _selectedOption != null;
    final isCorrect = _selectedOption == q.correctIndex;

    return Scaffold(
      appBar: AppBar(title: const Text('Pattern Puzzles')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
                      : 'Nice try! The right answer is ${q.options[q.correctIndex]}.',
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
    this.colorMap,
  });

  final String category;
  final String prompt;
  final List<String> items;
  final List<String> options;
  final int correctIndex;
  final Color accentColor;
  final Map<String, Color>? colorMap;
}
