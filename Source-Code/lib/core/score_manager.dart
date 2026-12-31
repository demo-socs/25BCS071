import 'package:flutter/foundation.dart';

/// Represents a single completed puzzle or challenge record.
class ProgressEntry {
  const ProgressEntry({
    required this.game,
    required this.difficulty,
    required this.points,
    required this.completedAt,
  });

  final String game;
  final String difficulty;
  final int points;
  final DateTime completedAt;
}

/// Represents an achievement badge that unlocks based on progress.
class BadgeInfo {
  const BadgeInfo({
    required this.emoji,
    required this.title,
    required this.requirement,
    required this.unlocked,
  });

  final String emoji;
  final String title;
  final String requirement;
  final bool unlocked;
}

/// Tracks student points, completed puzzles, difficulty counts, and progress history.
class ScoreManager extends ChangeNotifier {
  int _totalPoints = 0;
  int _completedPuzzles = 0;
  final Map<String, int> _completedByDifficulty = {
    'Easy': 0,
    'Medium': 0,
    'Hard': 0,
  };
  final Map<String, int> _completedByGame = {};
  final List<ProgressEntry> _history = [];

  int get totalPoints => _totalPoints;
  int get completedPuzzles => _completedPuzzles;
  int get currentLevel => (_totalPoints ~/ 100) + 1;
  double get levelProgress => (_totalPoints % 100) / 100.0;
  Map<String, int> get completedByDifficulty =>
      Map.unmodifiable(_completedByDifficulty);
  List<ProgressEntry> get history => List.unmodifiable(_history);

  List<BadgeInfo> get badges {
    final sudokuDone = _completedByGame['Sudoku'] ?? 0;
    final mazeDone = _completedByGame['Maze Adventure'] ?? 0;
    final logicDone = (_completedByGame['Pattern Puzzle'] ?? 0) +
        (_completedByGame['Fun Riddle'] ?? 0);

    return [
      BadgeInfo(
        emoji: '🧩',
        title: 'Puzzle Starter',
        requirement: 'Complete 1 puzzle',
        unlocked: _completedPuzzles >= 1,
      ),
      BadgeInfo(
        emoji: '🧠',
        title: 'Logic Master',
        requirement: 'Solve 3 patterns/riddles or earn 100 XP',
        unlocked: logicDone >= 3 || _totalPoints >= 100,
      ),
      BadgeInfo(
        emoji: '⭐',
        title: 'Sudoku Star',
        requirement: 'Complete 1 Sudoku',
        unlocked: sudokuDone >= 1,
      ),
      BadgeInfo(
        emoji: '🚀',
        title: 'Maze Explorer',
        requirement: 'Finish 1 Maze',
        unlocked: mazeDone >= 1,
      ),
    ];
  }

  void awardPoints(
    int points, {
    bool puzzleCompleted = false,
    String game = 'Puzzle',
    String difficulty = 'Easy',
  }) {
    _totalPoints += points;
    if (puzzleCompleted) {
      _completedPuzzles += 1;
      _completedByDifficulty[difficulty] =
          (_completedByDifficulty[difficulty] ?? 0) + 1;
      _completedByGame[game] = (_completedByGame[game] ?? 0) + 1;
      _history.insert(
        0,
        ProgressEntry(
          game: game,
          difficulty: difficulty,
          points: points,
          completedAt: DateTime.now(),
        ),
      );
    }
    notifyListeners();
  }
}

/// Shared app-wide score tracker.
final ScoreManager scoreManager = ScoreManager();
