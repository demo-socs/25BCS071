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

/// Tracks student points, completed puzzles, difficulty counts, and progress history.
class ScoreManager extends ChangeNotifier {
  int _totalPoints = 0;
  int _completedPuzzles = 0;
  final Map<String, int> _completedByDifficulty = {
    'Easy': 0,
    'Medium': 0,
    'Hard': 0,
  };
  final List<ProgressEntry> _history = [];

  int get totalPoints => _totalPoints;
  int get completedPuzzles => _completedPuzzles;
  int get currentLevel => (_totalPoints ~/ 100) + 1;
  double get levelProgress => (_totalPoints % 100) / 100.0;
  Map<String, int> get completedByDifficulty =>
      Map.unmodifiable(_completedByDifficulty);
  List<ProgressEntry> get history => List.unmodifiable(_history);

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
