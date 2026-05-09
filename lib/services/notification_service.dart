import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService._();

  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'techinfo_hub_notifications',
    'TechInfo Hub Notifications',
    description: 'Channel used for TechInfo Hub app notifications.',
    importance: Importance.max,
  );

  static bool _initialized = false;
  static bool _listenersRegistered = false;

  static Future<void> initialize() async {
    if (_initialized) return;

    const initializationSettings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );

    await _localNotifications.initialize(initializationSettings);

    final androidPlugin = _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidPlugin?.createNotificationChannel(_channel);

    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    _initialized = true;
  }

  static void registerMessageHandlers() {
    if (_listenersRegistered) return;

    FirebaseMessaging.onMessage.listen((message) async {
      await showForegroundNotification(message);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      debugPrint('Notification opened app: ${message.messageId}');
    });

    _listenersRegistered = true;
  }

  static Future<void> showForegroundNotification(RemoteMessage message) async {
    final remoteNotification = message.notification;
    if (remoteNotification == null) {
      debugPrint('Foreground message received without notification payload.');
      return;
    }

    await _localNotifications.show(
      remoteNotification.hashCode,
      remoteNotification.title ?? 'TechInfo Hub',
      remoteNotification.body ?? 'You have a new notification.',
      NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: _channel.description,
          importance: Importance.max,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: const DarwinNotificationDetails(),
      ),
    );
  }
}
