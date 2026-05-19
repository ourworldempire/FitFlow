# FitFlow Backend Documentation

## Architecture
Local-first. Isar on-device database is the primary store.
Firebase scaffolded for auth, Firestore, FCM, Crashlytics — activates once real `google-services.json` is in place.

## Firebase Setup (when ready)
1. Go to `console.firebase.google.com` → Create project: **FitFlow**
2. Add Android app → package: `com.fitflow.app`
3. Download `google-services.json` → replace `android/app/google-services.json`
4. Install FlutterFire CLI: `dart pub global activate flutterfire_cli`
5. Run: `flutterfire configure` (regenerates `lib/firebase_options.dart` with real values)
6. Firebase features activate automatically — no other code changes needed

## Firebase Services

### FirebaseAuthService — `lib/services/firebase_auth_service.dart`
- Email/password sign up, sign in, password reset
- Google Sign-In via `google_sign_in`
- `deleteAccount()` — call after local data deletion (see Settings screen)
- No-ops gracefully when Firebase is not configured

### FirestoreUserService — `lib/services/firestore_user_service.dart`
- `upsertUser()` — writes user profile to `users/{uid}`
- `deleteUser()` — removes Firestore doc on account deletion
- Mumbai region (`asia-south1`) for DPDP data localisation compliance
- Offline persistence enabled

### FcmNotificationService — `lib/services/fcm_notification_service.dart`
- Requests Android 13+ notification permission
- Creates `fitflow_default` notification channel
- Handles foreground messages via `flutter_local_notifications`
- Background handler: `_onBackgroundMessage` (top-level, required by FCM)
- Topic: `all_users` subscribed on init

## Isar Collections

### UserModel — `lib/data/models/user_model.dart`
| Field | Type | Notes |
|---|---|---|
| id | Id | auto-increment |
| uid | String | unique index |
| name | String | |
| email | String | |
| photoUrl | String | |
| fitnessLevel | String | beginner / intermediate / advanced |
| goals | List\<String\> | |
| createdAt | DateTime | |

### WorkoutSessionModel — `lib/data/models/workout_session_model.dart`
| Field | Type | Notes |
|---|---|---|
| id | Id | auto-increment |
| uid | String | |
| userId | String | |
| exerciseId | String | matches exercise JSON id |
| startTime | DateTime | |
| endTime | DateTime? | |
| reps | int | invisible counter value |
| holdDurationSeconds | int | for yoga/stretching |
| formScore | double | 0–100 session average |
| angleLog | List\<JointAngleFrameModel\> | sampled every 500ms |
| feedbackLog | List\<String\> | |
| bestFormKeyframe | List\<PoseKeyframeModel\> | for Ghost Mode |

### NutritionLogModel — `lib/data/models/nutrition_log_model.dart`
Meals, macros (protein/carbs/fat), water intake per day.

### MoodLogModel — `lib/data/models/mood_log_model.dart`
Score 1–5 + optional note per day.

### MicroChallengeModel — `lib/data/models/micro_challenge_model.dart`
Daily challenge with completion state + achieved score.

## Domain Entities (not persisted in Isar)

### Exercise — `lib/domain/entities/exercise.dart`
Loaded from JSON files in `assets/exercise_configs/`. Fields: id, name, category, difficulty, targetAngles, feedbackRules, repTrigger.

### PoseAnalysisResult — `lib/domain/entities/pose_analysis_result.dart`
Output of `PoseAnalysisService.analyze()`. Fields: exerciseName, repCount, formScore, jointAngles, feedbackMessages, voiceFeedback, confidenceScore.

## Services

### PoseAnalysisService — `lib/services/pose_analysis_service.dart`
Rule-based feedback engine. Takes `Pose` from ML Kit, returns `PoseAnalysisResult`. Uses `AngleCalculator` for joint angles and `feedbackRules` from exercise config.

### TFLiteModelService — `lib/services/tflite_model_service.dart`
**LIVE — v2 model deployed.** Model: `assets/models/pose_classifier.tflite` (0.30 MB, 0.22ms inference).
- 30-frame rolling buffer (`_frameBuffer`)
- `_extractRawFrame()` — ML Kit landmarks → flat [x,y,z,vis]×33 in MediaPipe order
- `_engineerFeatures()` — 152-dim vector: 132 normalized landmarks + 8 joint angles + 4 alignment + 8 velocity
- Input tensor: `[1, 30, 152]`
- Outputs: exercise_class (20 softmax), form_score (sigmoid×100), corrections (16 delta-degrees), asymmetry (8 sigmoid)
- 20 classes: push_up, plank, deadlift, shoulder_press, bicep_curl, pull_up, bridge, squat, arm_balance, hip_opener, lunge, backbend, warrior_flow, downward_dog, inversion, twisted_pose, seated_fold, warrior_ii, rest_pose, tree_pose
- Graceful fallback to neutral stub output when model absent
- **v2 per-class accuracy**: squat 90.6%, plank 91.8%, push_up 88.5%, deadlift 89.2%, lunge 87.2%, overall 83.4%

### TtsService — `lib/services/tts_service.dart`
Wraps `flutter_tts`. Deduplicates consecutive identical messages. Rate 0.45, pitch 1.05.

### AriaMessageBank — `lib/services/aria_message_bank.dart`
4 phrasings per feedback type (correct, correction, rep, sessionStart, sessionEnd). Random selection prevents robotic repetition.

### ProgressAnalysisService — `lib/services/progress_analysis_service.dart`
Compares two `WorkoutSessionModel` objects. Generates NL summary string.
**AI_INTEGRATION:** Replace `generateNLSummary()` with LLM API call.

## Exercise Config Format
JSON files in `assets/exercise_configs/`. Schema: id, name, category, difficulty, targetAngles (min/max/ideal per joint), feedbackRules (joint + condition + message), repTrigger (joint + direction + threshold). Adding exercise = add JSON file, zero Dart changes.

## Utilities

### AngleCalculator — `lib/core/utils/angle_calculator.dart`
Static methods: calculateAngle, kneeAngle, hipAngle, shoulderAngle, elbowAngle, ankleAngle, spineDeviation, toLandmarkMap.

### PoseUtils — `lib/core/utils/pose_utils.dart`
Landmark visibility checks. `isPoseFullyVisible()` for pre-analysis gating.
