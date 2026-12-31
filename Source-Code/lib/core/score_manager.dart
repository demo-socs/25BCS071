import 'package:flutter/foundation.dart';

/// Tracks student points, completed puzzles, and level across all games.
class ScoreManager extends ChangeNotifier {
  int _totalPoints = 0;
  int _completedPuzzles = 0;

  int get totalPoints => _totalPoints;
  int get completedPuzzles => _completedPuzzles;
  int get currentLevel => (_totalPoints ~/ 100) + 1;
  double get levelProgress => (_totalPoints % 100) / 100.0;

  void awardPoints(int points, {bool puzzleCompleted = false}) {
    _totalPoints += points;
    if (puzzleCompleted) {
      _completedPuzzles += 1;
    }
    notifyListeners();
  }
}

/// Shared app-wide score tracker.
final ScoreManager scoreManager = ScoreManager();
