import 'package:flutter/services.dart';

class NotificationListenerService {
  static const _channel = MethodChannel('com.ledgr.app/notifications');

  static Future<bool> isListenerEnabled() async {
    try {
      final bool enabled = await _channel.invokeMethod('isListenerEnabled');
      return enabled;
    } on PlatformException catch (e) {
      print("Failed to check listener status: '${e.message}'.");
      return false;
    }
  }

  static Future<void> openListenerSettings() async {
    try {
      await _channel.invokeMethod('openListenerSettings');
    } on PlatformException catch (e) {
      print("Failed to open settings: '${e.message}'.");
    }
  }

  static void setNotificationHandler(
    Function(Map<String, dynamic>) onNotification,
  ) {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onNotification') {
        final Map<String, dynamic> data = Map<String, dynamic>.from(
          call.arguments,
        );
        onNotification(data);
      }
    });
  }
}
