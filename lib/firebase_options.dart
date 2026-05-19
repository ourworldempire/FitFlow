// PLACEHOLDER — run `flutterfire configure` after creating your Firebase project
// to replace this file with real values.
//
// Steps:
//   1. Go to console.firebase.google.com → Create project "FitFlow"
//   2. Add Android app → package name: com.fitflow.app
//   3. Download google-services.json → replace android/app/google-services.json
//   4. Run: dart pub global activate flutterfire_cli
//   5. Run: flutterfire configure
//   6. This file is overwritten automatically with real values
//
// Until then, Firebase features (auth, FCM, crashlytics) are disabled gracefully.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions: Firebase not configured for this platform. '
          'Run flutterfire configure.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'REPLACE_WITH_REAL_API_KEY',
    appId: '1:000000000000:android:0000000000000000000000',
    messagingSenderId: '000000000000',
    projectId: 'fitflow-REPLACE',
    storageBucket: 'fitflow-REPLACE.appspot.com',
  );
}
