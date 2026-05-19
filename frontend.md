# FitFlow Frontend Documentation

## Design System
- **Fonts:** Syne (headings, 700/800) · DM Sans (body, 300/400/500)
- **Colors:** Primary `#1D9E75` · Accent `#534AB7` · Amber `#EF9F27` · Coral `#D85A30` · BgDark `#0F1117` · Card `#1A1D26`
- **Radius:** Cards 16px · Inner elements 10–12px
- **Padding:** 20px horizontal · 20px vertical for screens
- **Theme:** Dark mode default, light mode ready via `AppTheme.light`

## State Management
- Riverpod (`ProviderScope` at root)
- Per-screen state: `StatefulWidget` or `ConsumerStatefulWidget`

## Screens

### Splash — `lib/presentation/screens/onboarding/splash_screen.dart` — `/`
- Logo + name fade-in animation (900ms)
- Auto-navigates to `/onboarding` after 2s

### Onboarding — `lib/presentation/screens/onboarding/onboarding_screen.dart` — `/onboarding`
- 3-page PageView with animated dot indicator
- Skip button → `/permissions`

### Permissions — `lib/presentation/screens/onboarding/permissions_screen.dart` — `/permissions`
- Requests Camera, Microphone, Notifications in one call
- Denied → direct to system settings via `openAppSettings()`

### Login — `lib/presentation/screens/onboarding/login_screen.dart` — `/login`
- Mock auth — tapping Sign In goes to `/home`

### Signup — `lib/presentation/screens/onboarding/signup_screen.dart` — `/signup`
- Mock auth — tapping Create Account goes to `/home`

### Home — `lib/presentation/screens/home/home_screen.dart` — `/home`
- Header with greeting + settings icon
- Streak row (3 stat chips)
- AI Trainer card (green gradient, navigates to `/ai-trainer`)
- Micro-challenge card
- Quick actions 2×2 grid → Workouts, Nutrition, Wellness, Progress
- Bottom navigation bar (5 tabs)

### AI Trainer — `lib/presentation/screens/ai_trainer/ai_trainer_screen.dart` — `/ai-trainer`
- Full implementation: live camera, ML Kit pose detection, SkeletonPainter overlay
- TFLiteModelService wired — 30-frame rolling buffer, 152-feature engineering, live inference
- Rep counter (angle-transition triggered), form score badge, Aria voice feedback panel
- Ghost Mode toggle — best-rep skeleton overlay rendered in SkeletonPainter
- Session ends → SessionSummaryScreen

### Workouts — `lib/presentation/screens/workouts/workouts_screen.dart` — `/workouts`
- Horizontal category filter chips
- Exercise list from hardcoded data (will be JSON-driven)
- Tapping exercise → `/ai-trainer`

### Nutrition — `lib/presentation/screens/nutrition/nutrition_screen.dart` — `/nutrition`
- Calorie ring (CircularProgressIndicator)
- Macro breakdown (protein, carbs, fat)
- Water tracker
- Meal log cards

### Wellness — `lib/presentation/screens/wellness/wellness_screen.dart` — `/wellness`
- Mood emoji check-in (1–5 scale)
- Sleep log card
- Breathing exercise + guided meditation tiles

### Progress — `lib/presentation/screens/progress/progress_screen.dart` — `/progress`
- fl_chart line chart (form score 7-day trend)
- Posture heatmap card (joint dots colored by accuracy)
- Session history list

### Settings — `lib/presentation/screens/settings/settings_screen.dart` — `/settings`
- Profile header
- Preferences (units, dark mode, notifications)
- Account (edit profile, change password)
- Sign out

## Widgets (Phase 3+)
- `camera_view.dart` — full-screen camera with CustomPainter overlay
- `skeleton_painter.dart` — color-coded joint dots + limb lines + angle arcs
- `angle_indicator.dart` — per-joint angle arc label
- `progress_chart.dart` — reusable fl_chart wrapper
