## Done
- [x] Flutter project init + pubspec dependencies — 2026-05-17
- [x] Full folder structure created — 2026-05-17
- [x] Theme system (app_colors, app_fonts, app_theme) — 2026-05-17
- [x] GoRouter setup — all routes defined — 2026-05-17
- [x] Splash screen with logo animation — 2026-05-17
- [x] Onboarding (3 animated slides) — 2026-05-17
- [x] Permissions screen — 2026-05-17
- [x] Login / Signup screens — 2026-05-17
- [x] Exercise config JSONs (squat, deadlift, push_up, lunge, warrior_ii, downward_dog) — 2026-05-17
- [x] AngleCalculator (all joint methods, law of cosines) — 2026-05-17
- [x] PoseAnalysisService (rule-based engine, rep counter, form score) — 2026-05-17
- [x] TFLiteModelService (stub, identical interface) — 2026-05-17
- [x] AriaMessageBank + TtsService (voice feedback, throttled, deduped) — 2026-05-17
- [x] All Isar data models (User, WorkoutSession, NutritionLog, MoodLog, MicroChallenge) — 2026-05-17
- [x] Domain entities (Exercise, PoseAnalysisResult) — 2026-05-17
- [x] SkeletonPainter (color-coded joints, limb lines, angle labels, portrait transform) — 2026-05-17
- [x] CameraView widget (ML Kit PoseDetector, NV21/BGRA8888 image stream) — 2026-05-17
- [x] ExercisePicker bottom sheet — 2026-05-17
- [x] Full AiTrainerScreen (camera + skeleton + rep badge + feedback panel + ghost stub) — 2026-05-17
- [x] SessionSummaryScreen (score ring, stat cards, joint breakdown, Aria NL summary) — 2026-05-17
- [x] Android/iOS camera+mic permission declarations — 2026-05-17
- [x] Isar service (singleton init) — 2026-05-17
- [x] All 5 repositories (Session, User, Nutrition, Mood, MicroChallenge) — 2026-05-17
- [x] Full Riverpod provider layer (app_providers.dart) — 2026-05-17
- [x] BodyClockService (modal workout hour → nudge message) — 2026-05-17
- [x] MicroChallengeService (seeded from exercise JSON, rotates daily) — 2026-05-17
- [x] Session persistence via AiTrainerNotifier → Isar (fire-and-forget) — 2026-05-17
- [x] Progress screen — real session data, personal records, form score chart (fl_chart), session history — 2026-05-17
- [x] Workouts screen — search bar, category filter chips, favorites (♥ toggle), form-streak badges, real exercise data — 2026-05-17
- [x] Nutrition screen — calorie ring (live), macro tiles, water +250ml button, add-meal bottom sheet with form — 2026-05-17
- [x] Wellness screen — mood emoji picker (1–5, persisted), sleep slider + log (SharedPreferences) — 2026-05-17
- [x] Settings screen — real user profile from Isar, edit-profile sheet, dark mode toggle (ThemeModeNotifier) — 2026-05-17
- [x] Home screen — real streak/weekly count/avg form, body-clock nudge banner, seeded micro-challenge, completed state — 2026-05-17
- [x] Ghost Mode — best-rep keyframe normalized + stored in SharedPreferences, rendered as accent overlay in SkeletonPainter — 2026-05-17
- [x] Posture heatmap — per-joint accuracy accumulated live, serialized to Isar angleLog, visualized in Progress screen — 2026-05-17
- [x] TFLiteModelService fully implemented — 30-frame rolling buffer, 152-feature engineering mirrors Python pipeline, tflite_flutter inference, graceful fallback when model absent — 2026-05-17
- [x] AI model training pipeline scaffolded (scripts/, configs/, requirements.txt, setup.bat) — fully runnable Python scripts, no pseudocode — 2026-05-17
- [x] flutter analyze clean (zero app-source errors; 12 suppressed Isar-generated experimental-API warnings) — 2026-05-17
- [x] Phase 6 complete: TFLite pose model trained + deployed — 2026-05-18
  - 99-class Conv1D-LSTM multi-task model (260K params)
  - Training: 12,887 sequences, early stopped at epoch 40/150
  - Results: exercise acc 78.2%, form MAE 3.53/100, correction MAE 0.01°, TFLite inference 0.22ms, size 0.31MB
  - Model at: fitflow/assets/models/pose_classifier.tflite
  - TFLiteModelService wired — app now runs live AI inference
