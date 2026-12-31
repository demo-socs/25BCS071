import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

enum DifficultyLevel { easy, medium, hard }

extension DifficultyLevelX on DifficultyLevel {
  String get label {
    switch (this) {
      case DifficultyLevel.easy:
        return 'Easy';
      case DifficultyLevel.medium:
        return 'Medium';
      case DifficultyLevel.hard:
        return 'Hard';
    }
  }

  Color get color {
    switch (this) {
      case DifficultyLevel.easy:
        return AppTheme.mintGreen;
      case DifficultyLevel.medium:
        return AppTheme.sunnyYellow;
      case DifficultyLevel.hard:
        return AppTheme.coralOrange;
    }
  }
}

/// Reusable Easy / Medium / Hard selector bar for puzzles.
class DifficultySelector extends StatelessWidget {
  const DifficultySelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final DifficultyLevel selected;
  final ValueChanged<DifficultyLevel> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: DifficultyLevel.values.map((level) {
        final isSelected = level == selected;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Material(
              color: isSelected ? level.color : Colors.white,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                onTap: () => onChanged(level),
                borderRadius: BorderRadius.circular(14),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Center(
                    child: Text(
                      level.label,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                        color: isSelected ? Colors.white : AppTheme.textDark,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
