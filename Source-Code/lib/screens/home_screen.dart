import 'package:flutter/material.dart';

import '../core/age_group.dart';
import '../core/app_constants.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import '../widgets/common/age_group_selector.dart';
import '../widgets/common/section_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onNavigate});

  final ValueChanged<int>? onNavigate;

  static const _categories = <_PuzzleCategory>[
    _PuzzleCategory(
      title: 'Logic',
      count: '12 Puzzles',
      icon: Icons.psychology_rounded,
      color: AppTheme.softPurple,
    ),
    _PuzzleCategory(
      title: 'Math',
      count: '15 Puzzles',
      icon: Icons.calculate_rounded,
      color: AppTheme.mintGreen,
    ),
    _PuzzleCategory(
      title: 'Words',
      count: '10 Puzzles',
      icon: Icons.menu_book_rounded,
      color: AppTheme.coralOrange,
    ),
    _PuzzleCategory(
      title: 'Memory',
      count: '8 Puzzles',
      icon: Icons.grid_view_rounded,
      color: AppTheme.primaryBlue,
    ),
    _PuzzleCategory(
      title: 'Riddles',
      count: '14 Puzzles',
      icon: Icons.lightbulb_rounded,
      color: AppTheme.sunnyYellow,
    ),
    _PuzzleCategory(
      title: 'Patterns',
      count: '9 Puzzles',
      icon: Icons.extension_rounded,
      color: Color(0xFFEC4899),
    ),
  ];

  void _showNavigationMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Menu',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              _MenuTile(
                icon: Icons.home_rounded,
                label: 'Home',
                color: AppTheme.primaryBlue,
                onTap: () {
                  Navigator.pop(context);
                  onNavigate?.call(0);
                },
              ),
              _MenuTile(
                icon: Icons.menu_book_rounded,
                label: 'Learn Zone',
                color: AppTheme.mintGreen,
                onTap: () {
                  Navigator.pop(context);
                  onNavigate?.call(1);
                },
              ),
              _MenuTile(
                icon: Icons.sports_esports_rounded,
                label: 'Play & Quizzes',
                color: AppTheme.coralOrange,
                onTap: () {
                  Navigator.pop(context);
                  onNavigate?.call(2);
                },
              ),
              _MenuTile(
                icon: Icons.person_rounded,
                label: 'My Profile & Badges',
                color: AppTheme.softPurple,
                onTap: () {
                  Navigator.pop(context);
                  onNavigate?.call(3);
                },
              ),
              const Divider(height: 16),
              _MenuTile(
                icon: Icons.dashboard_rounded,
                label: 'Student Dashboard',
                color: AppTheme.primaryBlue,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRoutes.dashboard);
                },
              ),
              _MenuTile(
                icon: Icons.today_rounded,
                label: 'Daily Puzzle',
                color: AppTheme.sunnyYellow,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRoutes.daily);
                },
              ),
              _MenuTile(
                icon: Icons.emoji_events_rounded,
                label: 'Class Tournaments',
                color: AppTheme.coralOrange,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRoutes.tournament);
                },
              ),
              _MenuTile(
                icon: Icons.school_rounded,
                label: 'Teacher Dashboard',
                color: AppTheme.mintGreen,
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRoutes.teacher);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Top bar: ThinkChampion Logo + Navigation Menu button
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.primaryBlue, AppTheme.softPurple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.25),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.emoji_events_rounded,
                  color: AppTheme.sunnyYellow,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppConstants.appName,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.textDark,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const Text(
                      AppConstants.appTagline,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                child: IconButton(
                  tooltip: 'Navigation Menu',
                  onPressed: () => _showNavigationMenu(context),
                  icon: const Icon(
                    Icons.menu_rounded,
                    color: AppTheme.textDark,
                    size: 28,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Welcome message + Start Playing CTA banner
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryBlue, AppTheme.softPurple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryBlue.withValues(alpha: 0.28),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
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
                    'Welcome, Champion! 👋',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Ready to train your\nbrain and have fun?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Solve exciting puzzles, earn shiny badges, and become a ThinkChampion!',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.92),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: () => onNavigate?.call(2),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.sunnyYellow,
                    foregroundColor: AppTheme.textDark,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  icon: const Icon(Icons.play_arrow_rounded, size: 28),
                  label: const Text(
                    'Start Playing',
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),

          // Puzzle Categories
          SectionHeader(
            title: 'Choose Your Age Group',
          ),
          const SizedBox(height: 10),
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
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: group.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      '${group.title}: ${group.instruction}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: group.color,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 22),

          SectionHeader(
            title: 'Puzzle Categories',
            actionLabel: 'View all',
            onActionTap: () => onNavigate?.call(2),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 1.2,
            ),
            itemBuilder: (context, index) {
              final category = _categories[index];
              return _CategoryCard(
                category: category,
                onTap: () => onNavigate?.call(2),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PuzzleCategory {
  const _PuzzleCategory({
    required this.title,
    required this.count,
    required this.icon,
    required this.color,
  });

  final String title;
  final String count;
  final IconData icon;
  final Color color;
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.onTap,
  });

  final _PuzzleCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: category.color.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: category.color,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(category.icon, color: Colors.white, size: 26),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textDark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    category.count,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      leading: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: color),
      ),
      title: Text(
        label,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 16,
          color: AppTheme.textDark,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
    );
  }
}
