import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/cards/feature_card.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Learn Zone',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            'Pick a fun topic and level up!',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          const FeatureCard(
            title: 'Creative Coding',
            subtitle: 'Build cool logic step by step',
            icon: Icons.code_rounded,
            color: AppTheme.primaryBlue,
            badgeText: '3/5',
          ),
          const SizedBox(height: 12),
          const FeatureCard(
            title: 'Math Adventures',
            subtitle: 'Fractions, patterns & number tricks',
            icon: Icons.functions_rounded,
            color: AppTheme.mintGreen,
            badgeText: '4/6',
          ),
          const SizedBox(height: 12),
          const FeatureCard(
            title: 'Word Wizards',
            subtitle: 'Grow your vocabulary with stories',
            icon: Icons.menu_book_rounded,
            color: AppTheme.coralOrange,
            badgeText: '2/4',
          ),
          const SizedBox(height: 12),
          const FeatureCard(
            title: 'Science Lab',
            subtitle: 'Easy experiments & amazing facts',
            icon: Icons.science_rounded,
            color: AppTheme.softPurple,
            badgeText: '1/5',
          ),
        ],
      ),
    );
  }
}
