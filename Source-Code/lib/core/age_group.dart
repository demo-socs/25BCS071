import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/common/difficulty_selector.dart';

enum AgeGroup { age8to10, age11to13, age14to15 }

extension AgeGroupX on AgeGroup {
  String get label {
    switch (this) {
      case AgeGroup.age8to10:
        return '8–10';
      case AgeGroup.age11to13:
        return '11–13';
      case AgeGroup.age14to15:
        return '14–15';
    }
  }

  String get title {
    switch (this) {
      case AgeGroup.age8to10:
        return 'Junior Explorers';
      case AgeGroup.age11to13:
        return 'Smart Thinkers';
      case AgeGroup.age14to15:
        return 'Master Challengers';
    }
  }

  String get instruction {
    switch (this) {
      case AgeGroup.age8to10:
        return 'Start with simple 4×4 grids, fun shapes, easy riddles, and a 5×5 maze!';
      case AgeGroup.age11to13:
        return 'Level up with trickier sequences, clever riddles, and a 6×6 maze!';
      case AgeGroup.age14to15:
        return 'Take on 9×9 Sudoku, doubling patterns, brainy riddles, and a 7×7 maze!';
    }
  }

  DifficultyLevel get defaultDifficulty {
    switch (this) {
      case AgeGroup.age8to10:
        return DifficultyLevel.easy;
      case AgeGroup.age11to13:
        return DifficultyLevel.medium;
      case AgeGroup.age14to15:
        return DifficultyLevel.hard;
    }
  }

  Color get color {
    switch (this) {
      case AgeGroup.age8to10:
        return AppTheme.mintGreen;
      case AgeGroup.age11to13:
        return AppTheme.primaryBlue;
      case AgeGroup.age14to15:
        return AppTheme.softPurple;
    }
  }
}

/// Shared notifier tracking the active student age group.
final ValueNotifier<AgeGroup> selectedAgeGroup =
    ValueNotifier<AgeGroup>(AgeGroup.age8to10);
