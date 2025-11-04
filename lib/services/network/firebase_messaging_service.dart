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

  Future<String?> getToken() async {
    return await _firebaseMessaging?.getToken();
  }

  /// Initialize notification permissions and channel
  Future<void> initializeNotificationSettings() async {
    final settings = await _firebaseMessaging!.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    debugPrint('🔔 Notification permission: ${settings.authorizationStatus}');

    const androidChannel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'Used for important messages.',
      importance: Importance.high,
    );

    // ✅ iOS-specific initialization
    const iosChannel = DarwinInitializationSettings(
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
      iOS: iosChannel,
    );
    await _flutterLocalNotificationsPlugin.initialize(initSettings);
  }

  /// Foreground notifications
  void foregroundNotification() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      debugPrint('📨 Foreground message: ${message.data}');
      appNotificationData = AppNotificationData();
      appNotificationData!.foregroundNotificationData(
        context: StaticData.navigatorKey.currentContext,
        notificationData: message.data,
      );

      // 🔹 Show local notification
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

  /// When app in background but not killed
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

  /// When app is terminated and notification is tapped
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
