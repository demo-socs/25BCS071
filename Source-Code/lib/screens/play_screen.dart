import 'package:flutter/material.dart';

import '../core/age_group.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import '../widgets/common/age_group_selector.dart';

class PlayScreen extends StatelessWidget {
  const PlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Play & Quiz',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            'Pick a game, solve puzzles, and earn XP!',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          ValueListenableBuilder<AgeGroup>(
            valueListenable: selectedAgeGroup,
            builder: (context, group, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AgeGroupSelector(
                    selected: group,
                    onChanged: (next) => selectedAgeGroup.value = next,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Recommended (${group.title}): ${group.instruction}',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: group.color,
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 18),
          _GameCard(
            title: 'Sudoku Challenge',
            description:
                'Fill the number grid in 4×4 beginner or 9×9 advanced mode and check your answer!',
            tag: '4×4 & 9×9',
            icon: Icons.grid_on_rounded,
            color: AppTheme.primaryBlue,
            onPlay: () => Navigator.pushNamed(context, AppRoutes.sudoku),
          ),
          const SizedBox(height: 14),
          _GameCard(
            title: 'Pattern Puzzles',
            description:
                'Spot the missing number, shape, or color to complete fun sequences.',
            tag: '+10 XP each',
            icon: Icons.extension_rounded,
            color: AppTheme.mintGreen,
            onPlay: () => Navigator.pushNamed(context, AppRoutes.patterns),
          ),
          const SizedBox(height: 14),
          _GameCard(
            title: 'Fun Riddles',
            description:
                'Read clever brain teasers, pick the right choice, and use hints anytime!',
            tag: 'Multiple Choice',
            icon: Icons.lightbulb_rounded,
            color: AppTheme.softPurple,
            onPlay: () => Navigator.pushNamed(context, AppRoutes.riddles),
          ),
          const SizedBox(height: 14),
          _GameCard(
            title: 'Maze Adventure',
            description:
                'Guide your rocket from Start to Finish while dodging walls and obstacles.',
            tag: 'Action Puzzle',
            icon: Icons.route_rounded,
            color: AppTheme.coralOrange,
            onPlay: () => Navigator.pushNamed(context, AppRoutes.maze),
          ),
        ],
      ),
    );
  }
}

class _GameCard extends StatelessWidget {
  const _GameCard({
    required this.title,
    required this.description,
    required this.tag,
    required this.icon,
    required this.color,
    required this.onPlay,
  });

  final String title;
  final String description;
  final String tag;
  final IconData icon;
  final Color color;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.14),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(icon, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        tag,
                        style: TextStyle(
                          color: color,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textMuted,
                  fontSize: 14,
                ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onPlay,
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              icon: const Icon(Icons.play_arrow_rounded, size: 24),
              label: const Text(
                'Play',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
