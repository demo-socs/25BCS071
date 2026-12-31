import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/cards/feature_card.dart';
import '../widgets/common/section_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onNavigate});

  final ValueChanged<int>? onNavigate;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Greeting header
          Row(
            children: [
              const CircleAvatar(
                radius: 26,
                backgroundColor: AppTheme.sunnyYellow,
                child: Text('🌟', style: TextStyle(fontSize: 26)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hi, Champion!', style: textTheme.headlineMedium),
                    Text(
                      'Ready for today’s adventure?',
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Hero banner card
          Container(
            padding: const EdgeInsets.all(22),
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
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'Daily Goal • 15 mins',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Keep your streak\ngoing strong!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => onNavigate?.call(1),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.sunnyYellow,
                    foregroundColor: AppTheme.textDark,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  icon: const Icon(Icons.rocket_launch_rounded),
                  label: const Text(
                    'Start Learning',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          // Quick stats row
          Row(
            children: [
              _StatPill(
                label: 'Streak',
                value: '5 Days',
                icon: Icons.local_fire_department_rounded,
                color: AppTheme.coralOrange,
              ),
              const SizedBox(width: 12),
              _StatPill(
                label: 'Points',
                value: '420 XP',
                icon: Icons.bolt_rounded,
                color: AppTheme.mintGreen,
              ),
            ],
          ),
          const SizedBox(height: 26),

          SectionHeader(
            title: 'Explore',
            actionLabel: 'See all',
            onActionTap: () => onNavigate?.call(1),
          ),
          const SizedBox(height: 12),
          FeatureCard(
            title: 'Brain Puzzles',
            subtitle: 'Fun logic games to boost your thinking',
            icon: Icons.extension_rounded,
            color: AppTheme.softPurple,
            badgeText: 'NEW',
            onTap: () => onNavigate?.call(2),
          ),
          const SizedBox(height: 12),
          FeatureCard(
            title: 'Science & Space',
            subtitle: 'Discover planets, stars, and cool facts',
            icon: Icons.public_rounded,
            color: AppTheme.primaryBlue,
            onTap: () => onNavigate?.call(1),
          ),
          const SizedBox(height: 12),
          FeatureCard(
            title: 'Math Quests',
            subtitle: 'Solve quick challenges and earn stars',
            icon: Icons.calculate_rounded,
            color: AppTheme.mintGreen,
            onTap: () => onNavigate?.call(1),
          ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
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
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                    color: AppTheme.textDark,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
