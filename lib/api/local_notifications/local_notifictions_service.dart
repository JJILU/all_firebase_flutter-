import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotiService {
  final FlutterLocalNotificationsPlugin notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  // INITIALIZE
  Future<void> initNotification() async {
    if (_isInitialized) return;

    const AndroidInitializationSettings androidInitSettings =
        AndroidInitializationSettings('gas');

    const InitializationSettings initSettings =
        InitializationSettings(android: androidInitSettings);

    await notificationsPlugin.initialize(initSettings);

    // Check if notifications are enabled (Android 13+)
    final androidPlugin =
        notificationsPlugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    if (androidPlugin != null) {
      final enabled = await androidPlugin.areNotificationsEnabled();
      print("Notifications enabled: $enabled");
    }

    _isInitialized = true;
  }

  // NOTIFICATION DETAILS
  NotificationDetails notificationDetails() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        "daily_channel_id",
        "Daily Notifications",
        channelDescription: "Daily notification channel",
        importance: Importance.max,
        priority: Priority.high,
        icon: 'gas'
      ),
    );
  }

  // SHOW NOTIFICATION
  Future<void> showNotification({
    int id = 0,
    String? title,
    String? body,
  }) async {
    await notificationsPlugin.show(
      id,
      title,
      body,
      notificationDetails(),
    );
  }
}
