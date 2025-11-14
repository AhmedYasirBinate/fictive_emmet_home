import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'app_notification_data.dart';

class FirebaseMessagingService {
  static FirebaseMessagingService? _instance;
  static FirebaseMessaging? _firebaseMessaging;

  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  AppNotificationData? appNotificationData;

  FirebaseMessagingService._();

  factory FirebaseMessagingService() {
    _instance ??= FirebaseMessagingService._();
    _firebaseMessaging ??= FirebaseMessaging.instance;
    return _instance!;
  }

  /// ✅ Get Firebase Messaging Token (handles iOS APNs)
  Future<String?> getToken() async {
    if (Platform.isIOS) {
      // Request permissions first
      NotificationSettings settings = await _firebaseMessaging!
          .requestPermission(alert: true, badge: true, sound: true);

      debugPrint('🔔 Notification permission: ${settings.authorizationStatus}');

      if (settings.authorizationStatus != AuthorizationStatus.authorized) {
        debugPrint('❌ Notification permission not granted.');
        return null;
      }

      // Ensure app registers for remote notifications
      await _firebaseMessaging!.setAutoInitEnabled(true);

      // Wait for APNs token (required for iOS)
      String? apnsToken;
      int retries = 0;
      do {
        apnsToken = await _firebaseMessaging!.getAPNSToken();
        if (apnsToken == null) {
          await Future.delayed(const Duration(milliseconds: 300));
        }
        retries++;
      } while (apnsToken == null && retries < 10);

      if (apnsToken == null) {
        debugPrint("⚠️ APNs token not set yet. Could not fetch FCM token.");
        return null;
      } else {
        debugPrint("🍎 APNs token available: $apnsToken");
      }
    }

    // Once APNs is ready (or on Android), get FCM token
    final token = await _firebaseMessaging!.getToken();
    debugPrint("🔥 FCM token: $token");
    return token;
  }

  /// 🔧 Initialize notification settings
  Future<void> initializeNotificationSettings() async {
    await _firebaseMessaging!.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    const androidChannel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'Used for important messages.',
      importance: Importance.high,
    );

    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(androidChannel);

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(
      android: androidInit,
      iOS: iosSettings,
    );
    await _flutterLocalNotificationsPlugin.initialize(initSettings);
  }

  /// 🟢 Foreground notifications
  void foregroundNotification() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      debugPrint('📨 Foreground message: ${message.data}');
      appNotificationData = AppNotificationData();
      appNotificationData!.foregroundNotificationData(
        context: StaticData.navigatorKey.currentContext,
        notificationData: message.data,
      );

      if (message.notification != null) {
        final notification = message.notification!;
        const androidDetails = AndroidNotificationDetails(
          'high_importance_channel',
          'High Importance Notifications',
          channelDescription: 'Used for important messages.',
          importance: Importance.max,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        );
        const details = NotificationDetails(android: androidDetails);
        await _flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          details,
          payload: message.data.toString(),
        );
      }
    });
  }

  /// 🟡 Background notification tap
  void backgroundTapNotification() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('📬 Background tap: ${message.data}');
      appNotificationData = AppNotificationData();
      appNotificationData!.backgroundNotificationData(
        context: StaticData.navigatorKey.currentContext,
        notificationData: message.data,
      );
    });
  }

  /// 🔴 App terminated notification tap
  Future<void> terminateTapNotification() async {
    final RemoteMessage? message =
        await _firebaseMessaging!.getInitialMessage();

    if (message != null && message.notification != null) {
      debugPrint('☠️ Terminated tap: ${message.data}');
      appNotificationData = AppNotificationData();
      appNotificationData!.terminateNotificationData(
        context: StaticData.navigatorKey.currentContext,
        notificationData: message.data,
      );
    }
  }
}

class StaticData {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
}
