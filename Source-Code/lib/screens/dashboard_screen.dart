import 'package:flutter/material.dart';

import '../core/score_manager.dart';
import '../theme/app_theme.dart';
import '../widgets/cards/feature_card.dart';
import '../widgets/common/section_header.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    this.studentName = 'Alex the Explorer',
  });

  final String studentName;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: scoreManager,
      builder: (context, _) {
        final totalPoints = scoreManager.totalPoints;
        final completedPuzzles = scoreManager.completedPuzzles;
        final currentLevel = scoreManager.currentLevel;
        final levelProgress = scoreManager.levelProgress;

        return Scaffold(
      appBar: AppBar(title: const Text('Student Dashboard')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Student Header Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryBlue, AppTheme.softPurple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundColor: AppTheme.sunnyYellow,
                        child: Text('🚀', style: TextStyle(fontSize: 28)),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              studentName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            Text(
                              'Level $currentLevel Champion',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Progress to Level ${currentLevel + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${(levelProgress * 100).round()}%',
                        style: const TextStyle(
                          color: AppTheme.sunnyYellow,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: levelProgress,
                      minHeight: 10,
                      backgroundColor: Colors.white.withValues(alpha: 0.25),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.sunnyYellow,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Stats Row: Total Points, Completed Puzzles, Current Level
            Row(
              children: [
                _MetricCard(
                  label: 'Total Points',
                  value: '$totalPoints',
                  icon: Icons.bolt_rounded,
                  color: AppTheme.mintGreen,
                ),
                const SizedBox(width: 12),
                _MetricCard(
                  label: 'Puzzles Done',
                  value: '$completedPuzzles',
                  icon: Icons.extension_rounded,
                  color: AppTheme.coralOrange,
                ),
                const SizedBox(width: 12),
                _MetricCard(
                  label: 'Level',
                  value: 'Lv $currentLevel',
                  icon: Icons.emoji_events_rounded,
                  color: AppTheme.sunnyYellow,
                ),
              ],
            ),
            const SizedBox(height: 26),

            // Learning Progress by Difficulty
            const SectionHeader(title: 'Learning Progress'),
            const SizedBox(height: 12),
            Row(
              children: [
                _MetricCard(
                  label: 'Easy Done',
                  value: '${scoreManager.completedByDifficulty['Easy'] ?? 0}',
                  icon: Icons.sentiment_satisfied_rounded,
                  color: AppTheme.mintGreen,
                ),
                const SizedBox(width: 12),
                _MetricCard(
                  label: 'Medium Done',
                  value: '${scoreManager.completedByDifficulty['Medium'] ?? 0}',
                  icon: Icons.trending_up_rounded,
                  color: AppTheme.sunnyYellow,
                ),
                const SizedBox(width: 12),
                _MetricCard(
                  label: 'Hard Done',
                  value: '${scoreManager.completedByDifficulty['Hard'] ?? 0}',
                  icon: Icons.local_fire_department_rounded,
                  color: AppTheme.coralOrange,
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (scoreManager.history.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Complete a puzzle to see your recent scores and progress here!',
                  style: textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              )
            else
              ...scoreManager.history.take(5).map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    entry.game,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 15,
                                      color: AppTheme.textDark,
                                    ),
                                  ),
                                  Text(
                                    'Level: ${entry.difficulty}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppTheme.textMuted,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    AppTheme.mintGreen.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                '+${entry.points} XP',
                                style: const TextStyle(
                                  color: AppTheme.mintGreen,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
            const SizedBox(height: 24),

            // Achievements
            const SectionHeader(title: 'Achievements & Badges'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: scoreManager.badges
                  .map(
                    (badge) => _AchievementChip(
                      emoji: badge.unlocked ? badge.emoji : '🔒',
                      label: badge.title,
                      unlocked: badge.unlocked,
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 26),

            // Available Games
            Text('Available Games', style: textTheme.titleLarge),
            const SizedBox(height: 12),
            const FeatureCard(
              title: 'Logic Maze',
              subtitle: 'Find the smartest path • +40 XP',
              icon: Icons.psychology_rounded,
              color: AppTheme.softPurple,
              badgeText: 'PLAY',
            ),
            const SizedBox(height: 12),
            const FeatureCard(
              title: 'Math Sprint',
              subtitle: 'Beat the clock with sums • +50 XP',
              icon: Icons.calculate_rounded,
              color: AppTheme.mintGreen,
              badgeText: 'HOT',
            ),
            const SizedBox(height: 12),
            const FeatureCard(
              title: 'Memory Match',
              subtitle: 'Pair the hidden icons • +35 XP',
              icon: Icons.grid_view_rounded,
              color: AppTheme.primaryBlue,
              badgeText: 'NEW',
            ),
          ],
        ),
      ),
    );
      },
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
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
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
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
      },
    );
  }
}

class _AchievementChip extends StatelessWidget {
  const _AchievementChip({
    required this.emoji,
    required this.label,
    this.unlocked = true,
  });

  final String emoji;
  final String label;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: unlocked ? Colors.white : const Color(0xFFE2E8F0),
        borderRadius: BorderRadius.circular(18),
        border: unlocked
            ? Border.all(
                color: AppTheme.sunnyYellow.withValues(alpha: 0.7),
                width: 1.5,
              )
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: unlocked ? AppTheme.textDark : AppTheme.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
