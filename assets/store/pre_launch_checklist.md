# FitFlow — Pre-Launch Checklist (Android / Google Play)

Last updated: 2026-05-19

---

## APP — Build & Technical

- [ ] `flutter analyze` — zero errors (warnings in isar-generated files are OK)
- [ ] Release keystore generated (`fitflow-release.jks`) and backed up securely
- [ ] `android/key.properties` filled with real passwords (not placeholder)
- [ ] `flutter build appbundle --release` completes without error
- [ ] Release APK (`app-arm64-v8a-release.apk`) installs on physical device via `adb install`
- [ ] App size: AAB under 100 MB (check `build/app/outputs/bundle/release/` file size)
- [ ] App launches without crash on cold start
- [ ] DPDP consent screen appears on first install (clear app data to test)
- [ ] Health disclaimer banner appears on first AI Trainer use
- [ ] Consenting, then closing, then reopening app — consent screen does NOT show again
- [ ] Data deletion flow works: Settings → Delete My Account & Data → all data erased → redirected to onboarding

---

## APP — Core Feature Testing (Physical Device Required)

- [ ] Camera launches in AI Trainer without crash
- [ ] ML Kit detects pose and draws skeleton overlay
- [ ] Skeleton overlay is correctly aligned to body in portrait orientation
- [ ] AI Trainer gives voice feedback via TTS (Aria speaks)
- [ ] Rep counter increments correctly for squat
- [ ] Form score updates in real time
- [ ] Session ends and navigates to Session Summary
- [ ] Session Summary shows correct reps, form score, duration
- [ ] Progress screen shows session data from previous sessions
- [ ] Ghost Mode activates (requires one completed session)
- [ ] Yoga catch-all banner appears for backbend/rest_pose exercises at low confidence

---

## APP — All Screens

- [ ] Splash screen → DPDP consent → Onboarding → Permissions → Login
- [ ] Home screen loads streak, weekly count, micro-challenge
- [ ] Workouts screen shows exercise list with category filter
- [ ] Nutrition screen: add meal, add water
- [ ] Wellness screen: mood picker, sleep slider
- [ ] Progress screen: chart renders with data
- [ ] Settings: dark mode toggle works, edit profile saves, sign out works
- [ ] Back button behaviour correct throughout (no double-back crashes)
- [ ] Dark mode renders correctly on all screens
- [ ] No overflow / layout issues on small screen (360×640 dp minimum)

---

## APP — Stability

- [ ] App works fully offline (no internet connection)
- [ ] No ANR (App Not Responding) within 60 seconds of normal use
- [ ] App survives going to background and returning (home button → back to app)
- [ ] AI Trainer sustains smooth performance for 60 seconds on target mid-range device
- [ ] App tested on at least Android 10 and Android 14
- [ ] No crash on cold start 3 consecutive times

---

## PLAY CONSOLE — Account & App Setup

- [ ] Google Play Console developer account created ($25 fee paid)
- [ ] Account identity verification complete (can take 1–3 days)
- [ ] New app created in Play Console with package name `com.fitflow.app`
- [ ] AAB uploaded to **Internal Testing** track first (test before production)
- [ ] Internal test completed — at least 1 real tester confirmed app installs and works
- [ ] App promoted from Internal Testing → Production

---

## PLAY CONSOLE — Store Listing

- [ ] App name set: "FitFlow — AI Fitness Trainer" (29 chars)
- [ ] Short description filled (76 chars, from `play_store_listing.md`)
- [ ] Full description filled (from `play_store_listing.md`)
- [ ] App icon uploaded (512×512 px PNG, no transparency)
- [ ] Feature graphic uploaded (1024×500 px, see `feature_graphic_brief.md`)
- [ ] At least 2 phone screenshots uploaded (min 1080×1920 px)
- [ ] Category set: Health & Fitness
- [ ] Content rating questionnaire completed → rating received
- [ ] Privacy Policy URL live and accessible: `https://[username].github.io/[repo]/privacy`
- [ ] Privacy Policy URL entered in Play Console
- [ ] Support email entered: `support@fitflow.app`
- [ ] Target audience set: 18+ (NOT directed at children)

---

## PLAY CONSOLE — Data Safety Section

- [ ] Data Safety form filled (see `data_safety_answers.md`)
- [ ] Health & fitness data declared as collected
- [ ] Data sharing declared as: not shared with third parties
- [ ] Data deletion confirmed: Yes (in-app)
- [ ] Data Safety section submitted and approved

---

## LEGAL & COMPLIANCE

- [ ] Privacy Policy HTML live at GitHub Pages URL
- [ ] Terms of Service HTML live at GitHub Pages URL
- [ ] Both documents have correct effective date (19 May 2026 or current)
- [ ] Contact address in Privacy Policy filled with real address
- [ ] DPDP consent screen in app — tested and working
- [ ] Health disclaimer in AI Trainer — tested and working
- [ ] Data deletion flow — tested and working
- [ ] Health disclaimer text reviewed for accuracy

---

## FINANCIAL

- [ ] Bank account linked to Play Console (required for any future paid features)
- [ ] Tax information (W-8BEN / PAN details) submitted if required by Google

---

## FINAL

- [ ] App tested on 2+ different physical Android devices
- [ ] App tested on both Android 10 and Android 12+
- [ ] No 1-star-worthy bugs found in 30 minutes of normal use
- [ ] Release notes / What's New text written (v1.0 launch)
- [ ] Submitted to Play Store → Production track
