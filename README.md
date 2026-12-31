# ThinkChampion

> **Platform:** Flutter (Mobile, Tablet & Web)  
> **Age Groups:** 8–10 (Junior Explorers), 11–13 (Smart Thinkers), 14–15 (Master Challengers)  
> **Repository:** https://github.com/demo-socs/25BCS071.git  
> **Status:** Production Ready (`v1.0.0`)

---

## Description

ThinkChampion is a colorful, modern, and child-friendly learning and puzzle app designed for students aged 8–15. It combines fun brain games with instant feedback, strategy hints, age-appropriate difficulty scaling, XP rewards, unlockable badges, daily challenges, and class-based tournaments.

---

## Key Features

- **Home & Navigation:** ThinkChampion logo, welcome banner, Start Playing button, puzzle categories, age-group selector (`8–10`, `11–13`, `14–15`), and responsive navigation (`NavigationBar` on mobile, `NavigationRail` on tablet/desktop).
- **Student Authentication:** Registration and Login pages with form validation (`name`, `username`, `password`) and password visibility toggle.
- **Four Interactive Puzzle Games:**
  - **Sudoku Challenge:** `4×4` Easy/Medium and `9×9` Hard modes with automatic checking, strategy hints, and XP rewards.
  - **Pattern Puzzles:** Number, shape, and color sequences across Easy, Medium, and Hard levels.
  - **Fun Riddles:** Age-appropriate multiple-choice riddles with optional hints and instant guidance.
  - **Maze Adventure:** `5×5`, `6×6`, and `7×7` obstacle mazes with move counter and finish detection.
- **Hints & Auto-Check:** Every puzzle includes a strategy hint button that guides thinking without immediately revealing the answer.
- **Scoring & Progress Tracking:** Shared `ScoreManager` awards XP, tracks completed puzzles by difficulty (`Easy`, `Medium`, `Hard`), and updates the Student Dashboard live.
- **Achievement Badges:** Unlockable **Puzzle Starter**, **Logic Master**, **Sudoku Star**, and **Maze Explorer** badges.
- **Daily Puzzle:** One rotating challenge per day with `+50 XP` bonus points.
- **Class Tournaments & Leaderboard:** Friendly class-based competitions with live student rankings (position, name, class, XP).
- **Teacher Dashboard:** View active student participation, puzzles completed, average score, and class performance bars.
- **Database Service:** `DatabaseService` and SQL schema (`students`, `puzzle_progress`, `achievements`, `tournament_results`) ready for `sqflite`, Firebase, or Supabase.

---

## Project Structure

```text
Source-Code/
├── assets/
│   ├── fonts/
│   ├── icons/
│   └── images/
├── lib/
│   ├── core/
│   │   ├── age_group.dart
│   │   ├── app_constants.dart
│   │   └── score_manager.dart
│   ├── routes/
│   │   └── app_routes.dart
│   ├── screens/
│   │   ├── daily_puzzle_screen.dart
│   │   ├── dashboard_screen.dart
│   │   ├── home_screen.dart
│   │   ├── learn_screen.dart
│   │   ├── login_screen.dart
│   │   ├── maze_screen.dart
│   │   ├── pattern_puzzle_screen.dart
│   │   ├── play_screen.dart
│   │   ├── profile_screen.dart
│   │   ├── register_screen.dart
│   │   ├── riddles_screen.dart
│   │   ├── sudoku_screen.dart
│   │   ├── teacher_dashboard_screen.dart
│   │   └── tournament_screen.dart
│   ├── services/
│   │   └── database_service.dart
│   ├── theme/
│   │   └── app_theme.dart
│   ├── widgets/
│   │   ├── cards/feature_card.dart
│   │   └── common/
│   │       ├── age_group_selector.dart
│   │       ├── difficulty_selector.dart
│   │       └── section_header.dart
│   ├── app.dart
│   └── main.dart
└── pubspec.yaml
```

---

## Deployment Instructions

### 1. Clone & Install Dependencies
```bash
git clone https://github.com/demo-socs/25BCS071.git
cd 25BCS071/Source-Code
flutter pub get
```

### 2. Verify Code Quality
```bash
flutter analyze
flutter test
```

### 3. Build for Production

#### Android APK
```bash
flutter build apk --release
```
Output: `Source-Code/build/app/outputs/flutter-apk/app-release.apk`

#### Web (Static Hosting: Firebase / Netlify / Vercel / GitHub Pages)
```bash
flutter build web --release
```
Deploy the generated `Source-Code/build/web/` folder.

#### Desktop (Windows / macOS / Linux)
```bash
flutter build windows --release
```
