import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// Top-level handler — must be a top-level function (not a class method)
@pragma('vm:entry-point')
Future<void> _onBackgroundMessage(RemoteMessage message) async {
  await Firebase.initializeApp();
}

class FcmNotificationService {
  static final FcmNotificationService _instance =
      FcmNotificationService._();
  factory FcmNotificationService() => _instance;
  FcmNotificationService._();

  final _localNotifications = FlutterLocalNotificationsPlugin();

  static const _channelId = 'fitflow_default';
  static const _channelName = 'FitFlow Notifications';

  bool get _available => Firebase.apps.isNotEmpty;

  // ── Initialise ──────────────────────────────────────────────────────────────

  Future<void> init() async {
    if (!_available) return;

    // Register background handler
    FirebaseMessaging.onBackgroundMessage(_onBackgroundMessage);

    // Request permission (Android 13+ requires explicit request)
    final settings = await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    if (settings.authorizationStatus == AuthorizationStatus.denied) return;

    // Init flutter_local_notifications
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    await _localNotifications.initialize(
      const InitializationSettings(android: androidInit),
    );

    // Create notification channel (Android 8+)
    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(
          const AndroidNotificationChannel(
            _channelId,
            _channelName,
            importance: Importance.high,
          ),
        );

    // Foreground messages
    FirebaseMessaging.onMessage.listen(_showLocalNotification);

    // Subscribe to common topics
    await FirebaseMessaging.instance.subscribeToTopic('all_users');
  }

  // ── FCM token ───────────────────────────────────────────────────────────────

  Future<String?> getToken() async {
    if (!_available) return null;
    return FirebaseMessaging.instance.getToken();
  }

  // ── Local notification display ──────────────────────────────────────────────

  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;

    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          icon: '@mipmap/ic_launcher',
          importance: Importance.high,
          priority: Priority.high,
          color: const Color(0xFF4361EE),
        ),
      ),
    );
  }

  // ── Schedule workout reminder (local, no server needed) ─────────────────────
  // Requires android.permission.SCHEDULE_EXACT_ALARM on Android 12+

  Future<void> scheduleWorkoutReminder({
    required int hour,
    required int minute,
    required String title,
    required String body,
  }) async {
    // Implementation requires timezone package for scheduling
    // Add timezone: ^0.9.4 to pubspec.yaml when implementing
    // TODO: wire up with timezone package for daily reminders
  }

  // ── Notification types ──────────────────────────────────────────────────────
  // These are sent from your Firebase console or a backend function.
  // Payload keys: type = workout_reminder | streak_nudge | challenge_complete

  void handleNotificationTap(Map<String, dynamic> data) {
    // final type = data['type'] as String?;
    // Navigate based on type — wire into GoRouter when implementing
  }
}
