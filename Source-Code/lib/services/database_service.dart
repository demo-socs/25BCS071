import 'dart:convert';

/// Database record for a student account.
class StudentRecord {
  const StudentRecord({
    required this.name,
    required this.username,
    required this.passwordHash,
    required this.className,
    required this.createdAt,
  });

  final String name;
  final String username;
  final String passwordHash;
  final String className;
  final DateTime createdAt;

  Map<String, dynamic> toMap() => {
        'name': name,
        'username': username,
        'password_hash': passwordHash,
        'class_name': className,
        'created_at': createdAt.toIso8601String(),
      };
}

/// Database record for a tournament result.
class TournamentResultRecord {
  const TournamentResultRecord({
    required this.tournamentId,
    required this.username,
    required this.score,
    required this.rank,
    required this.recordedAt,
  });

  final String tournamentId;
  final String username;
  final int score;
  final int rank;
  final DateTime recordedAt;

  Map<String, dynamic> toMap() => {
        'tournament_id': tournamentId,
        'username': username,
        'score': score,
        'rank': rank,
        'recorded_at': recordedAt.toIso8601String(),
      };
}

/// SQL schema ready for SQLite (sqflite) or PostgreSQL/Supabase migration.
class DatabaseSchema {
  const DatabaseSchema._();

  static const String studentsTable = '''
CREATE TABLE IF NOT EXISTS students (
  username TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  password_hash TEXT NOT NULL,
  class_name TEXT NOT NULL,
  created_at TEXT NOT NULL
);''';

  static const String puzzleProgressTable = '''
CREATE TABLE IF NOT EXISTS puzzle_progress (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT NOT NULL,
  game TEXT NOT NULL,
  difficulty TEXT NOT NULL,
  points INTEGER NOT NULL,
  completed_at TEXT NOT NULL,
  FOREIGN KEY (username) REFERENCES students (username)
);''';

  static const String achievementsTable = '''
CREATE TABLE IF NOT EXISTS achievements (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT NOT NULL,
  badge_title TEXT NOT NULL,
  unlocked_at TEXT NOT NULL,
  FOREIGN KEY (username) REFERENCES students (username)
);''';

  static const String tournamentResultsTable = '''
CREATE TABLE IF NOT EXISTS tournament_results (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  tournament_id TEXT NOT NULL,
  username TEXT NOT NULL,
  score INTEGER NOT NULL,
  rank INTEGER NOT NULL,
  recorded_at TEXT NOT NULL,
  FOREIGN KEY (username) REFERENCES students (username)
);''';
}

/// Unified database repository for ThinkChampion.
///
/// Uses an in-memory store out of the box so the app runs cleanly without
/// native plugin setup. Swap the backing maps for `sqflite`, Firebase, or
/// Supabase with `flutter_secure_storage` for production persistence.
class DatabaseService {
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();

  final Map<String, StudentRecord> _students = {};
  final List<Map<String, dynamic>> _progress = [];
  final Map<String, Set<String>> _achievements = {};
  final List<TournamentResultRecord> _tournamentResults = [];

  /// Lightweight salted encoding helper. Replace with bcrypt/Argon2 on a
  /// production backend server.
  String hashPassword(String rawPassword) {
    final salted = 'thinkchampion_salt_v1:$rawPassword';
    return base64Encode(utf8.encode(salted));
  }

  /// Registers a new student account securely. Returns false if username exists.
  Future<bool> registerStudent({
    required String name,
    required String username,
    required String password,
    String className = 'Grade 6A',
  }) async {
    final key = username.trim().toLowerCase();
    if (_students.containsKey(key)) return false;

    _students[key] = StudentRecord(
      name: name.trim(),
      username: key,
      passwordHash: hashPassword(password),
      className: className,
      createdAt: DateTime.now(),
    );
    return true;
  }

  /// Authenticates a student by username and password hash.
  Future<StudentRecord?> authenticateStudent({
    required String username,
    required String password,
  }) async {
    final key = username.trim().toLowerCase();
    final record = _students[key];
    if (record == null) return null;
    if (record.passwordHash != hashPassword(password)) return null;
    return record;
  }

  /// Stores a completed puzzle entry and score.
  Future<void> savePuzzleProgress({
    required String username,
    required String game,
    required String difficulty,
    required int points,
  }) async {
    _progress.add({
      'username': username.trim().toLowerCase(),
      'game': game,
      'difficulty': difficulty,
      'points': points,
      'completed_at': DateTime.now().toIso8601String(),
    });
  }

  /// Records an unlocked achievement badge.
  Future<void> unlockAchievement({
    required String username,
    required String badgeTitle,
  }) async {
    final key = username.trim().toLowerCase();
    _achievements.putIfAbsent(key, () => <String>{}).add(badgeTitle);
  }

  /// Stores a student's tournament result.
  Future<void> saveTournamentResult(TournamentResultRecord result) async {
    _tournamentResults.add(result);
  }

  List<Map<String, dynamic>> getProgressFor(String username) {
    final key = username.trim().toLowerCase();
    return _progress.where((row) => row['username'] == key).toList();
  }

  Set<String> getAchievementsFor(String username) {
    final key = username.trim().toLowerCase();
    return Set.unmodifiable(_achievements[key] ?? <String>{});
  }

  List<TournamentResultRecord> getTournamentResults(String tournamentId) {
    return _tournamentResults
        .where((r) => r.tournamentId == tournamentId)
        .toList();
  }
}
