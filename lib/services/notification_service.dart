import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  final _plugin = FlutterLocalNotificationsPlugin();
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    await _plugin.initialize(const InitializationSettings(android: android, iOS: ios));
  }

  Future<void> show(String title, String body) async {
    const androidDetails = AndroidNotificationDetails(
      'asisteapp_channel',
      'AsisteApp Channel',
      importance: Importance.max,
      priority: Priority.high,
    );
    await _plugin.show(0, title, body, const NotificationDetails(android: androidDetails));
  }
}
