import 'package:flutter/material.dart';

import '../core/score_manager.dart';
import '../theme/app_theme.dart';
import '../widgets/common/difficulty_selector.dart';

class SudokuScreen extends StatefulWidget {
  const SudokuScreen({super.key});

  @override
  State<SudokuScreen> createState() => _SudokuScreenState();
}

class _SudokuScreenState extends State<SudokuScreen> {
  // 4x4 Easy puzzle (more clues)
  static const List<List<int>> _puzzle4Easy = [
    [1, 2, 0, 4],
    [3, 4, 1, 0],
    [0, 1, 4, 3],
    [4, 0, 2, 1],
  ];

  // 4x4 Medium puzzle (fewer clues)
  static const List<List<int>> _puzzle4 = [
    [1, 0, 0, 4],
    [0, 4, 1, 0],
    [0, 1, 4, 0],
    [4, 0, 0, 1],
  ];

  static const List<List<int>> _solution4 = [
    [1, 2, 3, 4],
    [3, 4, 1, 2],
    [2, 1, 4, 3],
    [4, 3, 2, 1],
  ];

  // 9x9 Advanced puzzle (0 = empty)
  static const List<List<int>> _puzzle9 = [
    [5, 3, 0, 0, 7, 0, 0, 0, 0],
    [6, 0, 0, 1, 9, 5, 0, 0, 0],
    [0, 9, 8, 0, 0, 0, 0, 6, 0],
    [8, 0, 0, 0, 6, 0, 0, 0, 3],
    [4, 0, 0, 8, 0, 3, 0, 0, 1],
    [7, 0, 0, 0, 2, 0, 0, 0, 6],
    [0, 6, 0, 0, 0, 0, 2, 8, 0],
    [0, 0, 0, 4, 1, 9, 0, 0, 5],
    [0, 0, 0, 0, 8, 0, 0, 7, 9],
  ];

  static const List<List<int>> _solution9 = [
    [5, 3, 4, 6, 7, 8, 9, 1, 2],
    [6, 7, 2, 1, 9, 5, 3, 4, 8],
    [1, 9, 8, 3, 4, 2, 5, 6, 7],
    [8, 5, 9, 7, 6, 1, 4, 2, 3],
    [4, 2, 6, 8, 5, 3, 7, 9, 1],
    [7, 1, 3, 9, 2, 4, 8, 5, 6],
    [9, 6, 1, 5, 3, 7, 2, 8, 4],
    [2, 8, 7, 4, 1, 9, 6, 3, 5],
    [3, 4, 5, 2, 8, 6, 1, 7, 9],
  ];

  DifficultyLevel _level = DifficultyLevel.easy;
  late List<List<int>> _board;
  int? _selectedRow;
  int? _selectedCol;
  bool _checked = false;

  bool get _isAdvanced => _level == DifficultyLevel.hard;
  int get _size => _isAdvanced ? 9 : 4;
  int get _boxSize => _isAdvanced ? 3 : 2;
  List<List<int>> get _puzzle {
    switch (_level) {
      case DifficultyLevel.easy:
        return _puzzle4Easy;
      case DifficultyLevel.medium:
        return _puzzle4;
      case DifficultyLevel.hard:
        return _puzzle9;
    }
  }
  List<List<int>> get _solution => _isAdvanced ? _solution9 : _solution4;

  @override
  void initState() {
    super.initState();
    _resetBoard();
  }

  void _resetBoard() {
    _board = _puzzle.map((row) => List<int>.from(row)).toList();
    _selectedRow = null;
    _selectedCol = null;
    _checked = false;
  }

  void _switchLevel(DifficultyLevel level) {
    if (_level == level) return;
    setState(() {
      _level = level;
      _resetBoard();
    });
  }

