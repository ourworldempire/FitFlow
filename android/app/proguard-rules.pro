# Flutter
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# TFLite
-keep class org.tensorflow.** { *; }
-keep class org.tensorflow.lite.** { *; }

# ML Kit
-keep class com.google.mlkit.** { *; }
-keep class com.google.android.gms.internal.mlkit_vision_pose.** { *; }

# Firebase
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }

# Isar
-keep class dev.isar.** { *; }

# Kotlin
-keep class kotlin.** { *; }
-dontwarn kotlin.**

# OkHttp (used by Firebase)
-dontwarn okhttp3.**
-dontwarn okio.**
