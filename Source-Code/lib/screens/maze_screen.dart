import 'package:flutter/material.dart';

import '../core/score_manager.dart';
import '../theme/app_theme.dart';
import '../widgets/common/difficulty_selector.dart';

class MazeScreen extends StatefulWidget {
  const MazeScreen({super.key});

  @override
  State<MazeScreen> createState() => _MazeScreenState();
}

class _MazeScreenState extends State<MazeScreen> {
  // 0 = path, 1 = wall/obstacle, 2 = start, 3 = finish
  static const Map<DifficultyLevel, List<List<int>>> _mazes = {
    DifficultyLevel.easy: [
      [2, 0, 0, 1, 0],
      [1, 1, 0, 1, 0],
      [0, 0, 0, 0, 0],
      [0, 1, 1, 1, 0],
      [0, 0, 0, 0, 3],
    ],
    DifficultyLevel.medium: [
      [2, 0, 1, 0, 0, 0],
      [1, 0, 1, 0, 1, 0],
      [0, 0, 0, 0, 1, 0],
      [0, 1, 1, 0, 0, 0],
      [0, 0, 1, 1, 1, 0],
      [1, 0, 0, 0, 0, 3],
    ],
    DifficultyLevel.hard: [
      [2, 0, 1, 0, 0, 0, 0],
      [1, 0, 1, 0, 1, 1, 0],
      [0, 0, 0, 0, 1, 0, 0],
      [0, 1, 1, 1, 1, 0, 1],
      [0, 0, 0, 0, 0, 0, 1],
      [1, 1, 0, 1, 1, 0, 0],
      [0, 0, 0, 0, 1, 1, 3],
    ],
  };

  DifficultyLevel _level = DifficultyLevel.easy;
  List<List<int>> get _grid => _mazes[_level]!;
  int get _rows => _grid.length;
  int get _cols => _grid.first.length;

  void _switchLevel(DifficultyLevel level) {
    if (_level == level) return;
    setState(() {
      _level = level;
      _playerRow = 0;
      _playerCol = 0;
      _moves = 0;
      _won = false;
    });
  }

  int _playerRow = 0;
  int _playerCol = 0;
  int _moves = 0;
  bool _won = false;

  void _reset() {
    setState(() {
      _playerRow = 0;
      _playerCol = 0;
      _moves = 0;
      _won = false;
    });
  }

  void _move(int dRow, int dCol) {
    if (_won) return;

    final newRow = _playerRow + dRow;
    final newCol = _playerCol + dCol;

    if (newRow < 0 || newRow >= _rows || newCol < 0 || newCol >= _cols) {
      return;
    }
    if (_grid[newRow][newCol] == 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Oops! That is a wall. Try another direction!'),
          backgroundColor: AppTheme.coralOrange,
          duration: Duration(milliseconds: 900),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() {
      _playerRow = newRow;
      _playerCol = newCol;
      _moves++;
      if (_grid[_playerRow][_playerCol] == 3) {
        _won = true;
      }
    });

    if (_won) {
      scoreManager.awardPoints(
        30,
        puzzleCompleted: true,
        game: 'Maze Adventure',
        difficulty: _level.label,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('You reached the finish in $_moves moves! +30 XP! 🎉'),
          backgroundColor: AppTheme.mintGreen,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _showHint() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Hint: Try tracing backwards from the finish flag (🏁) with your eyes to spot open paths around the walls!',
        ),
        backgroundColor: AppTheme.softPurple,
        duration: Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Maze Adventure'),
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
            children: [
              DifficultySelector(
                selected: _level,
                onChanged: _switchLevel,
              ),
              const SizedBox(height: 12),
              // Status bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'Moves: $_moves',
                      style: const TextStyle(
                        color: AppTheme.primaryBlue,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _reset,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text(
                      'Restart',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Maze Grid
              Expanded(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _rows * _cols,
                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: _cols,
                          crossAxisSpacing: 4,
                          mainAxisSpacing: 4,
                        ),
                        itemBuilder: (context, index) {
                          final row = index ~/ _cols;
                          final col = index % _cols;
                          final cell = _grid[row][col];
                          final isPlayer =
                              row == _playerRow && col == _playerCol;

                          Color bg = const Color(0xFFF1F5F9);
                          Widget? child;

                          if (cell == 1) {
                            bg = AppTheme.softPurple;
                            child = const Icon(
                              Icons.block_rounded,
                              color: Colors.white54,
                              size: 20,
                            );
                          } else if (cell == 3) {
                            bg = AppTheme.mintGreen.withValues(alpha: 0.25);
                            child = const Text(
                              '🏁',
                              style: TextStyle(fontSize: 22),
                            );
                          } else if (cell == 2) {
                            bg = AppTheme.primaryBlue.withValues(alpha: 0.16);
                            child = const Text(
                              'S',
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                color: AppTheme.primaryBlue,
                              ),
                            );
                          }

                          if (isPlayer) {
                            bg = AppTheme.sunnyYellow.withValues(alpha: 0.45);
                            child = const Text(
                              '🚀',
                              style: TextStyle(fontSize: 24),
                            );
                          }

                          return Container(
                            decoration: BoxDecoration(
                              color: bg,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(child: child),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Controls
              Column(
                children: [
                  _ArrowButton(
                    icon: Icons.keyboard_arrow_up_rounded,
                    onTap: () => _move(-1, 0),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _ArrowButton(
                        icon: Icons.keyboard_arrow_left_rounded,
                        onTap: () => _move(0, -1),
                      ),
                      const SizedBox(width: 56),
                      _ArrowButton(
                        icon: Icons.keyboard_arrow_right_rounded,
                        onTap: () => _move(0, 1),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _ArrowButton(
                    icon: Icons.keyboard_arrow_down_rounded,
                    onTap: () => _move(1, 0),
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

class _ArrowButton extends StatelessWidget {
  const _ArrowButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.primaryBlue,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: 58,
          height: 52,
          child: Icon(icon, color: Colors.white, size: 32),
        ),
      ),
    );
  }
}
