import 'package:flutter/material.dart';

import '../core/score_manager.dart';
import '../theme/app_theme.dart';
import '../widgets/common/difficulty_selector.dart';

class RiddlesScreen extends StatefulWidget {
  const RiddlesScreen({super.key});

  @override
  State<RiddlesScreen> createState() => _RiddlesScreenState();
}

class _RiddlesScreenState extends State<RiddlesScreen> {
  static const Map<DifficultyLevel, List<_Riddle>> _bank = {
    DifficultyLevel.easy: [
      _Riddle(
        question: 'What has hands, but cannot clap?',
        options: ['A clock', 'A glove', 'A robot', 'A statue'],
        correctIndex: 0,
        hint: 'It helps you tell the time.',
      ),
      _Riddle(
        question: 'What goes up, but never comes down?',
        options: ['A kite', 'Rain', 'Your age', 'A rocket'],
        correctIndex: 2,
        hint: 'It changes every birthday!',
      ),
    ],
    DifficultyLevel.medium: [
      _Riddle(
        question:
            'I have keys that open no locks. I have space, but no room. What am I?',
        options: ['A piano', 'A keyboard', 'A map', 'A book'],
        correctIndex: 1,
        hint: 'You probably use me to type on a computer!',
      ),
      _Riddle(
        question:
            'The more you take away from me, the bigger I get. What am I?',
        options: ['A balloon', 'A hole', 'A puzzle', 'A shadow'],
        correctIndex: 1,
        hint: 'Think about digging in the ground.',
      ),
    ],
    DifficultyLevel.hard: [
      _Riddle(
        question:
            'I speak without a mouth and hear without ears. I come alive with wind. What am I?',
        options: ['A whisper', 'An echo', 'A flute', 'A cloud'],
        correctIndex: 1,
        hint: 'You can hear it inside a big empty cave.',
      ),
      _Riddle(
        question:
            'I have cities, but no houses; mountains, but no trees; water, but no fish. What am I?',
        options: ['A desert', 'A painting', 'A map', 'A dream'],
        correctIndex: 2,
        hint: 'Explorers use it to find their way.',
      ),
    ],
  };

  DifficultyLevel _level = DifficultyLevel.easy;
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _showHint = false;

  List<_Riddle> get _riddles => _bank[_level]!;
  _Riddle get _riddle => _riddles[_currentIndex];

  void _switchLevel(DifficultyLevel level) {
    if (_level == level) return;
    setState(() {
      _level = level;
      _currentIndex = 0;
      _selectedOption = null;
      _showHint = false;
    });
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == _riddle.correctIndex) {
        _score += 10;
        scoreManager.awardPoints(
          10,
          puzzleCompleted: true,
          game: 'Fun Riddle',
          difficulty: _level.label,
        );
      }
    });
  }

  void _nextRiddle() {
    setState(() {
      if (_currentIndex < _riddles.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
        _score = 0;
      }
      _selectedOption = null;
      _showHint = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final r = _riddle;
    final isAnswered = _selectedOption != null;
    final isCorrect = _selectedOption == r.correctIndex;

    return Scaffold(
      appBar: AppBar(title: const Text('Fun Riddles')),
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
                      color: AppTheme.softPurple.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'Riddle ${_currentIndex + 1}/${_riddles.length}',
                      style: const TextStyle(
                        color: AppTheme.softPurple,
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
              const SizedBox(height: 22),

              // Riddle Card
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.softPurple, AppTheme.primaryBlue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.lightbulb_rounded,
                      color: AppTheme.sunnyYellow,
                      size: 42,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      r.question,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (!isAnswered)
                      TextButton.icon(
                        onPressed: () {
                          setState(() => _showHint = !_showHint);
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: AppTheme.sunnyYellow,
                        ),
                        icon: const Icon(Icons.tips_and_updates_rounded, size: 18),
                        label: Text(
                          _showHint ? r.hint : 'Need a hint?',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              // Multiple-choice options
              for (var i = 0; i < r.options.length; i++) ...[
                _OptionTile(
                  label: r.options[i],
                  isAnswered: isAnswered,
                  isSelected: _selectedOption == i,
                  isCorrectOption: i == r.correctIndex,
                  onTap: () => _selectOption(i),
                ),
                const SizedBox(height: 10),
              ],
              const Spacer(),

              if (isAnswered) ...[
                Text(
                  isCorrect
                      ? 'Spot on! Great thinking! 🎉'
                      : 'Good try! Tip: ${r.hint}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: isCorrect ? AppTheme.mintGreen : AppTheme.coralOrange,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _nextRiddle,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: Text(
                    _currentIndex < _riddles.length - 1
                        ? 'Next Riddle'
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

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.isAnswered,
    required this.isSelected,
    required this.isCorrectOption,
    required this.onTap,
  });

  final String label;
  final bool isAnswered;
  final bool isSelected;
  final bool isCorrectOption;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color bg = Colors.white;
    Color fg = AppTheme.textDark;
    IconData? trailingIcon;

    if (isAnswered) {
      if (isCorrectOption) {
        bg = AppTheme.mintGreen;
        fg = Colors.white;
        trailingIcon = Icons.check_circle_rounded;
      } else if (isSelected) {
        bg = AppTheme.coralOrange;
        fg = Colors.white;
        trailingIcon = Icons.cancel_rounded;
      }
    }

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: fg,
                  ),
                ),
              ),
              if (trailingIcon != null)
                Icon(trailingIcon, color: Colors.white, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}

class _Riddle {
  const _Riddle({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.hint,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String hint;
}
