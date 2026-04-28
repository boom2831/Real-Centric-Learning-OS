# Real-Centric Learning OS

A Flutter application that bridges real-world problems with structured learning, built with a liquid glass UI and solid UX.

---

## Overview

Real-Centric Learning OS is an educational platform that connects students to real-world impact through concept learning, problem exploration, and solution building. The app features a stunning liquid glass UI powered by the `liquid_glass_renderer` package, running on Flutter's Impeller rendering engine.

---

## Screenshots

> Home · Learn · Concept Detail · Impact · Problem Space · Solution · Profile

---

## Features

- **Liquid Glass UI** — All cards, buttons, and the navigation bar use real-time glass refraction via `liquid_glass_renderer`
- **Animated Mascot** — Bouncing interactive cat mascot on the home screen
- **Home Screen** — Greeting, progress tracker, weekly reality card, continue learning section
- **Learn Screen** — Browse concepts with progress rings and start buttons
- **Concept Detail** — Full content, "How it works" image, and interactive 5-question quiz with A/B/C/D options and instant feedback
- **Weekly Reality** — Case study card with video placeholder and "Why does this matter?" section
- **Impact Screen** — Real-world problems with chromatic orange-purple glass cards
- **Problem Space** — Description + collapsible solutions list per problem
- **Solution Screen** — Full solution detail with constraints, projected impact metrics grid, and GitHub link
- **Profile Screen** — User info, overall impact score with progress bar, stats grid, and line chart
- **Notification Panel** — Slide-down overlay with swipe-to-dismiss and clear-all
- **Floating Nav Bar** — Liquid glass pill bar with a glass `+` center button

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter 3.x (Dart) |
| Rendering | Impeller (required) |
| Glass Effects | `liquid_glass_renderer ^0.2.0-dev.4` |
| Fonts | `google_fonts` — Shantell Sans + Poppins |
| Navigation | Flutter Navigator 2.0 (push/pop) |
| Charts | Custom `CustomPainter` line chart |
| Links | `url_launcher` |

---

## Project Structure

```
lib/
├── main.dart                        # App entry point
├── theme/
│   └── app_theme.dart               # Colors, AppTextStyles, AppTheme
├── screens/
│   ├── main_scaffold.dart           # Root scaffold + floating nav bar routing
│   ├── home_screen.dart             # Home page
│   ├── learn_screen.dart            # Learn tab
│   ├── concept_detail_screen.dart   # Concept content + quiz
│   ├── weekly_reality_screen.dart   # Case study detail
│   ├── impact_screen.dart           # Impact problems list
│   ├── problem_space_screen.dart    # Problem description + solutions
│   ├── solution_screen.dart         # Solution detail + metrics
│   └── profile_screen.dart          # User profile + stats + chart
└── widgets/
    ├── floating_nav_bar.dart        # Liquid glass floating nav bar
    ├── liquid_glass_card.dart       # Reusable LiquidGlass card wrapper
    ├── circular_progress_widget.dart # Arc progress ring with label
    └── notification_overlay.dart    # Slide-down notification panel

assets/
└── images/
    ├── background.jpg               # App background
    ├── mascot_home.png              # Animated home mascot
    ├── photosynthesis.jpg           # Concept thumbnail
    └── solar_bg.png                 # Reality card background
```

---

## Getting Started

### Prerequisites

- Flutter SDK `^3.11.0`
- Android SDK with NDK (auto-downloaded on first build)
- Android emulator or physical device with **Impeller support**

> ⚠️ This app requires **Impeller** renderer. It will not render correctly on Skia (web, Windows, Linux).

### Installation

```bash
# Clone the repo
git clone https://github.com/boom2831/Real-Centric-Learning-OS.git
cd Real-Centric-Learning-OS

# Install dependencies
flutter pub get

# Run on Android (Impeller enabled via AndroidManifest.xml)
flutter run -d <device_id>
```

### Build Release APK

```bash
flutter build apk --release
```

APK output: `build/app/outputs/flutter-apk/app-release.apk`

Impeller is permanently enabled in `android/app/src/main/AndroidManifest.xml`:

```xml
<meta-data
    android:name="io.flutter.embedding.android.EnableImpeller"
    android:value="true" />
```

---

## Navigation Flow

```
MainScaffold (FloatingNavBar)
├── [0] HomeScreen
│   ├── → WeeklyRealityScreen  (View Case Study / This Week in Reality card)
│   └── → NotificationOverlay  (Bell icon)
├── [1] LearnScreen
│   └── → ConceptDetailScreen  (tap any concept card)
├── [2] Lab (placeholder)
├── [3] ImpactScreen
│   └── → ProblemSpaceScreen   (tap any impact card)
│       └── → SolutionScreen   (tap any solution pill)
└── [4] ProfileScreen
```

---

## Key Design Decisions

### Liquid Glass Architecture
All `LiquidGlass` widgets require a parent `LiquidGlassLayer`. To prevent the layer from blocking scroll gestures, the pattern used throughout is:

```dart
Stack(
  children: [
    // 1. Background content
    Positioned.fill(child: backgroundImage),

    // 2. Glass layer — purely visual, passes all touches through
    IgnorePointer(
      child: LiquidGlassLayer(
        settings: LiquidGlassSettings(...),
        child: SizedBox.expand(),
      ),
    ),

    // 3. Scrollable content — fully interactive
    SafeArea(
      child: SingleChildScrollView(...),
    ),
  ],
)
```

### Typography
- **Headings** — Shantell Sans SemiBold (`w600`) via `AppTextStyles.heading()`
- **Body** — Shantell Sans Regular/Medium
- **UI labels** — Poppins

### Colors
Defined in `AppColors` (`lib/theme/app_theme.dart`):
- Primary accent: `#7B5EA7` (purple)
- Background gradient: `#8ECAE6` → `#D6EFFC` (sky blue)
- Chromatic effects: `#F67F00` (orange) + `#CC00FF` (purple)

---

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  google_fonts: ^6.2.1
  flutter_svg: ^2.0.10+1
  liquid_glass_renderer: ^0.2.0-dev.4
  url_launcher: ^6.3.1
```

---

## Known Limitations

- `liquid_glass_renderer` is experimental (`0.2.0-dev.4`) — not production-ready for all devices
- Liquid glass only works on **Impeller** — web, Windows, and Linux are unsupported
- Memory spikes may occur when animating glass shapes (Flutter bug [#138627](https://github.com/flutter/flutter/issues/138627))
- Video placeholder in Weekly Reality screen is not yet implemented

---

## Roadmap

- [ ] Lab screen — experiment builder
- [ ] Real video integration in Weekly Reality
- [ ] User authentication + persistent profile data
- [ ] More concepts in Learn screen
- [ ] Push notifications
- [ ] iOS support

---

## License

MIT License — see [LICENSE](LICENSE) for details.
