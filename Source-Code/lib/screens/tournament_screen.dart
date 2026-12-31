import 'package:flutter/material.dart';

import '../core/score_manager.dart';
import '../theme/app_theme.dart';
import '../widgets/common/section_header.dart';

class TournamentScreen extends StatefulWidget {
  const TournamentScreen({super.key});

  @override
  State<TournamentScreen> createState() => _TournamentScreenState();
}

class _TournamentScreenState extends State<TournamentScreen> {
  static const List<_ClassTournament> _tournaments = [
    _ClassTournament(
      id: 'g4',
      name: 'Grade 4 Explorers Cup',
      game: '4×4 Sudoku & Shapes',
      participants: 24,
      bonusXp: 100,
      color: AppTheme.mintGreen,
    ),
    _ClassTournament(
      id: 'g6',
      name: 'Grade 6 Thinkers Clash',
      game: 'Pattern & Riddle Rush',
      participants: 30,
      bonusXp: 150,
      color: AppTheme.primaryBlue,
    ),
    _ClassTournament(
      id: 'g8',
      name: 'Grade 8 Champions League',
      game: '9×9 Sudoku & Maze',
      participants: 18,
      bonusXp: 200,
      color: AppTheme.softPurple,
    ),
  ];

  final Set<String> _joinedIds = {};

  void _toggleJoin(_ClassTournament tournament) {
    setState(() {
      if (_joinedIds.contains(tournament.id)) {
        _joinedIds.remove(tournament.id);
      } else {
        _joinedIds.add(tournament.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'You joined ${tournament.name}! Good luck, Champion! 🏆',
            ),
            backgroundColor: AppTheme.mintGreen,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Class Tournaments')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Friendly Banner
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
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '🏆 Friendly Class Cup',
                    style: TextStyle(
                      color: AppTheme.sunnyYellow,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Team up, solve puzzles,\nand cheer each other on!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            const SectionHeader(title: 'Active Competitions'),
            const SizedBox(height: 12),
            ..._tournaments.map((t) {
              final joined = _joinedIds.contains(t.id);
              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: t.color.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              Icons.emoji_events_rounded,
                              color: t.color,
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  t.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: AppTheme.textDark,
                                  ),
                                ),
                                Text(
                                  '${t.game} • ${t.participants} students',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  AppTheme.sunnyYellow.withValues(alpha: 0.25),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'Reward: +${t.bonusXp} XP',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.textDark,
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () => _toggleJoin(t),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  joined ? AppTheme.mintGreen : t.color,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: Text(
                              joined ? 'Joined ✓' : 'Join',
                              style:
                                  const TextStyle(fontWeight: FontWeight.w800),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 12),

            // Friendly Leaderboard
            const SectionHeader(title: 'Class Standings'),
            const SizedBox(height: 10),
            ListenableBuilder(
              listenable: scoreManager,
              builder: (context, _) {
                final leaders = [
                  _LeaderEntry('Maya R.', 320, '🥇'),
                  _LeaderEntry('Leo K.', 260, '🥈'),
                  _LeaderEntry('You', scoreManager.totalPoints, '⭐'),
                  _LeaderEntry('Sam P.', 180, '🥉'),
                ]..sort((a, b) => b.points.compareTo(a.points));

                return Column(
                  children: leaders.map((entry) {
                    final isYou = entry.name == 'You';
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isYou
                            ? AppTheme.primaryBlue.withValues(alpha: 0.12)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: [
                          Text(entry.badge, style: const TextStyle(fontSize: 20)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              entry.name,
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                                color: isYou
                                    ? AppTheme.primaryBlue
                                    : AppTheme.textDark,
                              ),
                            ),
                          ),
                          Text(
                            '${entry.points} XP',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppTheme.textDark,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ClassTournament {
  const _ClassTournament({
    required this.id,
    required this.name,
    required this.game,
    required this.participants,
    required this.bonusXp,
    required this.color,
  });

  final String id;
  final String name;
  final String game;
  final int participants;
  final int bonusXp;
  final Color color;
}

class _LeaderEntry {
  const _LeaderEntry(this.name, this.points, this.badge);

  final String name;
  final int points;
  final String badge;
}