  void _enterNumber(int value) {
    if (_selectedRow == null || _selectedCol == null) return;
    if (_puzzle[_selectedRow!][_selectedCol!] != 0) return;

    final r = _selectedRow!;
    final c = _selectedCol!;

    setState(() {
      _board[r][c] = value;
      _checked = true;
    });

    if (value == 0) return;

    final isSolved = _board.every((row) => !row.contains(0)) &&
        !_hasWrongCell();

    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    if (isSolved) {
      scoreManager.awardPoints(
        50,
        puzzleCompleted: true,
        game: 'Sudoku',
        difficulty: _level.label,
      );
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Amazing work! +50 XP! You solved the Sudoku! 🎉'),
          backgroundColor: AppTheme.mintGreen,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else if (value == _solution[r][c]) {
      scoreManager.awardPoints(5);
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Great choice! +5 XP! That number fits perfectly! ⭐'),
          backgroundColor: AppTheme.mintGreen,
          duration: Duration(milliseconds: 1100),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {
      messenger.showSnackBar(
        const SnackBar(
          content: Text(
            'Not quite! Check if that number already appears in the same row, column, or box.',
          ),
          backgroundColor: AppTheme.coralOrange,
          duration: Duration(milliseconds: 1800),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  bool _hasWrongCell() {
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (_board[r][c] != _solution[r][c]) return true;
      }
    }
    return false;
  }

  void _checkAnswer() {
    int wrongCount = 0;
    int emptyCount = 0;

    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (_board[r][c] == 0) {
          emptyCount++;
        } else if (_board[r][c] != _solution[r][c]) {
          wrongCount++;
        }
      }
    }

    setState(() => _checked = true);

    String message;
    Color bg;
    if (wrongCount == 0 && emptyCount == 0) {
      message = 'Awesome! You solved the Sudoku puzzle! 🎉';
      bg = AppTheme.mintGreen;
    } else if (wrongCount > 0) {
      message = '$wrongCount cell(s) need another try. Keep going!';
      bg = AppTheme.coralOrange;
    } else {
      message = 'Great so far! $emptyCount empty cell(s) left.';
      bg = AppTheme.primaryBlue;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: bg,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showHint() {
    final hint = _isAdvanced
        ? 'Scan each 3×3 box for a number that already appears in two rows or columns — narrow down the only empty spot left!'
        : 'Look at the row or column with the most filled numbers. Find which digit from 1 to 4 is missing!';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Hint: $hint'),
        backgroundColor: AppTheme.softPurple,
        duration: const Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sudoku Challenge'),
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
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Difficulty Selector (Easy: 4x4, Medium: 4x4 harder, Hard: 9x9)
              DifficultySelector(
                selected: _level,
                onChanged: _switchLevel,
              ),
              const SizedBox(height: 18),

              // Sudoku Grid
              Expanded(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppTheme.textDark,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _size * _size,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: _size,
                        ),
                        itemBuilder: (context, index) {
                          final row = index ~/ _size;
                          final col = index % _size;
                          final value = _board[row][col];
                          final isGiven = _puzzle[row][col] != 0;
                          final isSelected =
                              _selectedRow == row && _selectedCol == col;
                          final isWrong = _checked &&
                              !isGiven &&
                              value != 0 &&
                              value != _solution[row][col];
                          final isCorrect = _checked &&
                              !isGiven &&
                              value != 0 &&
                              value == _solution[row][col];

                          Color cellColor = Colors.white;
                          if (isSelected) {
                            cellColor = AppTheme.sunnyYellow.withValues(alpha: 0.45);
                          } else if (isWrong) {
                            cellColor = AppTheme.coralOrange.withValues(alpha: 0.35);
                          } else if (isCorrect) {
                            cellColor = AppTheme.mintGreen.withValues(alpha: 0.3);
                          } else if (isGiven) {
                            cellColor = const Color(0xFFE8EEFF);
                          }

                          final rightBorder =
                              (col + 1) % _boxSize == 0 && col != _size - 1
                                  ? 2.5
                                  : 0.6;
                          final bottomBorder =
                              (row + 1) % _boxSize == 0 && row != _size - 1
                                  ? 2.5
                                  : 0.6;

                          return GestureDetector(
                            onTap: isGiven
                                ? null
                                : () {
                                    setState(() {
                                      _selectedRow = row;
                                      _selectedCol = col;
                                    });
                                  },
                            child: Container(
                              decoration: BoxDecoration(
                                color: cellColor,
                                border: Border(
                                  right: BorderSide(
                                    color: AppTheme.textDark,
                                    width: rightBorder,
                                  ),
                                  bottom: BorderSide(
                                    color: AppTheme.textDark,
                                    width: bottomBorder,
                                  ),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  value == 0 ? '' : '$value',
                                  style: TextStyle(
                                    fontSize: _isAdvanced ? 18 : 28,
                                    fontWeight: isGiven
                                        ? FontWeight.w900
                                        : FontWeight.w700,
                                    color: isGiven
                                        ? AppTheme.textDark
                                        : AppTheme.primaryBlue,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Number Pad
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  for (var n = 1; n <= _size; n++)
                    SizedBox(
                      width: _isAdvanced ? 36 : 56,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () => _enterNumber(n),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor: Colors.white,
                          foregroundColor: AppTheme.textDark,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          '$n',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  SizedBox(
                    height: 46,
                    child: ElevatedButton.icon(
                      onPressed: () => _enterNumber(0),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.coralOrange.withValues(alpha: 0.15),
                        foregroundColor: AppTheme.coralOrange,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.backspace_rounded, size: 18),
                      label: const Text(
                        'Clear',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => setState(_resetBoard),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text(
                        'Reset',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _checkAnswer,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryBlue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: const Icon(Icons.check_circle_rounded),
                      label: const Text(
                        'Check Answer',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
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

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? color : Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 14,
                color: selected ? Colors.white : AppTheme.textDark,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
