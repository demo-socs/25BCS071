import 'package:flutter/material.dart';

import '../../core/age_group.dart';
import '../../theme/app_theme.dart';

/// Reusable selector allowing students to pick their age group (8–10, 11–13, 14–15).
class AgeGroupSelector extends StatelessWidget {
  const AgeGroupSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final AgeGroup selected;
  final ValueChanged<AgeGroup> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: AgeGroup.values.map((group) {
        final isSelected = group == selected;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Material(
              color: isSelected ? group.color : Colors.white,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                onTap: () => onChanged(group),
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    children: [
                      Text(
                        'Ages ${group.label}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: isSelected ? Colors.white : AppTheme.textDark,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        group.defaultDifficulty.label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? Colors.white.withValues(alpha: 0.9)
                              : AppTheme.textMuted,
                        ),
                      ),
                    ],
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
