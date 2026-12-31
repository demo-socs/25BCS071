import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/cards/feature_card.dart';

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
            'Test your skills and win shiny badges!',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          const FeatureCard(
            title: 'Speed Quiz',
            subtitle: '5 quick questions • +50 XP',
            icon: Icons.timer_rounded,
            color: AppTheme.coralOrange,
            badgeText: 'HOT',
          ),
          const SizedBox(height: 12),
          const FeatureCard(
            title: 'Memory Match',
            subtitle: 'Flip cards and train your memory',
            icon: Icons.grid_view_rounded,
            color: AppTheme.softPurple,
            badgeText: 'FUN',
          ),
          const SizedBox(height: 12),
          const FeatureCard(
            title: 'Daily Riddle',
            subtitle: 'Solve today’s mystery puzzle',
            icon: Icons.lightbulb_rounded,
            color: AppTheme.sunnyYellow,
            badgeText: 'NEW',
          ),
        ],
      ),
    );
  }
}