- [x] Model v2 retrain — 2026-05-18
  - Classes: 99 → 20 (semantic merge + augmentation to 300+ per class)
  - Samples: 12,887 → 13,368 train (augmented), 2,727 test
  - Architecture: transfer learning from v1, head replacement, two-phase fine-tuning
  - Results: exercise acc 83.4% (+5.2pp), form MAE 3.53/100, correction 0.02°, inference 0.22ms, size 0.30MB
  - Core gym exercises: squat 90.6%, plank 91.8%, push_up 88.5%, deadlift 89.2%, lunge 87.2%
  - Bottleneck: merged yoga catch-all groups (rest_pose 48.7%, twisted_pose 50.9%, backbend 67.8%)
  - Root cause: visually dissimilar poses merged into same label — fix requires splitting into more groups or more data
  - Deployed: fitflow/assets/models/pose_classifier.tflite (v2)

- [x] Android launch preparation complete — 2026-05-19
  - Package ID: com.fitflow.app (namespace + applicationId updated)
  - Build: release signing config wired (key.properties + proguard-rules.pro)
  - SDK: minSdk=21, targetSdk=34, compileSdk=34, versionCode=1, versionName=1.0.0
  - Legal: privacy_policy.html + terms_of_service.html written (assets/legal/)
  - GitHub Pages: docs/index.html + docs/privacy.html + docs/terms.html ready to publish
  - DPDP consent screen built (ConsentScreen) — appears on first launch, stores timestamp
  - Health disclaimer banner — one-time dismissible, shown on first AI Trainer use
  - Data deletion flow — Settings → Delete My Account & Data → clears Isar + SharedPreferences
  - Firebase scaffolded: firebase_core, auth, firestore, messaging, crashlytics, analytics
  - FirebaseAuthService, FirestoreUserService, FcmNotificationService — complete implementations
  - Crashlytics wired in main.dart (graceful no-op until real google-services.json added)
  - Store listing written: assets/store/play_store_listing.md
  - Data Safety answers: assets/store/data_safety_answers.md
  - Screenshot guide: assets/store/screenshot_guide.md
  - Feature graphic brief: assets/store/feature_graphic_brief.md
  - Pre-launch checklist: assets/store/pre_launch_checklist.md

## In Progress
(nothing)

## Next
- [ ] YOU: Generate keystore — run keytool command (see README.md)
- [ ] YOU: Create Google Play Console account ($25) at play.google.com/console
- [ ] YOU: Create Firebase project → download google-services.json → replace android/app/google-services.json
- [ ] YOU: Push docs/ folder to GitHub → enable GitHub Pages → get live URLs for Play Console
- [ ] YOU: Take 8 screenshots on physical device (see assets/store/screenshot_guide.md)
- [ ] YOU: Design or create feature graphic 1024×500px (see assets/store/feature_graphic_brief.md)
- [ ] Wire Firebase auth into login/signup screens (FirebaseAuthService is ready)
- [ ] Wire FCM token to user profile on login
- [ ] Nutrition barcode scanner / food search API
- [ ] Push notifications — daily workout reminders (FcmNotificationService scaffolded)
- [ ] App Store / Play Store build pipeline — see README.md for build commands
- [ ] Retrain model v3 for >90% accuracy — split yoga catch-alls into more specific groups or collect 500+ real-video samples per group

## Blockers
(none — but Play Store launch requires YOU to complete the items in Next above)
