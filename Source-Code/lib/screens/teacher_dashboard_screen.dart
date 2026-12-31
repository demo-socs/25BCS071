import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/common/section_header.dart';

class TeacherDashboardScreen extends StatelessWidget {
  const TeacherDashboardScreen({super.key});

  static const List<_StudentRow> _students = [
    _StudentRow('Maya R.', 'Grade 6A', 22, 320, true),
    _StudentRow('Leo K.', 'Grade 6A', 18, 260, true),
    _StudentRow('Sam P.', 'Grade 6B', 14, 180, true),
    _StudentRow('Ananya S.', 'Grade 6B', 11, 150, false),
  ];

  static const List<_TopicMetric> _topics = [
    _TopicMetric('Sudoku Challenge', 0.78, AppTheme.primaryBlue),
    _TopicMetric('Pattern Puzzles', 0.85, AppTheme.mintGreen),
    _TopicMetric('Fun Riddles', 0.72, AppTheme.softPurple),
    _TopicMetric('Maze Adventure', 0.64, AppTheme.coralOrange),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Teacher Dashboard')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Header Banner
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryBlue, AppTheme.mintGreen],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Class Overview',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Track participation, puzzle completion, and class progress.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Key Metrics Row
            const Row(
              children: [
                _StatCard(
                  label: 'Active Students',
                  value: '3/4',
                  icon: Icons.groups_rounded,
                  color: AppTheme.primaryBlue,
                ),
                SizedBox(width: 10),
                _StatCard(
                  label: 'Puzzles Done',
                  value: '65',
                  icon: Icons.check_circle_rounded,
                  color: AppTheme.mintGreen,
                ),
                SizedBox(width: 10),
                _StatCard(
                  label: 'Avg Score',
                  value: '228 XP',
                  icon: Icons.analytics_rounded,
                  color: AppTheme.softPurple,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Class Performance by Game
            const SectionHeader(title: 'Class Performance'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: _topics.map((topic) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              topic.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: AppTheme.textDark,
                              ),
                            ),
                            Text(
                              '${(topic.completion * 100).round()}%',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                                color: topic.color,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: topic.completion,
                            minHeight: 8,
                            backgroundColor: topic.color.withValues(alpha: 0.14),
                            valueColor:
                                AlwaysStoppedAnimation<Color>(topic.color),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),

            // Student Participation List
            const SectionHeader(title: 'Student Participation'),
            const SizedBox(height: 12),
            ..._students.map(
              (s) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: s.active
                            ? AppTheme.mintGreen.withValues(alpha: 0.16)
                            : const Color(0xFFE2E8F0),
                        child: Icon(
                          Icons.person_rounded,
                          color:
                              s.active ? AppTheme.mintGreen : AppTheme.textMuted,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                                color: AppTheme.textDark,
                              ),
                            ),
                            Text(
                              '${s.className} • ${s.puzzlesDone} puzzles',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${s.points} XP',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppTheme.textDark,
                            ),
                          ),
                          Text(
                            s.active ? 'Active' : 'Needs Check-in',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: s.active
                                  ? AppTheme.mintGreen
                                  : AppTheme.coralOrange,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: AppTheme.textDark,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppTheme.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StudentRow {
  const _StudentRow(
    this.name,
    this.className,
    this.puzzlesDone,
    this.points,
    this.active,
  );

  final String name;
  final String className;
  final int puzzlesDone;
  final int points;
  final bool active;
}

class _TopicMetric {
  const _TopicMetric(this.name, this.completion, this.color);

  final String name;
  final double completion;
  final Color color;
}
