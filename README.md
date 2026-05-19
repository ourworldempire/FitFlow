# FitFlow

AI-powered fitness app with real-time posture analysis. The device camera becomes a personal trainer — analyzing body angles live, giving corrective feedback via voice and text, tracking improvement over time.

## How to Run

```bash
cd fitflow
flutter pub get
flutter run
```

For iOS physical device:
```bash
cd ios && pod install && cd ..
flutter run --release
```

## AI Model — Current Status

**v2 deployed (2026-05-18).** 20-class model at `assets/models/pose_classifier.tflite`.

| Metric | v1 (99 classes) | v2 (20 classes) | Target |
|---|---|---|---|
| Exercise accuracy (overall) | 78.2% | 83.4% | >90% |
| Core gym exercises | — | 87–92% | >90% |
| Form score MAE | 3.53/100 | 3.53/100 | <8 |
| Correction MAE | 0.01° | 0.02° | <5° |
| TFLite inference | 0.22 ms | 0.22 ms | <30 ms |
| Model size | 0.31 MB | 0.30 MB | <5 MB |

Core exercise accuracy: squat 90.6%, plank 91.8%, push_up 88.5%, deadlift 89.2%, lunge 87.2%, shoulder_press 86.1%.
Bottleneck: merged yoga catch-alls (backbend 67.8%, twisted_pose 50.9%, rest_pose 48.7%) — visually dissimilar poses in same label.
Fix for v3: split yoga groups into more specific classes or collect 500+ real-video clips per group.

## How to Retrain the Model

Requires Python 3.12 + venv at `C:\Users\Ritanjay\Desktop\Startups\AICoach\venv`.

```bash
cd C:\Users\Ritanjay\Desktop\Startups\AICoach
$env:PYTHONIOENCODING="utf-8"; $env:TF_ENABLE_ONEDNN_OPTS="0"
.\venv\Scripts\python.exe scripts\train.py --config configs\v1.yaml
.\venv\Scripts\python.exe scripts\evaluate.py
.\venv\Scripts\python.exe scripts\export_tflite.py --model checkpoints\best_model.keras --output outputs\pose_classifier.tflite --deploy
```

## How to Swap in a New Model

1. Copy new `pose_classifier.tflite` to `assets/models/`
2. Run `flutter pub run build_runner build`

Done. No code changes required.

## Folder Structure

```
fitflow/
├── lib/
│   ├── main.dart
│   ├── app.dart                    # MaterialApp + GoRouter
│   ├── core/
│   │   ├── constants/              # colors, fonts, routes
│   │   ├── theme/                  # AppTheme (light + dark)
│   │   └── utils/                  # AngleCalculator, PoseUtils
│   ├── data/
│   │   ├── models/                 # Isar collections
│   │   ├── repositories/
│   │   └── datasources/
│   ├── domain/
│   │   ├── entities/               # Exercise, PoseAnalysisResult
│   │   └── usecases/
│   ├── presentation/
│   │   ├── screens/                # one folder per screen
│   │   └── widgets/                # CameraView, SkeletonPainter (Phase 3)
│   └── services/                   # PoseAnalysis, TFLite, TTS, Aria, Progress
├── assets/
│   ├── models/                     # pose_classifier.tflite goes here
│   ├── exercise_configs/           # squat.json, warrior_ii.json, etc.
│   ├── images/
│   └── lottie/
├── progress.md
├── frontend.md
├── backend.md
└── ai_model.md
```

## Google Play Store Launch

### 1. Generate Release Keystore (run once, store safely)

```
keytool -genkey -v ^
  -keystore fitflow-release.jks ^
  -alias fitflow ^
  -keyalg RSA ^
  -keysize 2048 ^
  -validity 10000
```

- Save `fitflow-release.jks` somewhere safe — **never commit to git**
- Fill in your passwords in `android/key.properties` (replace placeholder values)
- `android/.gitignore` already excludes `key.properties` and `*.jks`

### 2. Connect Firebase (when ready)

```
dart pub global activate flutterfire_cli
# In Play Console / Firebase: create project, download google-services.json
# Replace android/app/google-services.json with the real file, then:
flutterfire configure
```

### 3. Host Legal Docs on GitHub Pages

```
# After pushing this repo to GitHub:
# Go to repo Settings → Pages → Source: main branch /docs folder
# Your URLs:
#   https://<username>.github.io/<repo>/privacy  ← paste into Play Console
#   https://<username>.github.io/<repo>/terms
```

### 4. Build Release AAB for Play Store

```
flutter clean
flutter pub get
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
# Upload this file to Play Console → Internal Testing track
```

### 5. Build Release APK for physical device testing

```
flutter build apk --release --split-per-abi
# Test on device:
adb install build/app/outputs/apk/release/app-arm64-v8a-release.apk
```

See `assets/store/pre_launch_checklist.md` for the full go-live checklist.

## Folder Structure

```
fitflow/
├── lib/
│   ├── main.dart
│   ├── app.dart                    # MaterialApp + GoRouter
│   ├── firebase_options.dart       # Firebase config (replace with flutterfire configure output)
│   ├── core/
│   │   ├── constants/              # colors, fonts, routes
│   │   ├── theme/                  # AppTheme (light + dark)
│   │   └── utils/                  # AngleCalculator, PoseUtils
│   ├── data/
│   │   ├── models/                 # Isar collections
│   │   ├── repositories/
│   │   └── datasources/
│   ├── domain/
│   │   ├── entities/               # Exercise, PoseAnalysisResult
│   │   └── usecases/
│   ├── presentation/
│   │   ├── screens/                # one folder per screen
│   │   └── widgets/                # CameraView, SkeletonPainter
│   └── services/                   # PoseAnalysis, TFLite, TTS, Aria, Firebase
├── assets/
│   ├── models/                     # pose_classifier.tflite
│   ├── exercise_configs/           # squat.json, warrior_ii.json, etc.
│   ├── legal/                      # privacy_policy.html, terms_of_service.html
│   ├── store/                      # play_store_listing.md, checklist, screenshot guide
│   ├── images/
│   └── lottie/
├── android/
│   ├── app/
│   │   ├── google-services.json    # PLACEHOLDER — replace with real Firebase file
│   │   ├── proguard-rules.pro
│   │   └── build.gradle.kts        # applicationId=com.fitflow.app, minSdk=21, targetSdk=34
│   └── key.properties              # GITIGNORED — fill with your keystore passwords
├── docs/                           # GitHub Pages: index.html, privacy.html, terms.html
├── progress.md
├── frontend.md
├── backend.md
└── ai_model.md
```

## Known Issues / TODOs

- Exercise accuracy 83.4% overall (core gym exercises 87–92%) — v3 needs split yoga catch-alls or more real-video data
- Firebase not yet activated — replace `android/app/google-services.json` + run `flutterfire configure`
- Nutrition barcode scanner / food search API — not yet implemented
- Push notification scheduling — FcmNotificationService scaffolded, timezone package needed for local reminders
- Apple Watch / Wear OS sync — future phase
- iOS / App Store — deferred to later phase
